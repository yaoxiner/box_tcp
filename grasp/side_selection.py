"""Choose a hand for a side grasp from the box's left/right end depths."""

import argparse
import json
import math
from pathlib import Path


def select_side_arm(orientation, box_profile, tie_threshold_m=0.005, tie_arm=None):
    """Robot base +X points forward and +Y points left; smaller X is nearer."""
    if orientation.get("frame") != "zj_humanoid/BASE":
        raise ValueError("Expected orientation in zj_humanoid/BASE")
    if orientation.get("grasp_mode") != "side":
        raise ValueError("Left/right end comparison applies only to side grasps")
    if not math.isfinite(tie_threshold_m) or tie_threshold_m < 0:
        raise ValueError("tie_threshold_m must be nonnegative and finite")
    if tie_arm not in (None, "left", "right"):
        raise ValueError("tie_arm must be left, right or absent")
    if orientation.get("side_span_m") is not None:
        side_span = float(orientation["side_span_m"])
    else:
        face = box_profile["faces"][orientation["face_down"]]
        if face["grasp_mode"] != "side":
            raise ValueError("Visual grasp mode disagrees with box profile")
        sizes = list(map(float, face["down_face_size_m"]))
        gap = float(face["contact_gap_m"])
        gap_index = min(range(2), key=lambda i: abs(sizes[i] - gap))
        if abs(sizes[gap_index] - gap) > 1e-4:
            raise ValueError("Contact gap is not a dimension of the supporting face")
        side_span = sizes[1 - gap_index]
    if not math.isfinite(side_span) or side_span <= 0:
        raise ValueError("Invalid box side span")
    center = list(map(float, orientation["box_center_base_m"]))
    if len(center) != 3 or not all(map(math.isfinite, center)):
        raise ValueError("Invalid box center")
    candidates = orientation["candidates"]
    if len(candidates) != 2:
        raise ValueError("Side grasp needs two opposite approach candidates")
    directions = []
    for candidate in candidates:
        direction = list(map(float, candidate.get("box_side_outward_base") or candidate["approach_base"]))
        if len(direction) != 3 or not all(map(math.isfinite, direction)):
            raise ValueError("Invalid side approach direction")
        length = math.sqrt(sum(value * value for value in direction))
        if length < 1e-6:
            raise ValueError("Zero side approach direction")
        directions.append([value / length for value in direction])
    left_index = max(range(2), key=lambda i: directions[i][1])
    right_index = 1 - left_index
    if directions[left_index][1] <= 0 or directions[right_index][1] >= 0:
        raise ValueError("Cannot distinguish the box's left and right ends in base frame")
    # Zero means the two ends have the same base X. Positive means the right
    # end points toward the robot (base -X), irrespective of CAD axis sign.
    right_direction = directions[right_index]
    horizontal_yaw_deg = math.degrees(math.atan2(-right_direction[0],
                                                 -right_direction[1]))
    left_x = center[0] + 0.5 * side_span * directions[left_index][0]
    right_x = center[0] + 0.5 * side_span * directions[right_index][0]
    depth_difference = right_x - left_x
    selected_arm = ("left" if depth_difference > tie_threshold_m else
                    "right" if depth_difference < -tie_threshold_m else None)
    selection_reason = "nearer_end" if selected_arm else "near_tie"
    if selected_arm is None and tie_arm is not None:
        selected_arm = tie_arm
        selection_reason = "tie_preference"
    return {
        "frame": "zj_humanoid/BASE",
        "box_id": orientation.get("box_id"),
        "rule": "nearer_left_end_uses_left_arm_nearer_right_end_uses_right_arm",
        "left_candidate_index": left_index,
        "right_candidate_index": right_index,
        "left_end_x_base_m": left_x,
        "right_end_x_base_m": right_x,
        "right_minus_left_x_m": depth_difference,
        "box_horizontal_yaw_deg": horizontal_yaw_deg,
        "box_horizontal_yaw_convention": "positive=right_end_nearer; zero=left_right_ends_same_depth",
        "box_right_end_direction_base": right_direction,
        "tie_threshold_m": tie_threshold_m,
        "tie_preferred_arm": tie_arm,
        "selection_reason": selection_reason,
        "selected_arm": selected_arm,
        "selected_candidate_index": (left_index if selected_arm == "left" else
                                     right_index if selected_arm == "right" else None),
        "selected_hand_approach_base": ([-x for x in directions[left_index]] if selected_arm == "left" else
                                        [-x for x in directions[right_index]] if selected_arm == "right" else None),
        "status": "selected" if selected_arm else "near_tie",
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--orientation", required=True)
    parser.add_argument("--config", default="/opt/box_grasp/config/boxes.yaml")
    parser.add_argument("--tie-threshold-m", type=float, default=0.005)
    parser.add_argument("--tie-arm", choices=("left", "right"),
                        help="Use this arm only when left/right end depths are within the tie threshold")
    parser.add_argument("--output", required=True)
    args = parser.parse_args()
    from profile import load_profiles
    orientation = json.loads(Path(args.orientation).read_text())
    profiles = load_profiles(args.config)
    box_id = orientation["box_id"]
    result = select_side_arm(orientation, profiles["boxes"][box_id],
                             args.tie_threshold_m, args.tie_arm)
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
