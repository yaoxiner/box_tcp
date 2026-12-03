"""Record a side-grasp trial's box angle and commanded/observed TCP offsets."""

import argparse
import json
import math
from pathlib import Path


def vector_difference(a, b):
    return [float(x) - float(y) for x, y in zip(a, b)]


def report(directory):
    directory = Path(directory)
    scan = json.loads((directory / "scan.json").read_text())
    selection = json.loads((directory / "side_selection.json").read_text())
    pregrasp = json.loads((directory / "side_pregrasp_preview.json").read_text())
    grasp = json.loads((directory / "saved_side_grasp_motion.json").read_text())
    center = list(map(float, scan["box_center_base_m"]))
    arm = scan["selected_arm"]
    if (arm not in ("left", "right") or arm != pregrasp["arm"] or arm != grasp["arm"] or
            any(math.dist(center, item["box_center_base_m"]) > 1e-5
                for item in (pregrasp, grasp))):
        raise ValueError("Scan, pregrasp and grasp do not describe the same box and arm")
    yaw = float(selection["box_horizontal_yaw_deg"])
    if not math.isclose(yaw, float(scan["box_horizontal_yaw_deg"]), abs_tol=1e-6):
        raise ValueError("Scan and selection box angles disagree")

    target = list(map(float, grasp["target_tcp_position_base_m"]))
    target_offset = vector_difference(target, center)
    right = selection["box_right_end_direction_base"][:2]
    planar_length = math.hypot(*right)
    right = [float(value) / planar_length for value in right]
    forward = [-right[1], right[0]]
    result = {
        "run_name": directory.name,
        "box_id": scan["box_id"],
        "frame": "zj_humanoid/BASE",
        "arm": arm,
        "visual_stamp": scan["visual_stamp"],
        "box_horizontal_yaw_deg": yaw,
        "box_horizontal_yaw_convention": selection["box_horizontal_yaw_convention"],
        "box_center_base_m": center,
        "pregrasp_target_offset_base_m": vector_difference(
            pregrasp["target_tcp_position_base_m"], center),
        "grasp_target_position_base_m": target,
        "grasp_target_offset_base_m": target_offset,
        "grasp_target_offset_box_horizontal_m": {
            "forward": sum(a * b for a, b in zip(target_offset[:2], forward)),
            "right": sum(a * b for a, b in zip(target_offset[:2], right)),
            "up": target_offset[2],
        },
        "side_offset_plan": pregrasp.get("side_offset_plan"),
        "grasp_motion_status": grasp["status"],
    }
    reached = grasp.get(f"{arm}_tcp_after", {}).get("position")
    if reached is not None:
        result["grasp_reached_tcp_base_m"] = reached
        result["grasp_reached_offset_base_m"] = vector_difference(reached, center)
        result["grasp_reached_minus_target_base_m"] = vector_difference(reached, target)
        result["grasp_arrival_error_m"] = math.dist(reached, target)
    output = directory / "trial_geometry.json"
    output.write_text(json.dumps(result, indent=2) + "\n")
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("run_dir")
    args = parser.parse_args()
    print(json.dumps(report(args.run_dir), indent=2))


if __name__ == "__main__":
    main()
