"""Read-only IK check for a prepared single-arm observation pose."""

import argparse
import json
import os
import socket
import time
from pathlib import Path
from urllib.parse import urlparse


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--request", required=True)
    parser.add_argument("--output", required=True)
    parser.add_argument("--arm", choices=("left", "right"), help="Override arm for read-only IK comparison")
    parser.add_argument("--quaternion", nargs=4, type=float,
                        help="Override target xyzw for a read-only orientation reachability check")
    parser.add_argument("--position", nargs=3, type=float,
                        help="Override target base xyz for a read-only reachability check")
    parser.add_argument("--seed", choices=("default", "current8", "current12", "current22"), default="default")
    args = parser.parse_args()
    request_data = json.loads(Path(args.request).read_text())
    arm = args.arm or request_data["arm"]
    if arm not in ("left", "right"):
        raise ValueError("Expected one arm")
    if not os.environ.get("ROS_IP") and not os.environ.get("ROS_HOSTNAME"):
        host = urlparse(os.environ.get("ROS_MASTER_URI", "http://192.168.217.1:11311")).hostname
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
            sock.connect((host, 11311))
            os.environ["ROS_IP"] = sock.getsockname()[0]
    import rospy
    from geometry_msgs.msg import Pose
    from ros_compat._IK import IK, IKRequest

    rospy.init_node("box_grasp_ik_check", anonymous=True)
    target = Pose()
    target.position.x, target.position.y, target.position.z = (
        args.position or request_data["target_tcp_position_base_m"])
    (target.orientation.x, target.orientation.y, target.orientation.z,
     target.orientation.w) = args.quaternion or request_data["target_tcp_quaternion_xyzw"]
    request = IKRequest()
    # The robot's live IK request uses Pose[2]; single-arm targets use index 0.
    request.pose = [target, Pose()]
    request.q7 = 0.0
    request.q_init = []
    request.q_ref = []
    if args.seed != "default":
        from sensor_msgs.msg import JointState
        from profile import load_profiles
        robot = load_profiles("/opt/box_grasp/config/boxes.yaml")["robot"]
        state = rospy.wait_for_message(robot["arm_joint_state_topic"], JointState, timeout=5)
        if time.time() - state.header.stamp.to_sec() > 2:
            raise ValueError("Arm joint state is stale")
        positions = dict(zip(state.name, state.position))
        if args.seed == "current22":
            names = list(robot["arm_joint_order"]["left"]) + list(robot["arm_joint_order"]["right"])
            names += ["Neck_Z", "Neck_Y", "Pitch_Y_B", "Pitch_Y_M", "Waist_Z", "Waist_Y"]
        else:
            names = list(robot["arm_joint_order"][arm])
        if args.seed == "current12":
            names += ["Pitch_Y_B", "Pitch_Y_M", "Waist_Z", "Waist_Y"]
        request.q_init = [positions[name] for name in names]
        request.q_ref = list(request.q_init)
    request.arm_type = 2 if arm == "right" else 1
    service = f"/zj_humanoid/upperlimb/IK/{arm}_arm"
    rospy.wait_for_service(service, timeout=5)
    response = rospy.ServiceProxy(service, IK)(request)
    result = {"service": service, "success": bool(response.success),
              "message": response.message, "solutions": int(response.nums),
              "target_quaternion_xyzw": args.quaternion or request_data["target_tcp_quaternion_xyzw"],
              "target_position_base_m": args.position or request_data["target_tcp_position_base_m"],
              "seed": args.seed,
              "seed_joint_count": len(request.q_init),
              "first_solution_joint_count": len(response.joints[0].joint) if response.joints else 0,
              "first_solution_joint_values": list(response.joints[0].joint) if response.joints else [],
              "solution_arm_types": list(response.arm_type)}
    Path(args.output).write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
