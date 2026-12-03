"""Prepare a box-relative observation pose; never sends robot commands."""

import argparse
import json
import math
from pathlib import Path

from profile import load_profiles


def multiply(a, b):
    x, y, z, w = a
    X, Y, Z, W = b
    return [w * X + x * W + y * Z - z * Y,
            w * Y - x * Z + y * W + z * X,
            w * Z + x * Y - y * X + z * W,
            w * W - x * X - y * Y - z * Z]


def z_rotation(degrees):
    angle = math.radians(degrees) / 2
    return [0.0, 0.0, math.sin(angle), math.cos(angle)]


def rotate_vector(q, vector):
    conjugate = [-q[0], -q[1], -q[2], q[3]]
    return multiply(multiply(q, [*vector, 0.0]), conjugate)[:3]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--orientation", required=True)
    parser.add_argument("--selection", required=True)
    parser.add_argument("--config", default="/opt/box_grasp/config/boxes.yaml")
    parser.add_argument("--offset", nargs=3, type=float,
                        help="Observation offset in base XYZ, overriding the profile")
    parser.add_argument("--target-position", nargs=3, type=float,
                        help="Use a reviewed base-frame XYZ instead of a fixed offset")
    parser.add_argument("--output", required=True)
    args = parser.parse_args()
    orientation = json.loads(Path(args.orientation).read_text())
    selection = json.loads(Path(args.selection).read_text())
    if orientation.get("grasp_mode") != "side":
        raise ValueError("This trial preparation uses the calibrated side-grasp offset only")
    if selection["status"] != "selected":
        raise ValueError("Arm selection is uncertain")
    arm = selection["selected_arm"]
    face_down = orientation["face_down"]
    profile = load_profiles(args.config)["boxes"][orientation["box_id"]]
    face = profile["faces"][face_down]
    if face["grasp_mode"] != "side":
        raise ValueError("Current box profile does not allow side grasp for this face")
    trial = face[arm].get("orientation_offset_trial")
    if not trial:
        raise ValueError("No demonstrated orientation offset for selected arm and face")
    candidate = orientation["candidates"][selection["selected_candidate_index"]]
    axis_quaternion = candidate["tcp_quaternion_xyzw_axis_aligned_test"]
    quaternion = multiply(z_rotation(trial["base_z_yaw_deg"]),
                          multiply(axis_quaternion, z_rotation(trial["tcp_local_z_roll_deg"])))
    norm = math.sqrt(sum(x * x for x in quaternion))
    quaternion = [x / norm for x in quaternion]
    center = orientation["box_center_base_m"]
    offset = args.offset if args.offset is not None else profile["observation"]["offset_base_m"]
    position = args.target_position if args.target_position is not None else [
        x + y for x, y in zip(center, offset)]
    offset = [x - y for x, y in zip(position, center)]
    axis = rotate_vector(quaternion, [0, 0, -1])
    result = {
        "status": "prepared_read_only", "frame": "zj_humanoid/BASE",
        "source_visual_stamp": orientation["visual_stamp"],
        "box_id": orientation["box_id"], "face_down": face_down,
        "grasp_mode": orientation["grasp_mode"], "contact_face": orientation["contact_face"],
        "arm": arm, "arm_type": 1 if arm == "left" else 2,
        "box_center_base_m": center,
        "selected_candidate_index": selection["selected_candidate_index"],
        "box_side_outward_base": candidate["box_side_outward_base"],
        "hand_approach_base_before_yaw": candidate["hand_approach_base"],
        "orientation_offset": trial,
        "target_tcp_position_base_m": position,
        "target_tcp_quaternion_xyzw": quaternion,
        "tcp_minus_z_base": axis,
        "offset_base_m": offset,
        "warning": "Observation pose only. TCP-to-box contact offset and hand joints are uncalibrated; not a grasp target.",
    }
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
