"""Read-only check that both SDK TCPs are at the saved top-grasp start."""

import argparse
import json
import os
import tempfile
import time
from pathlib import Path

from dual_side_pregrasp import check_start_tcp
from manual_whole_body import TCP_TOPICS, set_ros_ip, tcp_values


def check(plan, current, now):
    start = plan["start_tcp_poses_base"]
    checks = {}
    for side in ("left", "right"):
        if abs(now - current[side]["stamp"]) > 2:
            raise ValueError(f"{side} SDK TCP topic is stale")
        checks[side] = check_start_tcp(current[side], start[side],
                                       plan["start_position_tolerance_m"],
                                       plan["start_orientation_tolerance_deg"])
    return {"status": "at_start", "selected_arm": plan["selected_arm"],
            "frame": plan["frame"], "checks": checks, "current_tcp": current}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--plan", required=True)
    parser.add_argument("--output", required=True)
    args = parser.parse_args()
    plan = json.loads(Path(args.plan).read_text())
    if plan.get("status") != "provisional_read_only" or plan.get("grasp_mode") != "top":
        raise ValueError("A checked top-grasp plan is required")
    set_ros_ip()
    os.environ["ROS_LOG_DIR"] = tempfile.mkdtemp(prefix="box_top_start_ros_")
    import rospy
    from upperlimb.msg import Pose as UpperlimbPose
    rospy.init_node("box_top_start_check", anonymous=True)
    current = {side: tcp_values(rospy.wait_for_message(TCP_TOPICS[side], UpperlimbPose,
                                                      timeout=5)) for side in ("left", "right")}
    result = check(plan, current, time.time())
    Path(args.output).write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({"status": result["status"], "checks": result["checks"]}, indent=2))


if __name__ == "__main__":
    main()
