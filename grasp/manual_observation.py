"""Call one arm observation service at an explicitly reviewed base-frame pose."""

import argparse
import json
from pathlib import Path

from observe_pose import (SERVICES, execute, tcp_axis_to_side_approach_angle_deg,
                          tcp_to_box_angle_deg, unit_quaternion)
from profile import finite_vector, load_profiles


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--config", default="/opt/box_grasp/config/boxes.yaml")
    parser.add_argument("--box-id", required=True)
    parser.add_argument("--face", choices=("small", "medium", "large"), required=True)
    parser.add_argument("--grasp-mode", choices=("side", "top"),
                        help="Required when a support face uses the shared height rule")
    parser.add_argument("--arm", choices=("left", "right"), required=True)
    parser.add_argument("--xyz", nargs=3, type=float, required=True)
    parser.add_argument("--quat", nargs=4, type=float, required=True)
    parser.add_argument("--box-center", nargs=3, type=float, required=True)
    parser.add_argument("--side-outward", nargs=3, type=float,
                        help="Selected box-side outward normal in base frame; required for side-grasp motion")
    parser.add_argument("--base-z-yaw-deg", type=float, default=0.0,
                        help="Intentional signed yaw of the hand approach about base +Z; -40 turns base +Y toward +X")
    parser.add_argument("--output", required=True)
    parser.add_argument("--execute", action="store_true")
    args = parser.parse_args()
    profiles = load_profiles(args.config)
    box = profiles["boxes"][args.box_id]
    face = box["faces"][args.face]
    mode = args.grasp_mode or face["grasp_mode"]
    if mode != face["grasp_mode"]:
        raise ValueError("Requested grasp mode disagrees with the box profile")
    target = finite_vector(args.xyz, 3, "observation target")
    center = finite_vector(args.box_center, 3, "box center")
    quaternion = unit_quaternion(args.quat)
    if target[2] - center[2] < 0.18 or center[0] - target[0] < 0.09:
        raise ValueError("Observation target must be at least 0.18 m above and 0.09 m behind the box center")
    motion = box["observation"]
    prepared = {
        "frame": "zj_humanoid/BASE",
        "arm": args.arm,
        "service": SERVICES[args.arm],
        "box_id": args.box_id,
        "face_down": args.face,
        "grasp_mode": mode,
        "box_center_base_m": center,
        "target_tcp_position_base_m": target,
        "target_tcp_quaternion_xyzw": quaternion,
        "offset_base_m": [x - y for x, y in zip(target, center)],
        "v_rad_s": float(motion["v_rad_s"]),
        "acc_rad_s2": float(motion["acc_rad_s2"]),
        "is_async": False,
        "arm_type": 1 if args.arm == "left" else 2,
        "orientation_status": "left_hand_template_unvalidated" if args.arm == "left" else "right_hand_template_unvalidated",
        "base_z_yaw_deg": args.base_z_yaw_deg,
        "status": "prepared",
    }
    if mode == "side":
        prepared["tcp_to_box_angle_deg"] = tcp_to_box_angle_deg(prepared)
        if args.side_outward is not None:
            outward = finite_vector(args.side_outward, 3, "box-side outward normal")
            if (args.arm == "right") != (outward[1] < 0):
                raise ValueError("Selected side normal does not match the arm")
            prepared["box_side_outward_base"] = outward
            prepared["hand_approach_base"] = [-x for x in outward]
            prepared["tcp_axis_to_side_approach_angle_deg"] = tcp_axis_to_side_approach_angle_deg(prepared)
    if args.execute:
        prepared["execution"] = execute(prepared)
        prepared["status"] = "service_called" if prepared["execution"]["service_called"] else "ik_rejected"
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(prepared, indent=2) + "\n")
    print(json.dumps(prepared, indent=2))


if __name__ == "__main__":
    main()
