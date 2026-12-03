"""Read-only IK scan of candidate observation positions near a visual box."""

import argparse
import itertools
import json
import math
import os
import socket
from pathlib import Path
from urllib.parse import urlparse


def values(text):
    return [float(part) for part in text.split(",")]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--request", required=True)
    parser.add_argument("--output", required=True)
    parser.add_argument("--arm", choices=("left", "right"), required=True)
    parser.add_argument("--quaternion", nargs=4, type=float, required=True)
    parser.add_argument("--x", type=values, required=True)
    parser.add_argument("--y", type=values, required=True)
    parser.add_argument("--z", type=values, required=True)
    args = parser.parse_args()
    planned = json.loads(Path(args.request).read_text())
    reference = planned["target_tcp_position_base_m"]
    points = sorted(itertools.product(args.x, args.y, args.z),
                    key=lambda point: math.dist(point, reference))
    if not os.environ.get("ROS_IP") and not os.environ.get("ROS_HOSTNAME"):
        host = urlparse(os.environ.get("ROS_MASTER_URI", "http://192.168.217.1:11311")).hostname
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
            sock.connect((host, 11311))
            os.environ["ROS_IP"] = sock.getsockname()[0]
    import rospy
    from geometry_msgs.msg import Pose
    from ros_compat._IK import IK, IKRequest

    rospy.init_node("box_grasp_ik_scan", anonymous=True)
    service = f"/zj_humanoid/upperlimb/IK/{args.arm}_arm"
    rospy.wait_for_service(service, timeout=5)
    proxy = rospy.ServiceProxy(service, IK)
    records = []
    for x, y, z in points:
        pose = Pose()
        pose.position.x, pose.position.y, pose.position.z = x, y, z
        (pose.orientation.x, pose.orientation.y, pose.orientation.z,
         pose.orientation.w) = args.quaternion
        request = IKRequest()
        request.pose = [pose, Pose()]
        request.q7 = 0.0
        request.q_init = []
        request.q_ref = []
        request.arm_type = 1 if args.arm == "left" else 2
        response = proxy(request)
        records.append({"position_base_m": [x, y, z], "success": bool(response.success),
                        "solutions": int(response.nums), "message": response.message,
                        "distance_from_requested_m": math.dist((x, y, z), reference)})
        print(records[-1], flush=True)
    output = {"arm": args.arm, "service": service, "quaternion_xyzw": args.quaternion,
              "original_target_base_m": reference, "results": records}
    Path(args.output).write_text(json.dumps(output, indent=2) + "\n")


if __name__ == "__main__":
    main()
