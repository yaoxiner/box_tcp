"""Prepare or execute a standoff TCP pose via a single-arm MoveJByPose service."""

import argparse
import json
import math
import os
import socket
import time
from pathlib import Path
from urllib.parse import urlparse


SERVICES = {
    "right": "/zj_humanoid/upperlimb/movej_by_pose/right_arm",
    "left": "/zj_humanoid/upperlimb/movej_by_pose/left_arm",
}
TCP_TOPICS = {
    "right": "/zj_humanoid/upperlimb/tcp_pose/right_arm",
    "left": "/zj_humanoid/upperlimb/tcp_pose/left_arm",
}


def unit_quaternion(values):
    if len(values) != 4 or not all(math.isfinite(float(x)) for x in values):
        raise ValueError("TCP quaternion must have four finite xyzw values")
    norm = math.sqrt(sum(float(x) ** 2 for x in values))
    if norm < 1e-6:
        raise ValueError("TCP quaternion has zero length")
    return [float(x) / norm for x in values]


def tcp_minus_z_base(quaternion):
    x, y, z, w = unit_quaternion(quaternion)
    return [-2 * (x * z + w * y), -2 * (y * z - w * x),
            -1 + 2 * (x * x + y * y)]


def tcp_axis_to_side_approach_angle_deg(prepared):
    outward = prepared.get("box_side_outward_base")
    if outward is None or len(outward) != 3 or not all(math.isfinite(float(x)) for x in outward):
        raise ValueError("Side-grasp motion needs the selected box-side outward normal")
    length = math.sqrt(sum(float(x) ** 2 for x in outward))
    if length < 1e-6:
        raise ValueError("Box-side outward normal has zero length")
    yaw_deg = float(prepared.get("base_z_yaw_deg", 0.0))
    if not math.isfinite(yaw_deg) or abs(yaw_deg) > 90:
        raise ValueError("Base-Z side-approach yaw must be within 90 degrees")
    yaw = math.radians(yaw_deg)
    inward = [-float(value) / length for value in outward]
    expected = [math.cos(yaw) * inward[0] - math.sin(yaw) * inward[1],
                math.sin(yaw) * inward[0] + math.cos(yaw) * inward[1], inward[2]]
    axis = tcp_minus_z_base(prepared["target_tcp_quaternion_xyzw"])
    cosine = sum(a * b for a, b in zip(axis, expected))
    return math.degrees(math.acos(max(-1.0, min(1.0, cosine))))


def tcp_to_box_angle_deg(prepared):
    """Angle between the TCP extension axis and the vector toward the box."""
    tcp_minus_z = tcp_minus_z_base(prepared["target_tcp_quaternion_xyzw"])
    target = prepared["target_tcp_position_base_m"]
    center = prepared["box_center_base_m"]
    to_box = [float(center[i]) - float(target[i]) for i in range(3)]
    length = math.sqrt(sum(value * value for value in to_box))
    if length < 1e-6:
        raise ValueError("Observation target coincides with box center")
    cosine = sum(a * b for a, b in zip(tcp_minus_z, to_box)) / length
    return math.degrees(math.acos(max(-1.0, min(1.0, cosine))))


