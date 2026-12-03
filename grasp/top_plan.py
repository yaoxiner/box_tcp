"""Prepare a provisional SDK top-grasp sequence from one checked visual frame."""

import argparse
import json
import math
from pathlib import Path

from face_frame import (axis_angle, dot, face_axes, from_local, rotate_calibrated_quaternion,
                        upper_face_pair_anchor, offset_from_half_extents)
from left_trial_orientation import multiply, rotate, unit
from profile import load_profiles


def shifted(center, direction, distance):
    return [float(a) + distance * float(b) for a, b in zip(center, direction)]


def choose_top_arm(center, pinch_axis, gap, tie_arm, minimum_lateral_m, override=None):
    """Choose by which end of the pinch axis is nearer the robot (base -X)."""
    if not 0 <= minimum_lateral_m < gap:
        raise ValueError("Invalid top-arm lateral tie threshold")
    if abs(pinch_axis[0]) < 1e-6:
        far, near = None, None
        far_minus_near_y = 0.0
        far_minus_near_x = 0.0
    else:
        sign = 1.0 if pinch_axis[0] > 0 else -1.0
        far_direction = [sign * value for value in pinch_axis]
        far = shifted(center, far_direction, gap / 2)
        near = shifted(center, far_direction, -gap / 2)
        far_minus_near_y = far[1] - near[1]
        far_minus_near_x = far[0] - near[0]
    decisive = far_minus_near_x > minimum_lateral_m
    by_geometry = ("left" if decisive and far_minus_near_y > minimum_lateral_m else
                   "right" if decisive and far_minus_near_y < -minimum_lateral_m else tie_arm)
    selected = override or by_geometry
    return {
        "selected_arm": selected,
        "selection_reason": "operator_override" if override else
                            "near_right_end" if decisive and by_geometry == "left" and far_minus_near_y > minimum_lateral_m else
                            "near_left_end" if decisive and by_geometry == "right" and far_minus_near_y < -minimum_lateral_m else
                            "near_tie",
        "far_end_base_m": far, "near_end_base_m": near,
        "far_minus_near_x_m": far_minus_near_x,
        "far_minus_near_y_m": far_minus_near_y,
        "minimum_lateral_separation_m": minimum_lateral_m,
        "tie_preferred_arm": tie_arm,
        "rule": "near_right_end_uses_left_arm; near_left_end_uses_right_arm; near_tie_uses_tie_preferred_arm",
    }


def rotate_xy_correction(reference_correction, reference_pinch, current_pinch):
    """Carry the measured left-hand correction with box yaw, as in side grasp."""
    reference_yaw = math.atan2(reference_pinch[1], reference_pinch[0])
    current_yaw = math.atan2(current_pinch[1], current_pinch[0])
    angle = current_yaw - reference_yaw
    c, s = math.cos(angle), math.sin(angle)
    x, y, z = map(float, reference_correction)
    return [c*x-s*y, s*x+c*y, z]


