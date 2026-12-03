"""Convert a checked SDK-frame top-grasp plan into WA2 MPC frame, read-only."""

import argparse
import json
from pathlib import Path

from top_plan import build as build_top_plan


def to_mpc(pose):
    return {"position_m": [pose["position_m"][0], pose["position_m"][1],
                           pose["position_m"][2] + 0.35],
            "quaternion_xyzw": list(pose["quaternion_xyzw"])}


def build(run_dir, config, arm=None, tie_arm="right", pre_clearance_m=None,
          contact_clearance_m=None, away_tilt_deg=None):
    run_dir = Path(run_dir)
    config = Path(config)
    initial = json.loads((config.parent / "mpc_initial_wa2.json").read_text())
    if (initial.get("robot") != "WA2" or initial.get("tcp_frame") != "base" or
            len(initial.get("joint_order", [])) != 23 or
            len(initial.get("joint_positions_rad", [])) != 23 or
            set(initial.get("tcp", {})) != {"left", "right"}):
        raise ValueError("Expected the recorded WA2 MPC dual-arm 23-joint initial state")
    top = build_top_plan(run_dir, config, arm, tie_arm, pre_clearance_m,
                         contact_clearance_m, away_tilt_deg)
    selected = top["selected_arm"]
    standby = top["standby_arm"]
    result = {
        "status": "planned_read_only", "grasp_mode": "top",
        "calibration_status": top["calibration_status"],
        "box_id": top["box_id"], "face_down": top["face_down"],
        "contact_face": top["contact_face"],
        "box_height_m": top["box_height_m"],
        "hand_thickness_mm": top["finger_gap_m"] * 1000,
        "hand_sample_available": top["hand_sample_available"],
        "selected_arm": selected, "standby_arm": standby,
        "arm_selection": top["arm_selection"],
        "left_tcp_correction_base_m": top["left_tcp_correction_base_m"],
        "left_tcp_correction_source": top["left_tcp_correction_source"],
        "source_visual_stamp": top["source_visual_stamp"],
        "box_center_sdk_base_m": top["box_center_base_m"],
        "contact_face_upper_edge_midpoint_sdk_base_m":
            top["contact_face_upper_edge_midpoint_base_m"],
        "contact_face_axes_sdk_base": top["contact_face_axes_base"],
        "contact_face_model_axis_indices": top["contact_face_model_axis_indices"],
        "contact_face_dimensions_m": top["contact_face_dimensions_m"],
        "contact_face_signed_half_extents_m": top["contact_face_signed_half_extents_m"],
        "contact_face_tool_remainder_m": top["contact_face_tool_remainder_m"],
        "contact_face_template_source": top["contact_face_template_source"],
        "contact_face_pregrasp_offset_m": top["contact_face_pregrasp_offset_m"],
        "contact_face_grasp_offset_m": top["contact_face_grasp_offset_m"],
        "sdk_frame": "zj_humanoid/BASE", "mpc_frame": "base",
        "mpc_conversion": "WA2 documentation: preserve XY and quaternion, SDK Z +0.35 m",
        "sdk_to_mpc_translation_m": [0.0, 0.0, 0.35],
        "initial_mpc_joint_order": initial["joint_order"],
        "initial_mpc_joint_positions_rad": initial["joint_positions_rad"],
        "initial_mpc_state_time": initial["state_time"],
        "initial_mpc_tcp": initial["tcp"],
        "start_tolerance_position_m": top["start_position_tolerance_m"],
        "start_tolerance_orientation_deg": top["start_orientation_tolerance_deg"],
        "standby_mpc_base": initial["tcp"][standby],
        "observation_sdk_base": top["observation_tcp_base"],
        "pregrasp_sdk_base": top["pregrasp_tcp_base"],
        "grasp_sdk_base": top["grasp_tcp_base"],
        "lift_sdk_base": top["lift_tcp_base"],
        "observation_mpc_base": to_mpc(top["observation_tcp_base"]),
        "pregrasp_mpc_base": to_mpc(top["pregrasp_tcp_base"]),
        "grasp_mpc_base": to_mpc(top["grasp_tcp_base"]),
        "lift_mpc_base": to_mpc(top["lift_tcp_base"]),
        "orientation_source": top["orientation_source"],
        "away_from_robot_tilt_deg": top["away_from_robot_tilt_deg"],
        "nominal_hand_approach_base": top["nominal_hand_approach_base"],
        "tilted_hand_approach_base": top["tilted_hand_approach_base"],
        "finger_opposition_axis_base": top["finger_opposition_axis_base"],
        "pregrasp_clearance_above_top_m": top["pregrasp_clearance_above_top_m"],
        "high_observation_extra_base_z_m": top["high_observation_extra_base_z_m"],
        "pregrasp_from_high_observation_base_m": top["pregrasp_from_high_observation_base_m"],
        "grasp_from_pregrasp_base_m": top["grasp_from_pregrasp_base_m"],
        "trial_contact_clearance_above_top_m": top["trial_contact_clearance_above_top_m"],
    }
    (run_dir / "mpc_top_plan.json").write_text(json.dumps(result, indent=2) + "\n")
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--run-dir", required=True)
    parser.add_argument("--config", default="/opt/box_grasp/config/boxes.yaml")
    parser.add_argument("--arm", choices=("left", "right"))
    parser.add_argument("--tie-arm", choices=("left", "right"), default="right")
    parser.add_argument("--pre-clearance-m", type=float)
    parser.add_argument("--contact-clearance-m", type=float)
    parser.add_argument("--away-tilt-deg", type=float)
    args = parser.parse_args()
    print(json.dumps(build(args.run_dir, args.config, args.arm, args.tie_arm,
                           args.pre_clearance_m, args.contact_clearance_m,
                           args.away_tilt_deg), indent=2))


if __name__ == "__main__":
    main()
