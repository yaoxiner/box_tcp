"""Run one operator-requested SDK top-grasp stage with dual-arm targets."""

import argparse
import json
import math
import os
import tempfile
import time
from pathlib import Path

from dual_side_pregrasp import check_start_tcp, execute, orientation_error_deg
from manual_whole_body import SERVICE, TCP_TOPICS, tcp_values


STAGES = {"observation": "observation_tcp_base", "pregrasp": "pregrasp_tcp_base",
          "pregrasp_from_observation": "pregrasp_tcp_base", "grasp": "grasp_tcp_base",
          "grasp_step": "grasp_tcp_base", "lift": "lift_tcp_base"}
PREVIOUS = {"grasp": "pregrasp_tcp_base", "lift": "grasp_tcp_base"}


def check_observation_start(plan, observation, current):
    arm, standby = plan["selected_arm"], plan["standby_arm"]
    expected = plan["observation_tcp_base"]
    reached = observation.get("tcp_after", {})
    if (observation.get("status") != "reached" or observation.get("arm") != arm or
            not observation.get("execution", {}).get("service_success") or
            observation.get("source_visual_stamp") != plan["source_visual_stamp"] or
            math.dist(observation["target_tcp_position_base_m"], expected["position_m"]) > 0.005 or
            orientation_error_deg(observation["target_tcp_quaternion_xyzw"],
                                  expected["quaternion_xyzw"]) > 2 or
            math.dist(reached.get("position", []), expected["position_m"]) > 0.015):
        raise ValueError("The saved reached high observation does not match this top plan")
    if (math.dist(current[arm]["position"], reached["position"]) > 0.02 or
            orientation_error_deg(current[arm]["quaternion_xyzw"],
                                  reached["quaternion_xyzw"]) > 12):
        distance = math.dist(current[arm]["position"], reached["position"])
        angle = orientation_error_deg(current[arm]["quaternion_xyzw"],
                                      reached["quaternion_xyzw"])
        raise ValueError(f"Selected TCP is {distance:.3f} m and {angle:.1f} deg from the "
                         "saved high observation; use a fresh from-start pregrasp plan")
    return check_start_tcp(current[standby], plan["start_tcp_poses_base"][standby],
                           plan["start_position_tolerance_m"],
                           plan["start_orientation_tolerance_deg"])


def check_grasp_step_start(plan, previous, current):
    arm, standby = plan["selected_arm"], plan["standby_arm"]
    target = plan["grasp_tcp_base"]
    reached = previous.get("tcp_after", {})
    previous_target = previous.get("target_tcp_position_base_m", [])
    previous_quaternion = previous.get("target_tcp_quaternion_xyzw", [])
    delta = [a-b for a,b in zip(target["position_m"], previous_target)]
    if (previous.get("status") != "reached" or previous.get("stage") not in ("grasp", "grasp_step") or
            previous.get("arm") != arm or
            previous.get("source_visual_stamp") != plan["source_visual_stamp"] or
            len(previous_target) != 3 or len(delta) != 3 or
            math.dist(reached.get("position", []), previous_target) > 0.015 or
            orientation_error_deg(previous_quaternion, target["quaternion_xyzw"]) > 2 or
            max(abs(delta[0]), abs(delta[1])) > 0.005 or not -0.05 <= delta[2] < 0):
        raise ValueError("Previous reached grasp point does not support this downward adjustment")
    if (math.dist(current[arm]["position"], reached["position"]) > 0.01 or
            orientation_error_deg(current[arm]["quaternion_xyzw"],
                                  reached["quaternion_xyzw"]) > 12):
        raise ValueError("Selected TCP moved from the saved grasp trial point")
    check_start_tcp(current[standby], plan["start_tcp_poses_base"][standby],
                    plan["start_position_tolerance_m"],
                    plan["start_orientation_tolerance_deg"])
    return delta