def prepare(orientation, arm, box_profile, candidate_index, left_quaternion=None):
    if orientation.get("frame") != "zj_humanoid/BASE":
        raise ValueError("Expected orientation in zj_humanoid/BASE")
    center = orientation["box_center_base_m"]
    if len(center) != 3 or not all(math.isfinite(float(x)) for x in center):
        raise ValueError("Invalid box center")
    if "faces" not in box_profile:
        raise ValueError("Hand calibration is pending for this box; no motion request is available")
    face = box_profile["faces"][orientation["face_down"]]
    if (face["grasp_mode"] != orientation["grasp_mode"] or
            face["contact_face"] != orientation["contact_face"]):
        raise ValueError("Visual grasp classification disagrees with box profile")
    candidates = orientation["candidates"]
    if candidate_index is None or not 0 <= candidate_index < len(candidates):
        raise ValueError("Choose a valid box-derived approach with --candidate-index")
    candidate = candidates[candidate_index]
    if orientation["grasp_mode"] == "side":
        outward = candidate.get("box_side_outward_base") or candidate["approach_base"]
    else:
        outward = candidate["top_face_outward_base"]
    if len(outward) != 3 or not all(math.isfinite(float(x)) for x in outward):
        raise ValueError("Invalid box-side outward normal")
    hand_approach = [-float(value) for value in outward]
    if orientation["grasp_mode"] == "side":
        side_is_right = float(outward[1]) < 0
        if (arm == "right") != side_is_right:
            raise ValueError("Arm must use the box-side normal on its own side")
    if arm == "right":
        if face[arm]["tcp_template"] is None:
            raise ValueError("No right-hand TCP template for this support face")
        if orientation["grasp_mode"] == "top":
            if orientation.get("orientation_offset_status") != "test_applied":
                raise ValueError("Top-grasp TCP offset is not calibrated; supply a test offset first")
            quaternion = unit_quaternion(candidate["tcp_quaternion_xyzw_with_offset_test"])
        else:
            quaternion = unit_quaternion(candidate["tcp_quaternion_xyzw_axis_aligned_test"])
    elif arm == "left":
        if left_quaternion is None:
            raise ValueError("Left-hand TCP orientation needs its own demonstration; provide --left-quat")
        quaternion = unit_quaternion(left_quaternion)
    else:
        raise ValueError(f"Unsupported arm: {arm}")
    observation = box_profile["observation"]
    offset = list(map(float, observation["offset_base_m"]))
    target = [float(value) + delta for value, delta in zip(center, offset)]
    result = {
        "frame": "zj_humanoid/BASE",
        "arm": arm,
        "face_down": orientation["face_down"],
        "grasp_mode": orientation["grasp_mode"],
        "selected_candidate_index": candidate_index,
        "hand_approach_base": hand_approach,
        "service": SERVICES[arm],
        "box_center_base_m": list(map(float, center)),
        "offset_base_m": offset,
        "target_tcp_position_base_m": target,
        "target_tcp_quaternion_xyzw": quaternion,
        "v_rad_s": float(observation["v_rad_s"]),
        "acc_rad_s2": float(observation["acc_rad_s2"]),
        "is_async": False,
        "arm_type": 2 if arm == "right" else 1,
        "note": ("The hand approach is the negative of the box-side outward normal. "
                 "Side-grasp hand calibration remains unverified."
                 if orientation["grasp_mode"] == "side" else
                 "The top approach is the negative of the CAD top-face outward normal. "
                 "The right-hand top offset is an unverified test value."),
    }
    result["box_side_outward_base" if orientation["grasp_mode"] == "side"
           else "top_face_outward_base"] = list(map(float, outward))
    return result


def check_freshness(orientation, metadata, max_age_s, max_tf_gap_s):
    image_stamp = float(metadata["color_stamp"])
    if abs(float(orientation["visual_stamp"]) - image_stamp) > 0.001:
        raise ValueError("Orientation and RGB-D metadata refer to different frames")
    tf_stamps = list(map(float, orientation["tf_stamp_range"]))
    age = time.time() - image_stamp
    gap = min(abs(stamp - image_stamp) for stamp in tf_stamps)
    if age < -2 or age > max_age_s:
        raise ValueError(f"Visual frame is stale: age={age:.1f} s, limit={max_age_s:.1f} s")
    if gap > max_tf_gap_s:
        raise ValueError(f"Head TF is too far from image: gap={gap:.1f} s, limit={max_tf_gap_s:.1f} s")
    return {"image_stamp": image_stamp, "frame_age_s": age, "nearest_tf_gap_s": gap}


def set_ros_ip():
    if os.environ.get("ROS_IP") or os.environ.get("ROS_HOSTNAME"):
        return
    host = urlparse(os.environ.get("ROS_MASTER_URI", "http://192.168.217.1:11311")).hostname
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
        sock.connect((host, 11311))
        os.environ["ROS_IP"] = sock.getsockname()[0]


def tcp_pose(message):
    return {
        "position": [message.position.x, message.position.y, message.position.z],
        "quaternion_xyzw": [message.quaternion.x, message.quaternion.y,
                            message.quaternion.z, message.quaternion.w],
        "stamp": message.header.stamp.to_sec(),
    }


def quaternion_error_deg(a, b):
    a = unit_quaternion(a)
    b = unit_quaternion(b)
    similarity = min(1.0, abs(sum(x * y for x, y in zip(a, b))))
    return math.degrees(2 * math.acos(similarity))


