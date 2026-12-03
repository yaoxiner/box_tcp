"""Run one checked side-grasp stage through WA MPC only."""

import argparse
import json
import math
import os
import socket
import tempfile
import time
from pathlib import Path
from urllib.parse import urlparse


TRACK_SERVICE = "/wa/points_seq_tracking_with_joints"
MPC_TOPICS = {"left": "/DualArmMobile/currentEEPose/FrameL",
              "right": "/DualArmMobile/currentEEPose/FrameR"}
STATE_TOPIC = "/DualArmMobile/currenState"
STAGE_TARGET = {"pregrasp": "pregrasp_mpc_base",
                "grasp": "grasp_mpc_base", "lift": "lift_mpc_base"}
STAGE_PREVIOUS = {"grasp": "pregrasp_mpc_base", "lift": "grasp_mpc_base"}


def set_ros_ip():
    if os.environ.get("ROS_IP") or os.environ.get("ROS_HOSTNAME"):
        return
    host = urlparse(os.environ.get("ROS_MASTER_URI", "http://192.168.217.1:11311")).hostname
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
        sock.connect((host, 11311))
        os.environ["ROS_IP"] = sock.getsockname()[0]


def pose_values(message):
    pose = getattr(message, "pose", message)
    pose = getattr(pose, "pose", pose)
    if hasattr(message, "transform"):
        pose = message.transform
    position = getattr(pose, "position", getattr(pose, "translation", None))
    orientation = getattr(pose, "orientation", getattr(pose, "rotation", None))
    if position is None or orientation is None:
        raise ValueError("Current MPC EE topic must contain a Pose or Transform")
    return {"position_m": [position.x, position.y, position.z],
            "quaternion_xyzw": [orientation.x, orientation.y,
                                orientation.z, orientation.w]}


def angle_deg(a, b):
    dot = abs(sum(x * y for x, y in zip(a, b)))
    return math.degrees(2 * math.acos(max(0.0, min(1.0, dot))))


def check_pose(actual, target, pos_limit, angle_limit, label):
    distance = math.dist(actual["position_m"], target["position_m"])
    angle = angle_deg(actual["quaternion_xyzw"], target["quaternion_xyzw"])
    if distance > pos_limit or angle > angle_limit:
        raise ValueError(f"{label} differs from expected pose: {distance:.3f} m, {angle:.1f} deg")
    return {"position_error_m": distance, "orientation_error_deg": angle}


def wait_mpc_pose(rospy, arm):
    import roslib.message
    raw = rospy.wait_for_message(MPC_TOPICS[arm], rospy.AnyMsg, timeout=5)
    ros_type = raw._connection_header.get("type", "")
    cls = roslib.message.get_message_class(ros_type)
    if cls is None:
        raise ValueError(f"Cannot load MPC EE message type {ros_type!r}")
    message = cls().deserialize(raw._buff)
    header = getattr(message, "header", None)
    if header is not None:
        if header.frame_id and header.frame_id.lstrip("/") not in ("base", "root"):
            raise ValueError(f"Unexpected MPC EE frame {header.frame_id!r}")
        if header.stamp.to_sec() > 0 and abs(time.time() - header.stamp.to_sec()) > 2:
            raise ValueError(f"Stale MPC EE topic: {MPC_TOPICS[arm]}")
    return pose_values(message), ros_type


def ros_pose(values):
    from geometry_msgs.msg import Pose
    message = Pose()
    message.position.x, message.position.y, message.position.z = values["position_m"]
    (message.orientation.x, message.orientation.y, message.orientation.z,
     message.orientation.w) = values["quaternion_xyzw"]
    return message


