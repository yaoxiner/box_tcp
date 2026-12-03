"""Load and validate per-box grasp records before they are used by the controller."""

import math
from pathlib import Path

import yaml


ARM_FIELDS = ("arm8_observation_q_rad", "arm8_grasp_q_rad")
HAND_FIELDS = ("hand6_open_q_rad", "hand6_pregrasp_q_rad", "hand6_contact_q_rad")


def finite_vector(values, length, label):
    if not isinstance(values, list) or len(values) != length:
        raise ValueError(f"{label} must contain {length} values")
    if not all(isinstance(x, (int, float)) and not isinstance(x, bool) and math.isfinite(x)
               for x in values):
        raise ValueError(f"{label} must contain finite numbers")
    return [float(x) for x in values]


def check_joint_values(values, limits, label):
    if values is None:
        return
    values = finite_vector(values, len(limits), label)
    for index, (value, pair) in enumerate(zip(values, limits)):
        low, high = pair
        if not low <= value <= high:
            raise ValueError(f"{label}[{index}]={value} outside [{low}, {high}]")


def load_profiles(path):
    data = yaml.safe_load(Path(path).read_text())
    if not isinstance(data, dict) or data.get("schema_version") != 1:
        raise ValueError("Unsupported grasp profile schema")
    if data.get("dimensions_order") != ["length", "width", "height"] or data.get("model_axes") != {
            "x": "length", "y": "width", "z": "height"}:
        raise ValueError("Box dimensions must be length, width, height on model X, Y, Z")
    geometry = data.get("grasp_geometry", {})
    if set(geometry) != {"small", "medium", "large", "top_min_model_height_m"}:
        raise ValueError("Global grasp geometry must cover all three support faces")
    if (not isinstance(geometry["top_min_model_height_m"], (int, float)) or
            isinstance(geometry["top_min_model_height_m"], bool) or
            not math.isfinite(geometry["top_min_model_height_m"]) or
            geometry["top_min_model_height_m"] != 0.040):
        raise ValueError("Top-grasp minimum CAD pose height must be 40 mm")
    small = geometry["small"]
    if (small.get("mode") != "model_height_threshold" or small.get("contact_face") != "large"
            or small.get("short_mode") != "top" or small.get("tall_mode") != "side"):
        raise ValueError("Invalid small-face grasp rule")
    if "min_depth_height_m" in small:
        raise ValueError("Measured depth height must not control the small-face grasp rule")
    for key in ("min_model_height_m",):
        value = small.get(key)
        if not isinstance(value, (int, float)) or isinstance(value, bool) or not math.isfinite(value) or value <= 0:
            raise ValueError(f"Invalid small-face {key}")
    for face_name, contact in (("medium", "large"), ("large", "medium")):
        rule = geometry[face_name]
        if (set(rule) != {"contact_face", "mode"} or
                rule["contact_face"] != contact or rule["mode"] != "top"):
            raise ValueError(f"Invalid {face_name}-face top-grasp rule")
    robot = data["robot"]
    if robot["base_frame"] != "zj_humanoid/BASE":
        raise ValueError("Unexpected base frame")
    if robot.get("whole_body_arm_type") != {"right": 10, "left": 9, "dual": 11}:
        raise ValueError("Expected whole_body arm_type: right=10, left=9, dual=11")
    pregrasp = robot.get("side_pregrasp_test", {})
    if pregrasp.get("arm_type") != robot["whole_body_arm_type"]["dual"]:
        raise ValueError("Side pregrasp requires dual-arm arm_type=11")
    starts = pregrasp.get("start_tcp_pose_base", {})
    for arm in ("left", "right"):
        start = starts.get(arm, {})
        finite_vector(start.get("position_m"), 3, f"{arm} start TCP position")
        quat = finite_vector(start.get("quaternion_xyzw"), 4, f"{arm} start TCP quaternion")
        if abs(sum(value * value for value in quat) - 1.0) > 0.02:
            raise ValueError(f"{arm} start TCP quaternion must be normalized")
        stamp = start.get("topic_stamp")
        if not isinstance(stamp, (int, float)) or not math.isfinite(stamp) or stamp <= 0:
            raise ValueError(f"{arm} start TCP timestamp is invalid")
        if start.get("source_topic") != f"/zj_humanoid/upperlimb/tcp_pose/{arm}_arm":
            raise ValueError(f"{arm} start TCP topic is invalid")
    for key in ("max_start_position_error_m", "max_start_orientation_error_deg"):
        value = pregrasp.get(key)
        if not isinstance(value, (int, float)) or isinstance(value, bool) or not math.isfinite(value) or value <= 0:
            raise ValueError(f"Invalid {key}")
    offsets = pregrasp.get("offset_base_m", {})
    for arm in ("left", "right"):
        finite_vector(offsets.get(arm), 3, f"{arm} side pregrasp offset")
    seed = pregrasp.get("right_orientation_seed", {})
    for key in ("tcp_local_z_roll_deg", "base_z_yaw_deg"):
        value = seed.get(key)
        if (not isinstance(value, (int, float)) or isinstance(value, bool)
                or not math.isfinite(value) or abs(value) > 180):
            raise ValueError(f"Invalid right side pregrasp {key}")
    top_template = robot.get("top_face_frame_template", {})
    for key in ("reference_top_face_outward_base", "reference_pinch_axis_base"):
        values = finite_vector(top_template.get(key), 3, f"top face frame {key}")
        if abs(sum(value*value for value in values) - 1) > 0.02:
            raise ValueError(f"Top face frame {key} is not normalized")
    for key in ("observation_offset_face_m", "pregrasp_offset_face_m",
                "grasp_offset_face_m"):
        values = finite_vector(top_template.get(key), 3, f"top face frame {key}")
        if max(abs(value) for value in values) > 0.5:
            raise ValueError(f"Top face frame {key} is outside 0.5 m")
    reference_dims = finite_vector(top_template.get("reference_dimensions_face_m"), 3,
                                   "top face frame reference dimensions")
    if any(not 0 < value <= 1 for value in reference_dims):
        raise ValueError("Top face frame reference dimensions are invalid")
    lateral_tie = top_template.get("arm_selection_min_far_near_y_ratio")
    if (not isinstance(lateral_tie, (float, int)) or isinstance(lateral_tie, bool)
            or not math.isfinite(lateral_tie) or not 0 <= lateral_tie < 1):
        raise ValueError("Top arm-selection lateral tie ratio is invalid")
    left_correction = finite_vector(top_template.get("left_tcp_correction_at_reference_base_m"), 3,
                                    "left top TCP correction")
    if any(abs(value) > 0.1 for value in left_correction):
        raise ValueError("Left top TCP correction exceeds 0.1 m")
    if not isinstance(top_template.get("left_tcp_correction_source"), str):
        raise ValueError("Left top TCP correction source is missing")
    if top_template.get("half_extent_sign_face") != [-1, 1, 1]:
        raise ValueError("Top face frame half-extent signs need calibrated pinch/tangent/up order")
    for arm in ("left", "right"):
        q = finite_vector(top_template.get(f"{arm}_tcp_quaternion_xyzw"), 4,
                          f"{arm} top face frame TCP quaternion")
        if abs(sum(value*value for value in q) - 1) > 0.02:
            raise ValueError(f"{arm} top face frame TCP quaternion is not normalized")
    for key in ("reference_pregrasp_clearance_above_top_m", "reference_away_tilt_deg"):
        value = top_template.get(key)
        if not isinstance(value, (float, int)) or not math.isfinite(value):
            raise ValueError(f"Top face frame {key} is invalid")
    for arm in ("left", "right"):
        if len(robot["arm_joint_order"][arm]) != 8 or len(robot["arm_joint_limits_rad"][arm]) != 8:
            raise ValueError(f"{arm} arm must have 8 ordered joints and limits")
        for index, pair in enumerate(robot["arm_joint_limits_rad"][arm]):
            low, high = finite_vector(pair, 2, f"{arm} arm limit {index}")
            if low >= high:
                raise ValueError(f"Invalid {arm} arm limit {index}")
    if len(robot["hand_joint_order"]) != 6 or len(robot["hand_joint_limits_rad"]) != 6:
        raise ValueError("Each hand must have 6 ordered joints and limits")
    for arm in ("left", "right"):
        if len(robot["hand_joint_state_names"][arm]) != 6:
            raise ValueError(f"{arm} hand must have 6 state names")
    for index, pair in enumerate(robot["hand_joint_limits_rad"]):
        low, high = finite_vector(pair, 2, f"hand limit {index}")
        if low >= high:
            raise ValueError(f"Invalid hand limit {index}")
    if not data.get("boxes"):
        raise ValueError("At least one box profile is required")
    for box_id, box in data["boxes"].items():
        dimensions = finite_vector(box["dimensions_m"], 3, f"{box_id} dimensions")
        if min(dimensions) <= 0:
            raise ValueError(f"{box_id} dimensions must be positive")
        if box.get("hand_calibration_status") == "pending":
            if "faces" in box or "observation" in box:
                raise ValueError(f"{box_id} pending hand calibration must not contain grasp records")
            continue
        observation = box["observation"]
        finite_vector(observation["offset_base_m"], 3, f"{box_id} observation offset")
        if observation["v_rad_s"] <= 0 or observation["acc_rad_s2"] <= 0:
            raise ValueError(f"{box_id} motion speed and acceleration must be positive")
        if set(box["faces"]) != {"small", "medium", "large"}:
            raise ValueError(f"{box_id} needs small, medium and large support faces")
        for face_name, face in box["faces"].items():
            size = finite_vector(face["down_face_size_m"], 2, f"{box_id}/{face_name} face size")
            if face["box_height_m"] <= 0 or face["contact_gap_m"] <= 0:
                raise ValueError(f"{box_id}/{face_name} height and contact gap must be positive")
            if sorted(size + [float(face["box_height_m"])]) != sorted(dimensions):
                raise ValueError(f"{box_id}/{face_name} face geometry disagrees with dimensions")
            if face["grasp_mode"] not in ("top", "side"):
                raise ValueError(f"{box_id}/{face_name} grasp mode is invalid")
            expected_mode = ("side" if face_name == "small" and
                             float(face["box_height_m"]) >= small["min_model_height_m"]
                             else "top")
            if face["grasp_mode"] != expected_mode:
                raise ValueError(f"{box_id}/{face_name} grasp mode disagrees with CAD height rule")
            for arm in ("left", "right"):
                record = face[arm]
                for field in ARM_FIELDS:
                    check_joint_values(record[field], robot["arm_joint_limits_rad"][arm],
                                       f"{box_id}/{face_name}/{arm}/{field}")
                for field in HAND_FIELDS:
                    check_joint_values(record[field], robot["hand_joint_limits_rad"],
                                       f"{box_id}/{face_name}/{arm}/{field}")
                if record["tcp_to_box_center_m"] is not None:
                    finite_vector(record["tcp_to_box_center_m"], 3,
                                  f"{box_id}/{face_name}/{arm}/tcp_to_box_center_m")
                if record["tcp_orientation_offset_rpy_rad"] is not None:
                    finite_vector(record["tcp_orientation_offset_rpy_rad"], 3,
                                  f"{box_id}/{face_name}/{arm}/tcp_orientation_offset_rpy_rad")
                trial = record.get("orientation_offset_trial")
                if trial is not None:
                    if not isinstance(trial, dict):
                        raise ValueError(f"{box_id}/{face_name}/{arm} has invalid side orientation trial")
                    if (face["grasp_mode"] == "top" and
                            (trial.get("status") != "archived_side_trial" or
                             record["verified_grasp"])):
                        raise ValueError(f"{box_id}/{face_name}/{arm} top grasp has active side trial")
                    for field in ("tcp_local_z_roll_deg", "base_z_yaw_deg"):
                        value = trial[field]
                        if (not isinstance(value, (int, float)) or isinstance(value, bool)
                                or not math.isfinite(value) or abs(value) > 180):
                            raise ValueError(f"{box_id}/{face_name}/{arm}/{field} is invalid")
                    if trial["feedback"] != "approximately_correct":
                        raise ValueError(f"{box_id}/{face_name}/{arm} has unknown trial feedback")
                if record["verified_grasp"] and (record["tcp_template"] is None or
                                                  "unvalidated" in record["tcp_template"] or
                                                  record["tcp_orientation_offset_rpy_rad"] is None or
                                                  record["tcp_to_box_center_m"] is None or
                                                  record["arm8_grasp_q_rad"] is None or
                                                  any(record[field] is None for field in HAND_FIELDS)):
                    raise ValueError(f"{box_id}/{face_name}/{arm} marked verified without calibration")
    return data
