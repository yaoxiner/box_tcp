"""Send the recorded dual-arm WA2 initial pose and 23 joints through MPC."""

import argparse
import json
import math
import os
import tempfile
import time
from pathlib import Path

from mpc_side_motion import check_pose, ros_pose, set_ros_ip, wait_mpc_pose


SERVICE = "/wa/points_seq_tracking_with_joints"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--initial", required=True)
    parser.add_argument("--duration", type=float, default=8.0)
    parser.add_argument("--output", required=True)
    parser.add_argument("--execute", action="store_true", required=True)
    args = parser.parse_args()
    if not 3 <= args.duration <= 30:
        raise ValueError("Initial pose duration must be 3..30 s")
    initial = json.loads(Path(args.initial).read_text())
    joints = initial["joint_positions_rad"]
    if len(initial["joint_order"]) != 23 or len(joints) != 23 or not all(map(math.isfinite, joints)):
        raise ValueError("Initial posture needs 23 WA2 MPC joints")
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    set_ros_ip()
    os.environ["ROS_LOG_DIR"] = tempfile.mkdtemp(prefix="box_mpc_initial_ros_")
    import rospy
    from geometry_msgs.msg import PoseArray
    from mpc_target.srv import PointsSeqTrackingWithJoints, PointsSeqTrackingWithJointsRequest

    rospy.init_node("box_mpc_return_initial", anonymous=True)
    current = {arm: wait_mpc_pose(rospy, arm)[0] for arm in ("left", "right")}
    for arm in ("left", "right"):
        check_pose(current[arm], initial["tcp"][arm], 0.5, 90.0, f"{arm} start")
    request = PointsSeqTrackingWithJointsRequest()
    for arm in ("left", "right"):
        array = PoseArray()
        array.header.frame_id = "base"
        array.header.stamp = rospy.Time.now()
        array.poses = [ros_pose(initial["tcp"][arm])]
        setattr(request, f"{arm}_poses", array)
    request.time_points = [args.duration]
    request.states = joints
    request.joint_num = 23
    request.max_period = 2.0
    request.weight = 1.0
    request.type = "quintic"
    rospy.wait_for_service(SERVICE, timeout=5)
    response = rospy.ServiceProxy(SERVICE, PointsSeqTrackingWithJoints)(request)
    result = {"service": SERVICE, "status": "request_succeeded" if response.success else "request_failed",
              "success": bool(response.success), "message": response.message,
              "duration_s": args.duration, "joint_num": 23,
              "joint_order": initial["joint_order"], "states": joints,
              "targets_mpc_base": initial["tcp"], "mpc_before": current}
    output.write_text(json.dumps(result, indent=2) + "\n")
    if not response.success:
        raise RuntimeError(f"MPC initial posture request failed: {response.message}")
    deadline = time.monotonic() + args.duration + 7
    while time.monotonic() < deadline:
        reached = {arm: wait_mpc_pose(rospy, arm)[0] for arm in ("left", "right")}
        try:
            for arm in ("left", "right"):
                check_pose(reached[arm], initial["tcp"][arm], 0.02, 10.0, f"{arm} target")
        except ValueError:
            rospy.sleep(0.2)
            continue
        result["status"] = "reached"
        result["mpc_after"] = reached
        output.write_text(json.dumps(result, indent=2) + "\n")
        print(json.dumps(result, indent=2))
        return
    raise RuntimeError(f"MPC initial posture was accepted but did not reach target; see {output}")


if __name__ == "__main__":
    main()
