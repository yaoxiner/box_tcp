"""Prepare a visual side-grasp standoff pose; move only with --execute."""

import argparse
import json
import math
import time
from pathlib import Path

from dual_side_pregrasp import execute
from manual_whole_body import SERVICE
from profile import load_profiles
from side_offset import rotate_offset, with_dynamic_face_half_extents


def multiply(a, b):
    x, y, z, w = a
    X, Y, Z, W = b
    return [w * X + x * W + y * Z - z * Y,
            w * Y - x * Z + y * W + z * X,
            w * Z + x * Y - y * X + z * W,
            w * W - x * X - y * Y - z * Z]


def z_rotation(degrees):
    half = math.radians(degrees) / 2
    return [0.0, 0.0, math.sin(half), math.cos(half)]


def unit_quaternion(values):
    if len(values) != 4 or not all(math.isfinite(float(value)) for value in values):
        raise ValueError("TCP quaternion needs four finite xyzw values")
    norm = math.sqrt(sum(float(value) ** 2 for value in values))
    if norm < 1e-6:
        raise ValueError("TCP quaternion has zero length")
    return [float(value) / norm for value in values]


def rotate_vector(quaternion, vector):
    inverse = [-quaternion[0], -quaternion[1], -quaternion[2], quaternion[3]]
    return multiply(multiply(quaternion, [*vector, 0.0]), inverse)[:3]


def validate_visual_age(stamp, max_age_s, now=None):
    if not math.isfinite(max_age_s) or max_age_s <= 0:
        raise ValueError("max-age-s must be positive")
    age = (time.time() if now is None else now) - float(stamp)
    if not math.isfinite(age) or age < -2 or age > max_age_s:
        raise ValueError(f"Visual scan is stale for motion: age={age:.1f} s; rerun the visual scan")
    return age


