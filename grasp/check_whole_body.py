"""Read-only whole_body IK and FK check for a prepared observation pose."""

import argparse
import json
import math
import os
import socket
import sys
import time
from pathlib import Path
from urllib.parse import urlparse

from profile import load_profiles


def pose_values(pose):
    return ([pose.position.x, pose.position.y, pose.position.z],
            [pose.orientation.x, pose.orientation.y, pose.orientation.z, pose.orientation.w])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--request", required=True)
    parser.add_argument("--output", required=True)
    parser.add_argument("--config", default="/opt/box_grasp/config/boxes.yaml")
    parser.add_argument("--compat-dir", default="/opt/box_grasp/ros_compat_v2")
    parser.add_argument("--position", nargs=3, type=float,
                        help="Override XYZ for a read-only reachability check")
    args = parser.parse_args()
    trial = json.loads(Path(args.request).read_text())
    if trial["status"] != "prepared_read_only":
        raise ValueError("Expected a read-only prepared target")
    if args.position is not None:
        trial["target_tcp_position_base_m"] = args.position
    if not os.environ.get("ROS_IP") and not os.environ.get("ROS_HOSTNAME"):
        host = urlparse(os.environ.get("ROS_MASTER_URI", "http://192.168.217.1:11311")).hostname
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
            sock.connect((host, 11311))
            os.environ["ROS_IP"] = sock.getsockname()[0]
    import rospy
    from geometry_msgs.msg import Pose
    from sensor_msgs.msg import JointState
    import upperlimb.msg
    sys.path.insert(0, args.compat_dir)
    from _Joints import Joints
    upperlimb.msg.Joints = Joints
    from _IK import IK, IKRequest
    from _FK import FK, FKRequest

    rospy.init_node("box_grasp_whole_body_read_only", anonymous=True)
    robot = load_profiles(args.config)["robot"]
    state = rospy.wait_for_message(robot["arm_joint_state_topic"], JointState, timeout=5)
    stamp = state.header.stamp.to_sec()
    if time.time() - stamp > 2:
        raise ValueError("Joint state is stale")
    current = dict(zip(state.name, state.position))
    order = list(robot["arm_joint_order"]["left"]) + list(robot["arm_joint_order"]["right"])
    order += ["Neck_Z", "Neck_Y", "Pitch_Y_B", "Pitch_Y_M", "Waist_Z", "Waist_Y"]
    q_current = [float(current[name]) for name in order]
    target = Pose()
    target.position.x, target.position.y, target.position.z = trial["target_tcp_position_base_m"]
    (target.orientation.x, target.orientation.y, target.orientation.z,
     target.orientation.w) = trial["target_tcp_quaternion_xyzw"]
    arm = trial["arm"]
    bit = 1 if arm == "left" else 2
    ik_request = IKRequest()
    # Robot runtime uses Pose[2]; one selected arm uses pose[0].
    ik_request.pose = [target, Pose()]
    ik_request.q7 = 0.0
    ik_request.q_init = q_current
    ik_request.q_ref = q_current
    ik_request.arm_type = bit
    ik_service = "/zj_humanoid/upperlimb/IK/whole_body"
    rospy.wait_for_service(ik_service, timeout=5)
    ik = rospy.ServiceProxy(ik_service, IK)(ik_request)
    result = {
        "status": "ik_checked", "ik_service": ik_service,
        "fk_service": "/zj_humanoid/upperlimb/FK/whole_body",
        "arm": arm, "arm_type_requested": bit,
        "target_position_base_m": trial["target_tcp_position_base_m"],
        "target_quaternion_xyzw": trial["target_tcp_quaternion_xyzw"],
        "current_joint_stamp": stamp, "current_neck_y_rad": current["Neck_Y"],
        "ik_success": bool(ik.success), "ik_message": ik.message,
        "ik_solutions": int(ik.nums), "solution_arm_types": list(ik.arm_type),
    }
    if ik.success and ik.joints:
        values = list(ik.joints[0].joint)
        solution_type = int(ik.arm_type[0]) if ik.arm_type else bit
        if solution_type & ~15 or not solution_type & bit:
            raise ValueError(f"Unexpected IK solution arm type: {solution_type}")
        participating = []
        for flag, segment in ((1, order[:8]), (2, order[8:16]),
                              (4, order[16:18]), (8, order[18:22])):
            if solution_type & flag:
                participating.extend(segment)
        if len(values) != len(participating):
            raise ValueError(f"IK joint count {len(values)} does not match arm type {solution_type}")
        result["first_solution_joint_values"] = values
        result["first_solution_joint_names"] = participating
        q_fk = dict(current)
        q_fk.update(zip(participating, values))
        fk_request = FKRequest()
        fk_request.joints = [float(q_fk[name]) for name in order]
        fk_request.arm_type = bit
        rospy.wait_for_service(result["fk_service"], timeout=5)
        fk = rospy.ServiceProxy(result["fk_service"], FK)(fk_request)
        result["fk_success"] = bool(fk.success)
        result["fk_message"] = fk.message
        if fk.success:
            pose = fk.pose_array[0] if fk.pose_array else fk.pose
            xyz, quat = pose_values(pose)
            dot = abs(sum(x * y for x, y in zip(quat, trial["target_tcp_quaternion_xyzw"])))
            result["fk_position_base_m"] = xyz
            result["fk_quaternion_xyzw"] = quat
            result["fk_position_error_m"] = math.dist(xyz, trial["target_tcp_position_base_m"])
            result["fk_rotation_error_deg"] = math.degrees(2 * math.acos(min(1.0, dot)))
            result["status"] = "ik_fk_checked"
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
