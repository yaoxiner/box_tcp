"""Build a read-only MPC side-grasp plan from a checked visual run."""

import argparse
import json
import math
from pathlib import Path

from left_trial_orientation import prepare as prepare_left_orientation
from prepare_side_pregrasp import prepare as prepare_side_pregrasp


RIGHT_REFERENCE = Path("outputs/side_full_box_060x025x140_20261130_161858/side_pregrasp_preview.json")


def build(run_dir, config, right_reference=RIGHT_REFERENCE):
    run_dir = Path(run_dir)
    initial = json.loads((Path(config).parent / "mpc_initial_wa2.json").read_text())
    if (initial.get("robot") != "WA2" or initial.get("tcp_frame") != "base" or
            len(initial.get("joint_order", [])) != 23 or
            len(initial.get("joint_positions_rad", [])) != 23):
        raise ValueError("Expected a recorded WA2 MPC 23-joint initial state")
    scan = json.loads((run_dir / "scan.json").read_text())
    if scan.get("grasp_mode") != "side" or scan.get("box_id") != "box_060x025x140":
        raise ValueError("This calibrated MPC trial requires a checked 60x25x140 mm side grasp")
    arm = scan.get("selected_arm")
    if arm not in ("left", "right"):
        raise ValueError("The visual run did not select an arm")
    left_quaternion = None
    if arm == "left":
        left = prepare_left_orientation(run_dir / "orientation.json",
                                        run_dir / "side_selection.json", right_reference, 40.0)
        left_quaternion = left["left_tcp_quaternion_xyzw"]
        (run_dir / "mpc_left_orientation.json").write_text(json.dumps(left, indent=2) + "\n")
    preview = prepare_side_pregrasp(run_dir / "scan.json", config, left_quaternion)
    if preview["arm"] != arm or preview["side_offset_plan"] is None:
        raise ValueError("The side plan disagrees with the selected arm")
    center = preview["box_center_base_m"]
    offset = preview["side_offset_plan"]["grasp_offset_base_m"]
    grasp_xyz = [a + b for a, b in zip(center, offset)]
    pre_xyz = preview["target_tcp_position_base_m"]
    if math.dist(grasp_xyz, pre_xyz) < 0.02 or math.dist(grasp_xyz, pre_xyz) > 0.25:
        raise ValueError("Unexpected pregrasp-to-grasp travel")
    standby_arm = "left" if arm == "right" else "right"
    def to_mpc(pose):
        return {"position_m": [pose["position_m"][0], pose["position_m"][1],
                               pose["position_m"][2] + 0.35],
                "quaternion_xyzw": list(pose["quaternion_xyzw"])}
    pregrasp_sdk = {"position_m": pre_xyz,
                    "quaternion_xyzw": preview["target_tcp_quaternion_xyzw"]}
    grasp_sdk = {"position_m": grasp_xyz,
                "quaternion_xyzw": preview["target_tcp_quaternion_xyzw"]}
    lift_sdk = {"position_m": [grasp_xyz[0], grasp_xyz[1], grasp_xyz[2] + 0.2],
               "quaternion_xyzw": preview["target_tcp_quaternion_xyzw"]}
    result = {
        "status": "planned_read_only", "box_id": scan["box_id"],
        "selected_arm": arm, "standby_arm": standby_arm,
        "source_visual_stamp": preview["source_visual_stamp"],
        "box_horizontal_yaw_deg": preview["box_horizontal_yaw_deg"],
        "box_center_sdk_base_m": center,
        "sdk_frame": "zj_humanoid/BASE", "mpc_frame": "base",
        "mpc_conversion": "WA2 documentation: preserve XY and quaternion, SDK Z +0.35 m",
        "sdk_to_mpc_translation_m": [0.0, 0.0, 0.35],
        "initial_mpc_joint_order": initial["joint_order"],
        "initial_mpc_joint_positions_rad": initial["joint_positions_rad"],
        "initial_mpc_state_time": initial["state_time"],
        "initial_mpc_tcp": initial["tcp"],
        "start_tolerance_position_m": preview["max_start_position_error_m"],
        "start_tolerance_orientation_deg": preview["max_start_orientation_error_deg"],
        "standby_mpc_base": initial["tcp"][standby_arm],
        "pregrasp_sdk_base": pregrasp_sdk,
        "grasp_sdk_base": grasp_sdk,
        "lift_sdk_base": lift_sdk,
        "pregrasp_mpc_base": to_mpc(pregrasp_sdk),
        "grasp_mpc_base": to_mpc(grasp_sdk),
        "lift_mpc_base": to_mpc(lift_sdk),
        "offset_plan": preview["side_offset_plan"],
        "hand_thickness_mm": 25,
    }
    (run_dir / "mpc_side_plan.json").write_text(json.dumps(result, indent=2) + "\n")
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--run-dir", required=True)
    parser.add_argument("--config", default="/opt/box_grasp/config/boxes.yaml")
    parser.add_argument("--right-reference", default=str(RIGHT_REFERENCE))
    args = parser.parse_args()
    print(json.dumps(build(args.run_dir, args.config, args.right_reference), indent=2))


if __name__ == "__main__":
    main()