def build(run_dir, config_path, arm=None, tie_arm="right", pre_clearance_m=None,
          contact_clearance_m=None, away_tilt_deg=None):
    directory = Path(run_dir)
    summary = json.loads((directory / "summary.json").read_text())
    grasp = json.loads((directory / "grasp_plan.json").read_text())
    orientation = json.loads((directory / "orientation.json").read_text())
    metadata = json.loads((directory / "metadata.json").read_text())
    if (summary.get("status") != "valid" or not summary.get("pose_quality", {}).get("accepted") or
            grasp.get("status") != "valid" or grasp.get("grasp_mode") != "top" or
            orientation.get("grasp_mode") != "top" or orientation.get("frame") != "zj_humanoid/BASE"):
        raise ValueError("A quality-checked top-grasp visual frame is required")
    if summary["pose_quality"].get("metrics", {}).get("silhouette_iou", 0) < 0.75:
        raise ValueError("Top grasp requires CAD silhouette IoU >= 0.75")
    if not (orientation["box_id"] == grasp["box_id"] and
            orientation["face_down"] == grasp["face_down_from_pose"] and
            orientation["contact_face"] == grasp["contact_face"]):
        raise ValueError("Visual grasp files disagree on box or support face")
    stamp = float(metadata["color_stamp"])
    if abs(float(orientation["visual_stamp"]) - stamp) > 0.001:
        raise ValueError("RGB and head TF belong to different frames")
    tf_gap = min(abs(float(value) - stamp) for value in orientation["tf_stamp_range"])
    if tf_gap > 0.5:
        raise ValueError("Head TF is more than 0.5 s from the image")
    profiles = load_profiles(config_path)
    box = profiles["boxes"][orientation["box_id"]]
    tuning = box.get("top_grasp_tuning", {})
    if pre_clearance_m is None:
        pre_clearance_m = float(tuning.get("pregrasp_clearance_above_top_m", 0.15))
    if away_tilt_deg is None:
        away_tilt_deg = float(tuning.get("away_from_robot_tilt_deg", 0.0))
    if not math.isfinite(away_tilt_deg) or not 0.0 <= away_tilt_deg <= 60.0:
        raise ValueError("Top away-from-robot tilt must be 0..60 degrees")
    dims = list(map(float, box["dimensions_m"]))
    if any(abs(a - b) > 1e-5 for a, b in zip(dims, grasp["dimensions_xyz_m"])):
        raise ValueError("Selected CAD dimensions disagree with box profile")
    center = list(map(float, orientation["box_center_base_m"]))
    normal = unit(orientation["candidates"][0]["top_face_outward_base"])
    closing_axis = orientation["candidates"][0].get("finger_opposition_axis_base")
    if normal[2] < 0.7:
        raise ValueError("Top face is not sufficiently upward-facing for this trial")
    height = float(grasp["expected_height_m"])
    gap = float(grasp["opposed_face_distance_m"])
    if not (0 < height <= max(dims) and 0 < gap <= max(dims)):
        raise ValueError("Invalid top-grasp CAD height or finger gap")
    labels = list(grasp["face_label_by_normal_axis"])
    if (len(labels) != 3 or len(set(labels)) != 3 or
            grasp["face_down_from_pose"] not in labels or grasp["contact_face"] not in labels or
            grasp["face_down_from_pose"] == grasp["contact_face"]):
        raise ValueError("Cannot identify the three top-grasp CAD dimensions")
    up_index = labels.index(grasp["face_down_from_pose"])
    pinch_index = labels.index(grasp["contact_face"])
    tangent_index = next(i for i in range(3) if i not in (up_index, pinch_index))
    if abs(height-dims[up_index]) > 1e-5 or abs(gap-dims[pinch_index]) > 1e-5:
        raise ValueError("Top-grasp face dimensions disagree with CAD axes")
    dimensions_face = [gap, dims[tangent_index], height]
    if grasp["face_down_from_pose"] == "small":
        side_minimum = float(profiles["grasp_geometry"]["small"]["min_model_height_m"])
        if height >= side_minimum:
            raise ValueError("Current CAD rule requires a side grasp for this small-face-down pose")
    minimum = float(profiles["grasp_geometry"]["top_min_model_height_m"])
    if height < minimum:
        raise ValueError(f"CAD height {height * 1000:.3f} mm is below the "
                         f"{minimum * 1000:g} mm top-grasp minimum")
    if not 0.05 <= pre_clearance_m <= 0.3:
        raise ValueError("Invalid top pregrasp clearance")
    if contact_clearance_m is not None and not 0.0 <= contact_clearance_m < pre_clearance_m:
        raise ValueError("Invalid explicit top contact clearance")
    lift_m = float(tuning.get("lift_base_z_m", 0.2))
    if not 0.05 <= lift_m <= 0.4:
        raise ValueError("Top-grasp lift must be 0.05..0.4 m")
    template = profiles["robot"]["top_face_frame_template"]
    reference_axes = face_axes(template["reference_top_face_outward_base"],
                               template["reference_pinch_axis_base"])
    axes = face_axes(normal, closing_axis)
    # The opposed faces have no signed pinch direction. FoundationPose can
    # return the same physical box with both horizontal CAD axes reversed.
    # Keep the demonstrated hand on the same side of that symmetric pose.
    pinch_axis_flipped = dot(axes[0], reference_axes[0]) < 0
    if pinch_axis_flipped:
        axes = ([-x for x in axes[0]], [-x for x in axes[1]], axes[2])
    anchor = upper_face_pair_anchor(center, normal, height)
    if tie_arm not in ("left", "right") or arm not in (None, "left", "right"):
        raise ValueError("Arm must be left or right")
    arm_selection = choose_top_arm(
        center, axes[0], gap, tie_arm,
        gap * float(template["arm_selection_min_far_near_y_ratio"]), arm)
    arm = arm_selection["selected_arm"]
    standby = "left" if arm == "right" else "right"
    approach = [-value for value in normal]
    quaternion = rotate_calibrated_quaternion(
        reference_axes, axes, template[f"{arm}_tcp_quaternion_xyzw"])
    delta_tilt = away_tilt_deg - float(template["reference_away_tilt_deg"])
    if delta_tilt:
        quaternion = unit(multiply(axis_angle(axes[1], -delta_tilt), quaternion))
    tilted_approach = unit(rotate(axis_angle(axes[1], -away_tilt_deg), approach))
    orientation_source = ("right_25mm_contact_face_frame_trial" if arm == "right" else
                          "left_mirrored_contact_face_frame_unverified")
    axis = unit(rotate(quaternion, [0.0, 0.0, -1.0]))
    axis_error = math.degrees(math.acos(max(-1.0, min(1.0, sum(a*b for a,b in zip(axis, tilted_approach))))))
    if axis_error > 5:
        raise ValueError("TCP -Z disagrees with the tilted top approach")
    start = profiles["robot"]["side_pregrasp_test"]["start_tcp_pose_base"]
    hand_samples = profiles["robot"]["hand_grip_calibration_samples"][arm]
    hand_sample_available = any(abs(float(sample["thickness_m"]) - gap) < 1e-6
                                for sample in hand_samples)
    pre_adjustment = pre_clearance_m - float(template["reference_pregrasp_clearance_above_top_m"])
    reference_dims = list(map(float, template["reference_dimensions_face_m"]))
    signs = list(map(float, template["half_extent_sign_face"]))
    def stage_offset(key):
        reference = list(map(float, template[key]))
        reference[2] += reference_dims[2]/2  # stored offset starts at the upper edge
        return offset_from_half_extents(reference, reference_dims, dimensions_face, signs)
    observation_center_local, half_extent_local, observation_tool = stage_offset(
        "observation_offset_face_m")
    pregrasp_center_local, _, pregrasp_tool = stage_offset("pregrasp_offset_face_m")
    grasp_center_local, _, grasp_tool = stage_offset("grasp_offset_face_m")
    observation_center_local[2] += pre_adjustment
    pregrasp_center_local[2] += pre_adjustment
    observation_tool[2] += pre_adjustment
    pregrasp_tool[2] += pre_adjustment
    if contact_clearance_m is not None:
        grasp_center_local[2] = height/2 + contact_clearance_m
        grasp_tool[2] = contact_clearance_m
    observation_local = [*observation_center_local[:2], observation_center_local[2]-height/2]
    pregrasp_local = [*pregrasp_center_local[:2], pregrasp_center_local[2]-height/2]
    grasp_local = [*grasp_center_local[:2], grasp_center_local[2]-height/2]
    nominal_pregrasp_position = shifted(anchor, normal, pre_clearance_m)
    observation_position = from_local(center, axes, observation_center_local)
    pregrasp_position = from_local(center, axes, pregrasp_center_local)
    grasp_position = from_local(center, axes, grasp_center_local)
    left_correction = ([0.0, 0.0, 0.0] if arm == "right" else
                       rotate_xy_correction(template["left_tcp_correction_at_reference_base_m"],
                                            reference_axes[0], axes[0]))
    observation_position = [a+b for a,b in zip(observation_position, left_correction)]
    pregrasp_position = [a+b for a,b in zip(pregrasp_position, left_correction)]
    grasp_position = [a+b for a,b in zip(grasp_position, left_correction)]
    nominal_pregrasp_position = [a+b for a,b in zip(nominal_pregrasp_position,
                                                    left_correction)]
    from_observation = [a - b for a, b in zip(pregrasp_position, observation_position)]
    grasp_offset = [a - b for a, b in zip(grasp_position, pregrasp_position)]
    observation_extra_base = [a - b for a, b in zip(observation_position,
                                                    nominal_pregrasp_position)]
    lift_position = [grasp_position[0], grasp_position[1], grasp_position[2] + lift_m]
    result = {
        "status": "provisional_read_only", "frame": "zj_humanoid/BASE",
        "box_id": orientation["box_id"], "face_down": orientation["face_down"],
        "contact_face": orientation["contact_face"], "grasp_mode": "top",
        "selected_arm": arm, "standby_arm": standby,
        "selection_rule": arm_selection["rule"],
        "arm_selection": arm_selection,
        "left_tcp_correction_base_m": left_correction,
        "left_tcp_correction_source": template["left_tcp_correction_source"],
        "source_visual_stamp": stamp, "tf_nearest_gap_s": tf_gap,
        "box_center_base_m": center, "top_face_outward_base": normal,
        "finger_opposition_axis_base": axes[0],
        "pinch_axis_flipped_for_reference": pinch_axis_flipped,
        "contact_face_upper_edge_midpoint_base_m": anchor,
        "contact_face_axes_base": {"pinch": axes[0], "tangent": axes[1], "up": axes[2]},
        "contact_face_model_axis_indices": {"pinch": pinch_index,
                                            "tangent": tangent_index, "up": up_index},
        "contact_face_dimensions_m": dimensions_face,
        "contact_face_signed_half_extents_m": half_extent_local,
        "contact_face_tool_remainder_m": {
            "observation": observation_tool, "pregrasp": pregrasp_tool,
            "grasp": grasp_tool},
        "contact_face_observation_offset_m": observation_local,
        "contact_face_pregrasp_offset_m": pregrasp_local,
        "contact_face_grasp_offset_m": grasp_local,
        "contact_face_template_source": template["source_run"],
        "box_height_m": height, "finger_gap_m": gap,
        "hand_sample_available": hand_sample_available,
        "orientation_source": orientation_source,
        "away_from_robot_tilt_deg": away_tilt_deg,
        "nominal_hand_approach_base": approach,
        "tilted_hand_approach_base": tilted_approach,
        "tcp_minus_z_vs_approach_deg": axis_error,
        "pregrasp_clearance_above_top_m": pre_clearance_m,
        "high_observation_extra_base_z_m": observation_extra_base[2],
        "high_observation_from_nominal_base_m": observation_extra_base,
        "pregrasp_from_high_observation_base_m": from_observation,
        "grasp_from_pregrasp_base_m": grasp_offset,
        "trial_contact_clearance_above_top_m": contact_clearance_m,
        "start_tcp_poses_base": start,
        "start_position_tolerance_m": profiles["robot"]["side_pregrasp_test"]["max_start_position_error_m"],
        "start_orientation_tolerance_deg": profiles["robot"]["side_pregrasp_test"]["max_start_orientation_error_deg"],
        "standby_tcp_base": start[standby],
        "nominal_pregrasp_tcp_base": {"position_m": nominal_pregrasp_position,
                                      "quaternion_xyzw": quaternion},
        "observation_tcp_base": {"position_m": observation_position,
                                  "quaternion_xyzw": quaternion},
        "pregrasp_tcp_base": {"position_m": pregrasp_position,
                              "quaternion_xyzw": quaternion},
        "grasp_tcp_base": {"position_m": grasp_position,
                           "quaternion_xyzw": quaternion},
        "lift_tcp_base": {"position_m": lift_position,
                          "quaternion_xyzw": quaternion},
        "calibration_status": "top_contact_and_palm_orientation_unverified",
    }
    (directory / "top_grasp_plan.json").write_text(json.dumps(result, indent=2) + "\n")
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