def run(plan_path, stage, duration, max_age_s, node_name="box_mpc_side_grasp"):
    if not 2 <= duration <= 30:
        raise ValueError("MPC stage duration must be 2..30 seconds")
    plan = json.loads(Path(plan_path).read_text())
    if plan.get("status") != "planned_read_only" or plan.get("mpc_frame") != "base":
        raise ValueError("Expected a checked read-only MPC plan")
    if stage == "pregrasp":
        age = time.time() - plan["source_visual_stamp"]
        if not -2 <= age <= max_age_s:
            raise ValueError(f"Visual result is stale ({age:.1f} s); capture again")
    arm, standby = plan["selected_arm"], plan["standby_arm"]
    if (arm, standby) not in (("left", "right"), ("right", "left")):
        raise ValueError("Invalid arm selection")

    set_ros_ip()
    os.environ["ROS_LOG_DIR"] = tempfile.mkdtemp(prefix="box_mpc_ros_")
    import rospy
    from geometry_msgs.msg import PoseArray
    from mpc_target.srv import PointsSeqTrackingWithJoints, PointsSeqTrackingWithJointsRequest
    from ocs2_msgs.msg import mpc_target_trajectories

    rospy.init_node(node_name, anonymous=True)
    mpc_and_types = {side: wait_mpc_pose(rospy, side) for side in ("left", "right")}
    mpc = {side: pair[0] for side, pair in mpc_and_types.items()}
    current_state = rospy.wait_for_message(STATE_TOPIC, mpc_target_trajectories, timeout=5)
    if not current_state.stateTrajectory or not current_state.timeTrajectory:
        raise ValueError("MPC current joint state is empty")
    joints = list(current_state.stateTrajectory[0].value)
    if len(joints) != 23 or not all(math.isfinite(value) for value in joints):
        raise ValueError("Expected 23 finite WA2 joints in MPC order")
    if abs(time.time() - current_state.timeTrajectory[0]) > 2:
        raise ValueError("MPC current joint state is stale")
    if len(plan.get("initial_mpc_joint_order", [])) != 23:
        raise ValueError("Plan has no WA2 MPC joint order")
    standby_target = plan["standby_mpc_base"]
    check_pose(mpc[standby], standby_target,
               plan["start_tolerance_position_m"],
               plan["start_tolerance_orientation_deg"], "Standby arm")
    if stage == "pregrasp":
        check_pose(mpc[arm], plan["initial_mpc_tcp"][arm],
                   plan["start_tolerance_position_m"],
                   plan["start_tolerance_orientation_deg"], "Selected arm start")
        if max(abs(a - b) for a, b in zip(joints, plan["initial_mpc_joint_positions_rad"])) > 0.15:
            raise ValueError("MPC joints have moved from the recorded initial posture")
    else:
        check_pose(mpc[arm], plan[STAGE_PREVIOUS[stage]], 0.02, 12.0,
                   f"{stage} start")
    target_mpc = {arm: plan[STAGE_TARGET[stage]], standby: standby_target}

    request = PointsSeqTrackingWithJointsRequest()
    request.left_poses = PoseArray()
    request.right_poses = PoseArray()
    for side, field in (("left", request.left_poses), ("right", request.right_poses)):
        field.header.frame_id = "base"
        field.header.stamp = rospy.Time.now()
        field.poses = [ros_pose(target_mpc[side])]
    request.time_points = [duration]
    # This vector comes directly from currenState, already in WA2 MPC's 23-joint order.
    request.states = joints
    request.joint_num = 23
    request.max_period = 2.0
    request.weight = 1.0
    request.type = "quintic"
    result = {"stage": stage, "selected_arm": arm, "status": "prepared",
              "service": TRACK_SERVICE,
              "mpc_ee_topic_types": {side: pair[1] for side, pair in mpc_and_types.items()},
              "mpc_before": mpc, "joint_order": plan["initial_mpc_joint_order"],
              "joint_state_time": current_state.timeTrajectory[0],
              "targets_mpc_base": target_mpc,
              "duration_s": duration, "joint_num": 23, "states": joints,
              "time_points": request.time_points, "max_period": request.max_period,
              "weight": request.weight, "type": request.type}
    rospy.wait_for_service(TRACK_SERVICE, timeout=5)
    response = rospy.ServiceProxy(TRACK_SERVICE, PointsSeqTrackingWithJoints)(request)
    result["service_response"] = {"success": bool(response.success),
                                  "message": response.message}
    if not response.success:
        raise RuntimeError(f"MPC trajectory request failed: {response.message}")
    deadline = time.monotonic() + duration + request.max_period + 5
    while time.monotonic() < deadline:
        current = {side: wait_mpc_pose(rospy, side)[0]
                   for side in ("left", "right")}
        try:
            result["selected_reached"] = check_pose(current[arm], target_mpc[arm],
                                                     0.015, 10.0, "Selected arm")
            result["standby_held"] = check_pose(current[standby], standby_target,
                                                0.03, 12.0, "Standby arm")
        except ValueError:
            rospy.sleep(0.2)
            continue
        result["mpc_after"] = current
        result["status"] = "reached"
        return result
    raise RuntimeError("MPC service returned success, but TCP did not reach target in time")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--plan", required=True)
    parser.add_argument("--stage", choices=tuple(STAGE_TARGET), required=True)
    parser.add_argument("--duration", type=float, default=6.0)
    parser.add_argument("--max-visual-age", type=float, default=120.0)
    parser.add_argument("--output", required=True)
    parser.add_argument("--execute", action="store_true", required=True)
    args = parser.parse_args()
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    try:
        result = run(args.plan, args.stage, args.duration, args.max_visual_age)
    except Exception as exc:
        output.write_text(json.dumps({"status": "failed", "stage": args.stage,
                                      "error": str(exc)}, indent=2) + "\n")
        raise
    output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