def run(plan_path, stage, max_visual_age_s=120, previous_result_path=None):
    plan_path = Path(plan_path)
    plan = json.loads(plan_path.read_text())
    if plan.get("status") != "provisional_read_only" or plan.get("grasp_mode") != "top":
        raise ValueError("A checked top-grasp plan is required")
    if float(plan["box_height_m"]) < 0.040:
        raise ValueError("CAD height below 40 mm: top-grasp motion is forbidden")
    arm, standby = plan["selected_arm"], plan["standby_arm"]
    if (arm, standby) not in (("left", "right"), ("right", "left")):
        raise ValueError("Invalid selected arm")
    if stage not in ("pregrasp_from_observation", "grasp", "grasp_step", "lift"):
        age = time.time() - float(plan["source_visual_stamp"])
        if not -2 <= age <= max_visual_age_s:
            raise ValueError(f"Visual frame is stale ({age:.1f} s); capture again")
    if stage in PREVIOUS and previous_result_path is None and not (plan_path.parent / f"top_{'pregrasp' if stage == 'grasp' else 'grasp'}_result.json").is_file():
        raise ValueError("Previous top-grasp stage is missing")
    if stage in ("grasp_step", "lift") and previous_result_path is not None:
        previous_result_path = Path(previous_result_path)
        if (previous_result_path.parent.resolve() != plan_path.parent.resolve() or
                not (previous_result_path.name == "top_grasp_result.json" or
                     (previous_result_path.name.startswith("top_grasp_step_") and
                      previous_result_path.name.endswith("_result.json")))):
            raise ValueError("Previous grasp result must belong to this visual run")
    if stage == "grasp_step":
        if previous_result_path is None:
            raise ValueError("A reached previous grasp result is required for a grasp adjustment")
    if stage == "lift":
        hand_path = plan_path.parent / f"{arm}_hand_contact.json"
        hand = json.loads(hand_path.read_text())
        if (hand.get("status") != "service_succeeded" or hand.get("arm") != arm or
                hand.get("stage") != "contact" or abs(float(hand.get("thickness_m", 0)) - 0.025) > 1e-6):
            raise ValueError("A successful 25 mm contact hand service is required before lift")
    target = plan[STAGES[stage]]
    start = plan["start_tcp_poses_base"]
    result = {
        "status": "prepared", "stage": stage, "service": SERVICE,
        "arm": arm, "standby_arm": standby, "arm_type": 11,
        "request_pose_order": ["left_target", "right_target"],
        "target_tcp_poses_base": {side: plan["standby_tcp_base"] if side == standby else target
                                   for side in ("left", "right")},
        "recorded_start_tcp_pose_base": start,
        "max_start_position_error_m": plan["start_position_tolerance_m"],
        "max_start_orientation_error_deg": plan["start_orientation_tolerance_deg"],
        "target_tcp_position_base_m": target["position_m"],
        "target_tcp_quaternion_xyzw": target["quaternion_xyzw"],
        "v_rad_s": 0.05, "acc_rad_s2": 0.05, "is_async": False,
        "source_visual_stamp": plan["source_visual_stamp"],
        "calibration_status": plan["calibration_status"],
    }
    from manual_whole_body import set_ros_ip
    set_ros_ip()
    os.environ["ROS_LOG_DIR"] = tempfile.mkdtemp(prefix="box_top_ros_")
    import rospy
    from upperlimb.msg import Pose as UpperlimbPose
    rospy.init_node("box_sdk_top_grasp", anonymous=True)
    current = {side: tcp_values(rospy.wait_for_message(TCP_TOPICS[side], UpperlimbPose,
                                                      timeout=5)) for side in ("left", "right")}
    now = time.time()
    if any(abs(now - current[side]["stamp"]) > 2 for side in ("left", "right")):
        raise ValueError("Current SDK TCP topic is stale")
    if stage in ("observation", "pregrasp"):
        for side in ("left", "right"):
            check_start_tcp(current[side], start[side],
                            plan["start_position_tolerance_m"],
                            plan["start_orientation_tolerance_deg"])
    elif stage == "pregrasp_from_observation":
        observation = json.loads((plan_path.parent / "top_observation_result.json").read_text())
        check_observation_start(plan, observation, current)
    elif stage == "grasp_step":
        previous = json.loads(previous_result_path.read_text())
        delta = check_grasp_step_start(plan, previous, current)
        result["previous_grasp_result"] = str(previous_result_path)
        result["step_offset_base_m"] = delta
    else:
        previous_file = (previous_result_path if stage == "lift" and previous_result_path is not None
                         else plan_path.parent / f"top_{'pregrasp' if stage == 'grasp' else 'grasp'}_result.json")
        previous = json.loads(previous_file.read_text())
        expected = plan[PREVIOUS[stage]]
        reached = previous.get("tcp_after", {})
        if (previous.get("status") != "reached" or previous.get("arm") != arm or
                (stage == "lift" and previous.get("stage") not in ("grasp", "grasp_step")) or
                previous.get("source_visual_stamp") != plan["source_visual_stamp"] or
                math.dist(previous.get("target_tcp_position_base_m", []), expected["position_m"]) > 0.005 or
                orientation_error_deg(previous.get("target_tcp_quaternion_xyzw", []),
                                      expected["quaternion_xyzw"]) > 2 or
                math.dist(reached.get("position", []), expected["position_m"]) > 0.015):
            raise ValueError("Previous reached SDK top-grasp stage does not match this plan")
        if (math.dist(current[arm]["position"], expected["position_m"]) > 0.02 or
                orientation_error_deg(current[arm]["quaternion_xyzw"],
                                      expected["quaternion_xyzw"]) > 12):
            raise ValueError("Selected TCP moved from previous top-grasp target")
        check_start_tcp(current[standby], start[standby],
                        plan["start_position_tolerance_m"],
                        plan["start_orientation_tolerance_deg"])
    result["execution"] = execute(result)
    if not result["execution"]["service_success"]:
        result["status"] = "service_failed"
        return result
    deadline = time.monotonic() + 8
    while time.monotonic() < deadline:
        actual = tcp_values(rospy.wait_for_message(TCP_TOPICS[arm], UpperlimbPose, timeout=5))
        error = math.dist(actual["position"], target["position_m"])
        angle = orientation_error_deg(actual["quaternion_xyzw"], target["quaternion_xyzw"])
        if error <= 0.015 and angle <= 10:
            result["status"] = "reached"
            result["tcp_after"] = actual
            result["position_error_m"] = error
            result["orientation_error_deg"] = angle
            return result
        rospy.sleep(0.2)
    result["status"] = "not_reached"
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--plan", required=True)
    parser.add_argument("--stage", choices=tuple(STAGES), required=True)
    parser.add_argument("--output", required=True)
    parser.add_argument("--previous-result")
    parser.add_argument("--execute", action="store_true", required=True)
    args = parser.parse_args()
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    result = run(args.plan, args.stage, previous_result_path=args.previous_result)
    output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))
    if result["status"] != "reached":
        raise SystemExit(1)


if __name__ == "__main__":
    main()
