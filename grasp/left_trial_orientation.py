"""Mirror the successful right TCP trial and align it to a left side candidate."""

import argparse
import json
import math
from pathlib import Path


def unit(values):
    norm = math.sqrt(sum(value * value for value in values))
    if norm < 1e-9 or not math.isfinite(norm):
        raise ValueError("Cannot normalize an invalid vector")
    return [value / norm for value in values]


def multiply(a, b):
    x, y, z, w = a
    X, Y, Z, W = b
    return [w * X + x * W + y * Z - z * Y,
            w * Y - x * Z + y * W + z * X,
            w * Z + x * Y - y * X + z * W,
            w * W - x * X - y * Y - z * Z]


def rotate(q, v):
    inverse = [-q[0], -q[1], -q[2], q[3]]
    return multiply(multiply(q, [*v, 0.0]), inverse)[:3]


def cross(a, b):
    return [a[1] * b[2] - a[2] * b[1],
            a[2] * b[0] - a[0] * b[2],
            a[0] * b[1] - a[1] * b[0]]


def align(a, b):
    a, b = unit(a), unit(b)
    dot = sum(x * y for x, y in zip(a, b))
    if dot < -1 + 1e-8:
        axis = unit(cross(a, [1.0, 0.0, 0.0] if abs(a[0]) < 0.9
                          else [0.0, 1.0, 0.0]))
        return [*axis, 0.0]
    return unit([*cross(a, b), 1.0 + dot])


def prepare(orientation_path, selection_path, right_reference_path, yaw_deg=40.0):
    orientation = json.loads(Path(orientation_path).read_text())
    selection = json.loads(Path(selection_path).read_text())
    right = json.loads(Path(right_reference_path).read_text())
    if (selection.get("selected_arm") != "left" or selection.get("status") != "selected"
            or orientation.get("grasp_mode") != "side"
            or right.get("arm") != "right"
            or not right.get("execution", {}).get("service_success")):
        raise ValueError("Need a selected left side and a successful right side trial")
    candidate = orientation["candidates"][selection["selected_candidate_index"]]
    approach = unit(candidate["hand_approach_base"])
    if candidate["box_side_outward_base"][1] <= 0 or approach[1] >= 0:
        raise ValueError("Selected left side points in the wrong base Y direction")
    half = math.radians(yaw_deg) / 2.0
    yaw = [0.0, 0.0, math.sin(half), math.cos(half)]
    desired = unit(rotate(yaw, approach))
    q_right = unit(right["target_tcp_quaternion_xyzw"])
    mirrored = unit([-q_right[0], q_right[1], -q_right[2], q_right[3]])
    axis_before = unit(rotate(mirrored, [0.0, 0.0, -1.0]))
    q_left = unit(multiply(align(axis_before, desired), mirrored))
    axis_after = unit(rotate(q_left, [0.0, 0.0, -1.0]))
    dot = max(-1.0, min(1.0, sum(a * b for a, b in zip(axis_after, desired))))
    return {
        "status": "mirrored_right_trial_unverified_for_left",
        "left_tcp_quaternion_xyzw": q_left,
        "left_tcp_minus_z_base": axis_after,
        "selected_left_approach_base": approach,
        "base_z_yaw_deg": yaw_deg,
        "axis_error_deg": math.degrees(math.acos(dot)),
        "source_right_trial": str(right_reference_path),
        "visual_stamp": orientation["visual_stamp"],
        "note": "Left palm/contact are not taught; use as a pregrasp orientation trial only.",
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--orientation", required=True)
    parser.add_argument("--selection", required=True)
    parser.add_argument("--right-reference", required=True)
    parser.add_argument("--yaw-deg", type=float, default=40.0)
    parser.add_argument("--output", required=True)
    args = parser.parse_args()
    if not math.isfinite(args.yaw_deg) or abs(args.yaw_deg) > 90:
        raise ValueError("Left trial yaw must be within +/-90 degrees")
    result = prepare(args.orientation, args.selection, args.right_reference, args.yaw_deg)
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
