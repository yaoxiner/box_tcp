"""Read-only FK verification of one WA2 right-arm IK solution."""

import argparse
import json
import math
import os
import socket
import time
from pathlib import Path
from urllib.parse import urlparse


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--ik-result", required=True)
    parser.add_argument("--output", required=True)
    args = parser.parse_args()
    ik = json.loads(Path(args.ik_result).read_text())
    if not ik["success"] or ik["solution_arm_types"] != [10]:
        raise ValueError("Expected a right arm plus waist IK solution")
    solution = ik["first_solution_joint_values"]
    if len(solution) != 12:
        raise ValueError("Expected 8 arm and 4 waist joint values")
    if not os.environ.get("ROS_IP") and not os.environ.get("ROS_HOSTNAME"):
        host = urlparse(os.environ.get("ROS_MASTER_URI", "http://192.168.217.1:11311")).hostname
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
            sock.connect((host, 11311))
            os.environ["ROS_IP"] = sock.getsockname()[0]
    import rospy
    from sensor_msgs.msg import JointState
    from upperlimb.srv import FK, FKRequest

    rospy.init_node("box_grasp_fk_check", anonymous=True)
    state = rospy.wait_for_message("/zj_humanoid/upperlimb/joint_states", JointState, timeout=5)
    if time.time() - state.header.stamp.to_sec() > 2:
        raise ValueError("Current joint state is stale")
    names = list(state.name)
    values = list(state.position)
    right_names = ["Chest_Z_R", "Shoulder_Y_R", "Shoulder_X_R", "Shoulder_Z_R",
                   "Elbow_R", "Wrist_Z_R", "Wrist_Y_R", "Wrist_X_R"]
    waist_names = ["Pitch_Y_B", "Pitch_Y_M", "Waist_Z", "Waist_Y"]
    for name, value in zip(right_names + waist_names, solution):
        values[names.index(name)] = value
    request = FKRequest()
    request.joints = values
    request.arm_type = 2
    service = "/zj_humanoid/upperlimb/FK/right_arm"
    rospy.wait_for_service(service, timeout=5)
    response = rospy.ServiceProxy(service, FK)(request)
    result = {"service": service, "success": bool(response.success), "message": response.message,
              "ik_target_base_m": ik["target_position_base_m"],
              "ik_target_quaternion_xyzw": ik["target_quaternion_xyzw"]}
    if response.success:
        pose = response.pose
        position = [pose.position.x, pose.position.y, pose.position.z]
        quaternion = [pose.orientation.x, pose.orientation.y, pose.orientation.z, pose.orientation.w]
        dot = abs(sum(a * b for a, b in zip(quaternion, ik["target_quaternion_xyzw"])))
        result.update({"fk_position_base_m": position, "fk_quaternion_xyzw": quaternion,
                       "position_error_m": math.dist(position, ik["target_position_base_m"]),
                       "rotation_error_deg": math.degrees(2 * math.acos(min(1.0, dot)))})
    Path(args.output).write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