def execute(prepared):
    if prepared.get("grasp_mode") == "side":
        side_axis_tolerance_deg = 5 if abs(float(prepared.get("base_z_yaw_deg", 0.0))) > 1e-6 else 20
        if tcp_axis_to_side_approach_angle_deg(prepared) > side_axis_tolerance_deg:
            raise ValueError("TCP -Z does not follow the requested side approach and base-Z yaw")
        if tcp_to_box_angle_deg(prepared) >= 90:
            raise ValueError("TCP -Z points away from the box center; refusing side-grasp observation motion")
    elif prepared.get("grasp_mode") == "top":
        axis = tcp_minus_z_base(prepared["target_tcp_quaternion_xyzw"])
        direction = prepared["hand_approach_base"]
        if sum(a * b for a, b in zip(axis, direction)) <= 0:
            raise ValueError("TCP -Z points away from the top-grasp approach")
    set_ros_ip()
    import rospy
    from geometry_msgs.msg import Pose
    from upperlimb.msg import Pose as UpperlimbPose
    from upperlimb.srv import MoveJByPose, MoveJByPoseRequest
    from ros_compat._IK import IK, IKRequest

    rospy.init_node("box_grasp_observation", anonymous=True)
    arm = prepared["arm"]
    other = "left" if arm == "right" else "right"
    current = rospy.wait_for_message(TCP_TOPICS[arm], UpperlimbPose, timeout=5)
    other_current = rospy.wait_for_message(TCP_TOPICS[other], UpperlimbPose, timeout=5)
    if time.time() - current.header.stamp.to_sec() > 2:
        raise RuntimeError("Current TCP topic is stale")
    target = Pose()
    target.position.x, target.position.y, target.position.z = prepared["target_tcp_position_base_m"]
    (target.orientation.x, target.orientation.y, target.orientation.z,
     target.orientation.w) = prepared["target_tcp_quaternion_xyzw"]
    standby = Pose()
    standby.position.x, standby.position.y, standby.position.z = (
        other_current.position.x, other_current.position.y, other_current.position.z)
    (standby.orientation.x, standby.orientation.y, standby.orientation.z,
     standby.orientation.w) = (other_current.quaternion.x, other_current.quaternion.y,
                              other_current.quaternion.z, other_current.quaternion.w)
    request = MoveJByPoseRequest()
    request.pose = [target, standby]
    request.q7 = [0.0, 0.0]  # Deprecated by the robot's 1.4.0 controller.
    request.v = prepared["v_rad_s"]
    request.acc = prepared["acc_rad_s2"]
    request.is_async = False
    request.arm_type = prepared["arm_type"]
    ik_request = IKRequest()
    ik_request.pose = [target, standby]
    ik_request.q7 = 0.0
    ik_request.q_init = []
    ik_request.q_ref = []
    ik_request.arm_type = prepared["arm_type"]
    ik_service = f"/zj_humanoid/upperlimb/IK/{arm}_arm"
    rospy.wait_for_service(ik_service, timeout=5)
    ik_response = rospy.ServiceProxy(ik_service, IK)(ik_request)
    result = {"tcp_before": tcp_pose(current),
              "ik_success": bool(ik_response.success),
              "ik_message": ik_response.message,
              "ik_solutions": int(ik_response.nums),
              "service_called": False}
    if not ik_response.success:
        return result
    rospy.wait_for_service(prepared["service"], timeout=5)
    response = rospy.ServiceProxy(prepared["service"], MoveJByPose)(request)
    result.update({"service_called": True, "service_success": bool(response.success),
                   "service_message": response.message})
    if response.success:
        reached = rospy.wait_for_message(TCP_TOPICS[arm], UpperlimbPose, timeout=5)
        result["tcp_after"] = tcp_pose(reached)
        result["target_position_error_m"] = math.dist(
            prepared["target_tcp_position_base_m"], result["tcp_after"]["position"])
        result["target_rotation_error_deg"] = quaternion_error_deg(
            prepared["target_tcp_quaternion_xyzw"], result["tcp_after"]["quaternion_xyzw"])
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--orientation", required=True)
    parser.add_argument("--metadata", required=True)
    parser.add_argument("--config", default="/opt/box_grasp/config/boxes.yaml")
    parser.add_argument("--box-id", help="Must match the visual orientation's box_id")
    parser.add_argument("--arm", choices=tuple(SERVICES), default="right")
    parser.add_argument("--candidate-index", type=int, required=True,
                        help="Index of a box-derived approach direction; no arm-side direction is selected automatically")
    parser.add_argument("--left-quat", nargs=4, type=float)
    parser.add_argument("--output", required=True)
    parser.add_argument("--execute", action="store_true", help="Send one live MoveJByPose request")
    parser.add_argument("--max-frame-age", type=float, default=30)
    parser.add_argument("--max-tf-gap", type=float, default=5)
    args = parser.parse_args()
    orientation = json.loads(Path(args.orientation).read_text())
    metadata = json.loads(Path(args.metadata).read_text())
    from profile import load_profiles
    profiles = load_profiles(args.config)
    box_id = args.box_id or orientation.get("box_id")
    if not box_id or box_id != orientation.get("box_id"):
        raise ValueError("Box ID must match the visual orientation record")
    if box_id not in profiles["boxes"]:
        raise ValueError(f"Unknown box ID: {box_id}")
    prepared = prepare(orientation, args.arm, profiles["boxes"][box_id],
                       args.candidate_index, args.left_quat)
    prepared["box_id"] = box_id
    prepared["visual_stamp"] = metadata["color_stamp"]
    prepared["status"] = "prepared"
    if args.execute:
        prepared["freshness"] = check_freshness(
            orientation, metadata, args.max_frame_age, args.max_tf_gap)
        prepared["execution"] = execute(prepared)
        prepared["status"] = "service_called" if prepared["execution"]["service_called"] else "ik_rejected"
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(prepared, indent=2) + "\n")
    print(json.dumps(prepared, indent=2))


if __name__ == "__main__":
    main()