def prepare(scan_path, config_path, left_quaternion=None, right_local_roll=None,
            right_base_yaw=None, speed=0.05, acceleration=0.05,
            offset_override=None, left_flat_compare=False):
    scan_path = Path(scan_path)
    directory = scan_path.parent
    scan = json.loads(scan_path.read_text())
    summary = json.loads((directory / "summary.json").read_text())
    plan = json.loads((directory / "grasp_plan.json").read_text())
    orientation = json.loads((directory / "orientation.json").read_text())
    selection = json.loads((directory / "side_selection.json").read_text())
    if (summary["status"] != "valid" or plan["status"] != "valid"
            or not summary["pose_quality"]["accepted"]
            or plan.get("grasp_mode") != "side"
            or orientation.get("grasp_mode") != "side"):
        raise ValueError("A valid, quality-checked side-grasp visual scan is required")
    if selection.get("status") != "selected" or selection.get("selected_arm") not in ("left", "right"):
        raise ValueError("The visual scan did not select one side-grasp arm")
    arm = selection["selected_arm"]
    if (scan.get("selected_arm") != arm or scan.get("box_id") != plan.get("box_id")
            or scan.get("box_id") != orientation.get("box_id")):
        raise ValueError("Scan, plan, orientation and arm selection disagree")
    if (scan.get("box_horizontal_yaw_deg") is not None and
            not math.isclose(float(scan["box_horizontal_yaw_deg"]),
                             float(selection["box_horizontal_yaw_deg"]), abs_tol=1e-6)):
        raise ValueError("Scan and arm selection box angles disagree")
    stamp = float(scan["visual_stamp"])
    if abs(stamp - float(orientation["visual_stamp"])) > 0.001:
        raise ValueError("Visual and orientation timestamps disagree")
    tf_gap = min(abs(float(value) - stamp) for value in orientation["tf_stamp_range"])
    if tf_gap > 0.5:
        raise ValueError("Head TF is more than 0.5 s from the image")
    center = [float(value) for value in orientation["box_center_base_m"]]
    if len(center) != 3 or not all(math.isfinite(value) for value in center):
        raise ValueError("Invalid box center in base frame")
    if any(abs(a - b) > 1e-5 for a, b in zip(center, scan["box_center_base_m"])):
        raise ValueError("Scan and orientation box centers disagree")
    index = selection["selected_candidate_index"]
    candidate = orientation["candidates"][index]
    outward = candidate["box_side_outward_base"]
    if (arm == "right" and outward[1] >= 0) or (arm == "left" and outward[1] <= 0):
        raise ValueError("Selected side normal points toward the wrong arm")

    profiles = load_profiles(config_path)
    robot = profiles["robot"]
    box_profile = profiles["boxes"][scan["box_id"]]
    dimensions = list(map(float, box_profile["dimensions_m"]))
    if (len(plan["dimensions_xyz_m"]) != 3 or
            any(abs(a-b) > 1e-5 for a,b in zip(dimensions, plan["dimensions_xyz_m"]))):
        raise ValueError("Selected side-grasp CAD dimensions disagree with the box profile")
    labels = list(plan["face_label_by_normal_axis"])
    if (len(labels) != 3 or len(set(labels)) != 3 or
            plan["face_down_from_pose"] == plan["contact_face"] or
            plan["face_down_from_pose"] not in labels or plan["contact_face"] not in labels):
        raise ValueError("Cannot identify the side-entry width of the contact faces")
    approach_axis = next(i for i, label in enumerate(labels)
                         if label not in (plan["face_down_from_pose"], plan["contact_face"]))
    pinch_axis = labels.index(plan["contact_face"])
    vertical_axis = labels.index(plan["face_down_from_pose"])
    approach_span_m = dimensions[approach_axis]
    gap_m = dimensions[pinch_axis]
    vertical_span_m = dimensions[vertical_axis]
    tuning = box_profile.get("side_grasp_tuning", {})
    reference_dimensions = [float(tuning["reference_contact_gap_m"]),
                            float(tuning["reference_approach_span_m"]),
                            float(tuning["reference_vertical_span_m"])]
    if (abs(float(plan["opposed_face_distance_m"])-gap_m)>1e-5 or
            abs(float(plan["expected_height_m"])-vertical_span_m)>1e-5):
        raise ValueError("Side-grasp contact gap or height disagrees with CAD axes")
    pinch_raw = candidate["finger_opposition_axis_base"]
    pinch_norm = math.sqrt(sum(float(x)**2 for x in pinch_raw))
    outward_norm = math.sqrt(sum(float(x)**2 for x in outward))
    if min(pinch_norm,outward_norm)<1e-6:
        raise ValueError("Side-grasp face axis is zero length")
    pinch_unit = [float(x)/pinch_norm for x in pinch_raw]
    outward_unit = [float(x)/outward_norm for x in outward]
    up_unit = [pinch_unit[1]*outward_unit[2]-pinch_unit[2]*outward_unit[1],
               pinch_unit[2]*outward_unit[0]-pinch_unit[0]*outward_unit[2],
               pinch_unit[0]*outward_unit[1]-pinch_unit[1]*outward_unit[0]]
    if up_unit[2]<0:
        up_unit=[-x for x in up_unit]
    face_axes = [pinch_unit,outward_unit,up_unit]
    current_dimensions = [gap_m,approach_span_m,vertical_span_m]
    offset_plan = None
    if left_flat_compare and (arm != "left" or offset_override is not None):
        raise ValueError("Flat left comparison needs the selected left arm and no manual offset")
    if offset_override is None:
        current_yaw = float(selection["box_horizontal_yaw_deg"])
        if arm == "left":
            right_trial = box_profile["right_side_trial_2026_11_30"]
            correction_record = box_profile["left_side_position_correction_2026_12_01"]
            correction = list(map(float,
                                  correction_record["correction_at_mirrored_reference_base_m"]))
            if len(correction) != 3 or not all(map(math.isfinite, correction)):
                raise ValueError("Left side position correction needs three finite XYZ values")
            reference_yaw = -float(right_trial["reference_box_horizontal_yaw_deg"])
            right_pregrasp = right_trial["pregrasp_tcp_offset_base_m"]
            right_grasp = right_trial["grasp_tcp_offset_base_m"]
            reference_pregrasp = [right_pregrasp[0] + correction[0],
                                  -right_pregrasp[1] + correction[1],
                                  right_pregrasp[2] + correction[2]]
            reference_grasp = [right_grasp[0] + correction[0],
                               -right_grasp[1] + correction[1],
                               right_grasp[2] + correction[2]]
            source = right_trial["successful_run"]
            mode = "mirror_right_trial_for_left_with_position_correction"
        else:
            calibration = profiles["boxes"][scan["box_id"]].get("right_side_trial_2026_11_30")
            if calibration is None:
                raise ValueError(f"{arm} side-grasp offset has no confirmed reference")
            reference_yaw = float(calibration["reference_box_horizontal_yaw_deg"])
            reference_pregrasp = calibration["pregrasp_tcp_offset_base_m"]
            reference_grasp = calibration["grasp_tcp_offset_base_m"]
            source = calibration.get("successful_run", calibration.get("reference_yaw_source"))
            mode = "rotate_side_trial_xy_with_box_yaw"
        rotated_pregrasp = rotate_offset(reference_pregrasp, reference_yaw, current_yaw)
        rotated_grasp = rotate_offset(reference_grasp, reference_yaw, current_yaw)
        offset, half_extents, pregrasp_tool = with_dynamic_face_half_extents(
            rotated_pregrasp, face_axes, current_dimensions, reference_dimensions)
        grasp_offset, _, grasp_tool = with_dynamic_face_half_extents(
            rotated_grasp, face_axes, current_dimensions, reference_dimensions)
        half_width = [x * approach_span_m/2 for x in outward_unit]
        offset_plan = {
            "mode": mode,
            "arm": arm,
            "reference_box_horizontal_yaw_deg": reference_yaw,
            "current_box_horizontal_yaw_deg": current_yaw,
            "yaw_delta_deg": current_yaw - reference_yaw,
            "reference_pregrasp_offset_base_m": reference_pregrasp,
            "reference_grasp_offset_base_m": reference_grasp,
            "contact_face_entry_span_m": approach_span_m,
            "reference_entry_span_m": reference_dimensions[1],
            "contact_face_dimensions_m": current_dimensions,
            "reference_face_dimensions_m": reference_dimensions,
            "contact_face_axes_base": {"pinch":pinch_unit,"entry":outward_unit,"up":up_unit},
            "contact_face_model_axis_indices": {"pinch":pinch_axis,
                                                "entry":approach_axis,"up":vertical_axis},
            "contact_face_signed_half_extents_base_m": half_extents,
            "contact_faces_half_width_base_m": half_width,
            "pregrasp_tool_offset_from_entry_edge_base_m":
                [a-b for a,b in zip(offset, half_width)],
            "grasp_tool_offset_from_entry_edge_base_m":
                [a-b for a,b in zip(grasp_offset, half_width)],
            "pregrasp_tool_remainder_from_half_extents_base_m": pregrasp_tool,
            "grasp_tool_remainder_from_half_extents_base_m": grasp_tool,
            "pregrasp_offset_base_m": offset,
            "grasp_offset_base_m": grasp_offset,
            "source": source,
        }
        if arm == "left":
            offset_plan["left_position_correction_at_reference_base_m"] = correction
            offset_plan["left_position_correction_source"] = correction_record["source"]
    else:
        offset = [float(value) for value in (offset_override if offset_override is not None
                  else robot["side_pregrasp_test"]["offset_base_m"][arm])]
    if len(offset) != 3 or not all(math.isfinite(value) and abs(value) <= 0.5 for value in offset):
        raise ValueError("Side pregrasp offset needs three finite values within 0.5 m")
    target = [value + delta for value, delta in zip(center, offset)]
    if arm == "right":
        seed = robot["side_pregrasp_test"]["right_orientation_seed"]
        roll = float(seed["tcp_local_z_roll_deg"] if right_local_roll is None
                     else right_local_roll)
        yaw = float(seed["base_z_yaw_deg"] if right_base_yaw is None
                    else right_base_yaw)
        if not math.isfinite(roll) or not math.isfinite(yaw) or abs(roll) > 180 or abs(yaw) > 90:
            raise ValueError("Right side-grasp trial angles are out of range")
        axis_quaternion = unit_quaternion(candidate["tcp_quaternion_xyzw_axis_aligned_test"])
        quaternion = unit_quaternion(multiply(z_rotation(yaw),
                                              multiply(axis_quaternion, z_rotation(roll))))
        expected_approach = rotate_vector(z_rotation(yaw), candidate["hand_approach_base"])
        offset_description = {"tcp_local_z_roll_deg": roll, "base_z_yaw_deg": yaw,
                              "source": seed["source"], "status": seed["status"]}
    else:
        if left_quaternion is None:
            raise ValueError("Left-arm side grasp needs a left-hand TCP demonstration: --left-quat x y z w")
        quaternion = unit_quaternion(left_quaternion)
        expected_approach = candidate["hand_approach_base"]
        offset_description = {"status": "explicit_left_hand_quaternion"}
    axis = rotate_vector(quaternion, [0.0, 0.0, -1.0])
    dot = max(-1.0, min(1.0, sum(a * b for a, b in zip(axis, expected_approach))))
    axis_error_deg = math.degrees(math.acos(dot))
    if axis_error_deg > (2.0 if arm == "right" else 45.0):
        raise ValueError(f"TCP -Z disagrees with the selected side approach by {axis_error_deg:.1f} degrees")
    if not 0 < speed <= 0.2 or not 0 < acceleration <= 0.2:
        raise ValueError("Trial speed and acceleration must each be in (0, 0.2]")
    pregrasp = robot["side_pregrasp_test"]
    start = pregrasp["start_tcp_pose_base"]
    targets = {
        side: {"position_m": list(start[side]["position_m"]),
               "quaternion_xyzw": list(start[side]["quaternion_xyzw"])}
        for side in ("left", "right")
    }
    targets[arm] = {"position_m": target, "quaternion_xyzw": quaternion}
    return {
        "status": "prepared_read_only", "service": SERVICE,
        "frame": "zj_humanoid/BASE", "box_id": scan["box_id"],
        "grasp_mode": "side", "face_down": orientation["face_down"],
        "contact_face": orientation["contact_face"], "arm": arm,
        "arm_type": pregrasp["arm_type"],
        "request_pose_order": ["left_target", "right_target"],
        "target_tcp_poses_base": targets,
        "recorded_start_tcp_pose_base": start,
        "max_start_position_error_m": pregrasp["max_start_position_error_m"],
        "max_start_orientation_error_deg": pregrasp["max_start_orientation_error_deg"],
        "source_visual_stamp": stamp, "tf_nearest_gap_s": tf_gap,
        "box_horizontal_yaw_deg": selection.get("box_horizontal_yaw_deg"),
        "side_offset_plan": offset_plan,
        "box_center_base_m": center, "offset_base_m": offset,
        "target_tcp_position_base_m": target,
        "target_tcp_quaternion_xyzw": quaternion,
        "tcp_minus_z_base": axis,
        "selected_box_side_outward_base": outward,
        "orientation_offset_trial": offset_description,
        "tcp_axis_alignment_error_deg": axis_error_deg,
        "v_rad_s": speed, "acc_rad_s2": acceleration,
        "is_async": False,
        "note": "Standoff observation target only; dexterous-hand contact position and palm roll are unverified.",
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--scan", required=True, help="scan.json from run_visual_grasp_once.sh")
    parser.add_argument("--config", default="/opt/box_grasp/config/boxes.yaml")
    parser.add_argument("--left-quat", nargs=4, type=float)
    parser.add_argument("--right-local-roll-deg", type=float)
    parser.add_argument("--right-base-yaw-deg", type=float)
    parser.add_argument("--offset-base", nargs=3, type=float,
                        help="Override the selected arm's XYZ offset from the box center, in metres")
    parser.add_argument("--left-flat-compare", action="store_true",
                        help="Compatibility alias: left offsets already mirror the right trial at every yaw")
    parser.add_argument("--v", type=float, default=0.05)
    parser.add_argument("--acc", type=float, default=0.05)
    parser.add_argument("--max-age-s", type=float, default=60.0)
    parser.add_argument("--execute", action="store_true", help="Operator sends one whole_body MoveJByPose request")
    parser.add_argument("--output", help="Preview or execution JSON; defaults next to scan.json")
    args = parser.parse_args()
    result = prepare(args.scan, args.config, args.left_quat,
                     args.right_local_roll_deg, args.right_base_yaw_deg,
                     args.v, args.acc, args.offset_base, args.left_flat_compare)
    result["visual_age_s_at_preparation"] = time.time() - result["source_visual_stamp"]
    output = Path(args.output) if args.output else Path(args.scan).parent / "side_pregrasp_request.json"
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(result, indent=2) + "\n")
    if args.execute:
        validate_visual_age(result["source_visual_stamp"], args.max_age_s)
        result["execution"] = execute(result)
        result["status"] = ("service_succeeded" if result["execution"]["service_success"]
                            else "service_failed")
        output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
