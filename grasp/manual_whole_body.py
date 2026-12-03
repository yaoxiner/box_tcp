"""Preview or manually send one whole_body MoveJByPose request; no IK/FK calls."""

import argparse
import json
import math
import os
import socket
import tempfile
import time
from pathlib import Path
from urllib.parse import urlparse


SERVICE = "/zj_humanoid/upperlimb/movej_by_pose/whole_body"
TCP_TOPICS = {
    "right": "/zj_humanoid/upperlimb/tcp_pose/right_arm",
    "left": "/zj_humanoid/upperlimb/tcp_pose/left_arm",
}


def finite(values, count, name):
    if len(values) != count or not all(math.isfinite(float(value)) for value in values):
        raise ValueError(f"{name} needs {count} finite values")
    return [float(value) for value in values]


def set_ros_ip():
    if os.environ.get("ROS_IP") or os.environ.get("ROS_HOSTNAME"):
        return
    host = urlparse(os.environ.get("ROS_MASTER_URI", "http://192.168.217.1:11311")).hostname
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
        sock.connect((host, 11311))
        os.environ["ROS_IP"] = sock.getsockname()[0]


def tcp_values(message):
    return {
        "position": [message.position.x, message.position.y, message.position.z],
        "quaternion_xyzw": [message.quaternion.x, message.quaternion.y,
                            message.quaternion.z, message.quaternion.w],
        "stamp": message.header.stamp.to_sec(),
    }


def request_pose_order(arm, arm_type):
    return [f"{arm}_target", f"{'left' if arm == 'right' else 'right'}_current"]


def execute(result):
    set_ros_ip()
    # Each invocation owns its ROS log directory, including when run as a host UID.
    os.environ["ROS_LOG_DIR"] = tempfile.mkdtemp(prefix="box_grasp_ros_")
    import rospy
    from geometry_msgs.msg import Pose
    from upperlimb.msg import Pose as UpperlimbPose
    from upperlimb.srv import MoveJByPose, MoveJByPoseRequest

    rospy.init_node("box_grasp_manual_whole_body", anonymous=True)
    arm = result["arm"]
    other = "left" if arm == "right" else "right"
    current = rospy.wait_for_message(TCP_TOPICS[arm], UpperlimbPose, timeout=5)
    standby = rospy.wait_for_message(TCP_TOPICS[other], UpperlimbPose, timeout=5)
    now = time.time()
    if now - current.header.stamp.to_sec() > 2 or now - standby.header.stamp.to_sec() > 2:
        raise ValueError("TCP topic is stale")
    target_pose = Pose()
    target_pose.position.x, target_pose.position.y, target_pose.position.z = result["target_tcp_position_base_m"]
    (target_pose.orientation.x, target_pose.orientation.y, target_pose.orientation.z,
     target_pose.orientation.w) = result["target_tcp_quaternion_xyzw"]
    standby_pose = Pose()
    standby_pose.position.x = standby.position.x
    standby_pose.position.y = standby.position.y
    standby_pose.position.z = standby.position.z
    standby_pose.orientation.x = standby.quaternion.x
    standby_pose.orientation.y = standby.quaternion.y
    standby_pose.orientation.z = standby.quaternion.z
    standby_pose.orientation.w = standby.quaternion.w
    request = MoveJByPoseRequest()
    # A selected arm plus waist still uses pose[0] for that arm.
    request.pose = [target_pose, standby_pose]
    request.q7 = [0.0, 0.0]
    request.v = result["v_rad_s"]
    request.acc = result["acc_rad_s2"]
    request.is_async = False
    request.arm_type = result["arm_type"]
    rospy.wait_for_service(SERVICE, timeout=5)
    response = rospy.ServiceProxy(SERVICE, MoveJByPose)(request)
    execution = {
        "tcp_before": tcp_values(current),
        "service_success": bool(response.success),
        "service_message": response.message,
    }
    if response.success:
        reached = rospy.wait_for_message(TCP_TOPICS[arm], UpperlimbPose, timeout=5)
        execution["tcp_after"] = tcp_values(reached)
    return execution


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--request", required=True, help="Prepared visual observation JSON")
    parser.add_argument("--offset-base", nargs=3, type=float,
                        help="New XYZ offset from the saved box center, in metres")
    parser.add_argument("--xyz", nargs=3, type=float, help="Absolute base-frame target XYZ, in metres")
    parser.add_argument("--v", type=float, default=0.05, help="Maximum joint speed, rad/s")
    parser.add_argument("--acc", type=float, default=0.05, help="Maximum joint acceleration, rad/s^2")
    parser.add_argument("--arm-type", type=int, choices=(9, 10, 11),
                        help="Single-arm mask: 9 left+waist, 10 right+waist; 11 needs a dual-arm command")
    parser.add_argument("--config", default="/opt/box_grasp/config/boxes.yaml")
    parser.add_argument("--execute", action="store_true", help="Send the motion request when run by the operator")
    parser.add_argument("--output", help="Write the preview or service result as JSON")
    args = parser.parse_args()
    if args.offset_base is not None and args.xyz is not None:
        parser.error("Use either --offset-base or --xyz")
    source = json.loads(Path(args.request).read_text())
    if args.execute and source.get("grasp_mode") == "side":
        raise ValueError("Side pregrasp must use the dual-arm arm_type=11 client")
    if source["frame"] != "zj_humanoid/BASE" or source["arm"] not in TCP_TOPICS:
        raise ValueError("Expected a prepared base-frame arm target")
    from profile import load_profiles
    policy = load_profiles(args.config)["robot"]["whole_body_arm_type"]
    arm_type = args.arm_type if args.arm_type is not None else policy[source["arm"]]
    if arm_type == policy["dual"]:
        raise ValueError("arm_type=11 requires a dual-arm command with two requested targets")
    if arm_type != policy[source["arm"]]:
        raise ValueError(f"{source['arm']} arm requires arm_type={policy[source['arm']]}")
    center = finite(source["box_center_base_m"], 3, "box center")
    target = finite(source["target_tcp_position_base_m"], 3, "target XYZ")
    if args.offset_base is not None:
        target = [x + y for x, y in zip(center, finite(args.offset_base, 3, "offset"))]
    if args.xyz is not None:
        target = finite(args.xyz, 3, "target XYZ")
    quaternion = finite(source["target_tcp_quaternion_xyzw"], 4, "quaternion")
    norm = math.sqrt(sum(value * value for value in quaternion))
    if abs(norm - 1.0) > 0.01:
        raise ValueError("Target quaternion is not normalized")
    if not 0 < args.v <= 0.2 or not 0 < args.acc <= 0.2:
        raise ValueError("Trial speed and acceleration must each be in (0, 0.2]")
    result = {
        "status": "preview", "service": SERVICE, "frame": source["frame"],
        "arm": source["arm"], "arm_type": arm_type,
        "request_pose_order": request_pose_order(source["arm"], arm_type),
        "box_center_base_m": center,
        "source_visual_stamp": source["source_visual_stamp"],
        "target_tcp_position_base_m": target,
        "target_tcp_quaternion_xyzw": quaternion,
        "offset_base_m": [x - y for x, y in zip(target, center)],
        "v_rad_s": args.v, "acc_rad_s2": args.acc, "is_async": False,
    }
    if args.execute:
        result["execution"] = execute(result)
        result["status"] = ("service_succeeded" if result["execution"]["service_success"]
                            else "service_failed")
    if args.output:
        output = Path(args.output)
        output.parent.mkdir(parents=True, exist_ok=True)
        output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
