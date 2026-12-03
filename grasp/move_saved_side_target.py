"""Move to an offset from a saved box center without acquiring another image."""

import argparse
import json
import math
import os
import sys
import tempfile
import time
from pathlib import Path

from manual_whole_body import SERVICE, TCP_TOPICS, set_ros_ip, tcp_values


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--request", required=True)
    parser.add_argument("--offset-base", nargs=3, type=float, required=True)
    parser.add_argument("--prior-motion", help="Require the current selected-arm TCP near this motion target")
    parser.add_argument("--lift-current-z", type=float,
                        help="On execution, add this many metres to the current selected-arm TCP base Z")
    parser.add_argument("--output", required=True)
    parser.add_argument("--execute", action="store_true")
    args = parser.parse_args()
    if args.lift_current_z is not None and (not args.prior_motion or
            not math.isfinite(args.lift_current_z) or not 0 < args.lift_current_z <= 0.3):
        raise ValueError("Lift needs prior motion and a Z increase in (0, 0.3] m")

    saved = json.loads(Path(args.request).read_text())
    arm = saved.get("arm")
    if (saved.get("frame") != "zj_humanoid/BASE" or arm not in ("left", "right")
            or saved.get("arm_type") != 11 or saved.get("grasp_mode") != "side"
            or not saved.get("execution", {}).get("service_success")):
        raise ValueError("Expected a successfully executed dual side pregrasp")
    reached = saved["execution"].get("tcp_after", {}).get(arm, {}).get("position")
    if reached is None or math.dist(reached, saved["target_tcp_position_base_m"]) > 0.01:
        raise ValueError("Saved selected-arm pregrasp did not reach its target within 10 mm")
    center = saved["box_center_base_m"]
    quaternion = saved["target_tcp_quaternion_xyzw"]
    if (len(center) != 3 or len(quaternion) != 4 or
            not all(math.isfinite(float(x)) for x in center + quaternion + args.offset_base)):
        raise ValueError("Saved pose or requested offset is invalid")
    target = [float(a) + b for a, b in zip(center, args.offset_base)]
    prior_target = None
    if args.prior_motion:
        prior = json.loads(Path(args.prior_motion).read_text())
        if (prior.get("status") != "service_succeeded" or
                prior.get("frame") != "zj_humanoid/BASE" or
                prior.get("box_center_base_m") != center or
                prior.get("arm", arm) != arm):
            raise ValueError("Prior motion was not successful for this box pose")
        prior_target = prior.get("target_tcp_position_base_m",
                                 prior.get(f"{arm}_target_tcp_position_base_m"))
        if prior_target is None:
            raise ValueError("Prior motion has no selected-arm target")
    result = {
        "status": "preview", "service": SERVICE, "frame": "zj_humanoid/BASE",
        "arm": arm, "arm_type": 11,
        "request_pose_order": ["left_target" if arm == "left" else "left_current",
                               "right_target" if arm == "right" else "right_current"],
        "source_visual_stamp": saved["source_visual_stamp"],
        "box_center_base_m": center, "offset_base_m": args.offset_base,
        "target_tcp_position_base_m": target,
        "target_tcp_quaternion_xyzw": quaternion,
        f"{arm}_target_tcp_position_base_m": target,
        f"{arm}_target_tcp_quaternion_xyzw": quaternion,
        "v_rad_s": 0.05, "acc_rad_s2": 0.05, "is_async": False,
    }
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    if args.execute:
        set_ros_ip()
        os.environ["ROS_LOG_DIR"] = tempfile.mkdtemp(prefix="box_grasp_ros_")
        import rospy
        from geometry_msgs.msg import Pose
        from upperlimb.msg import Pose as UpperlimbPose
        from upperlimb.srv import MoveJByPose, MoveJByPoseRequest

        rospy.init_node("box_grasp_saved_side_target", anonymous=True)
        current = {
            arm: tcp_values(rospy.wait_for_message(TCP_TOPICS[arm], UpperlimbPose, timeout=5))
            for arm in ("left", "right")
        }
        now = time.time()
        if any(abs(now - values["stamp"]) > 2 for values in current.values()):
            raise ValueError("Current TCP topic is stale")
        if prior_target is not None and math.dist(current[arm]["position"], prior_target) > 0.02:
            raise ValueError("Selected-arm TCP moved more than 20 mm from the grasp target; lift refused")
        if args.lift_current_z is not None:
            target = list(current[arm]["position"])
            target[2] += args.lift_current_z
            quaternion = current[arm]["quaternion_xyzw"]
            result["target_tcp_position_base_m"] = target
            result["target_tcp_quaternion_xyzw"] = quaternion
            result[f"{arm}_target_tcp_position_base_m"] = target
            result[f"{arm}_target_tcp_quaternion_xyzw"] = quaternion
            result["offset_base_m"] = [a - b for a, b in zip(target, center)]
            result["lift_delta_base_z_m"] = args.lift_current_z
        poses = {}
        for side in ("left", "right"):
            position = target if side == arm else current[side]["position"]
            rotation = quaternion if side == arm else current[side]["quaternion_xyzw"]
            pose = Pose()
            pose.position.x, pose.position.y, pose.position.z = position
            (pose.orientation.x, pose.orientation.y, pose.orientation.z,
             pose.orientation.w) = rotation
            poses[side] = pose
        request = MoveJByPoseRequest()
        request.pose = [poses["left"], poses["right"]]
        request.q7 = [0.0, 0.0]
        request.v = 0.05
        request.acc = 0.05
        request.is_async = False
        request.arm_type = 11
        other = "right" if arm == "left" else "left"
        result[f"{other}_hold_tcp_pose_base"] = current[other]
        result[f"{arm}_tcp_before"] = current[arm]
        output.write_text(json.dumps(result, indent=2) + "\n")
        rospy.wait_for_service(SERVICE, timeout=5)
        response = rospy.ServiceProxy(SERVICE, MoveJByPose)(request)
        result["status"] = "service_succeeded" if response.success else "service_failed"
        result["service_message"] = response.message
        if response.success:
            result[f"{arm}_tcp_after"] = tcp_values(rospy.wait_for_message(
                TCP_TOPICS[arm], UpperlimbPose, timeout=5))
            result["arrival_error_m"] = math.dist(
                result[f"{arm}_tcp_after"]["position"], target)
            if result["arrival_error_m"] > 0.01:
                result["status"] = "target_not_reached"
    output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))
    if result["status"] in ("service_failed", "target_not_reached"):
        sys.exit(1)


if __name__ == "__main__":
    main()
