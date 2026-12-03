"""Run one checked top-grasp stage through WA2 MPC only."""

import argparse
import json
import time
from pathlib import Path

from mpc_side_motion import STAGE_TARGET, run as run_mpc_stage


def validate_plan(plan, max_visual_age_s):
    if plan.get("status") != "planned_read_only" or plan.get("grasp_mode") != "top":
        raise ValueError("A checked read-only MPC top-grasp plan is required")
    if plan.get("mpc_frame") != "base" or plan.get("sdk_to_mpc_translation_m") != [0, 0, 0.35]:
        raise ValueError("Unexpected WA2 MPC frame conversion")
    if float(plan["box_height_m"]) < 0.040:
        raise ValueError("CAD height below 40 mm: MPC top-grasp motion is forbidden")
    if (plan.get("box_id") != "box_060x025x140" or plan.get("face_down") != "medium" or
            abs(float(plan.get("hand_thickness_mm", 0)) - 25) > 1e-6 or
            not plan.get("hand_sample_available")):
        raise ValueError("This MPC top motion trial supports only 60x25x140 mm, medium face down, 25 mm grip")
    age = time.time() - float(plan["source_visual_stamp"])
    if not -2 <= age <= max_visual_age_s:
        raise ValueError(f"Visual result is stale ({age:.1f} s); capture again")


def run(plan_path, stage, duration, max_visual_age_s):
    plan = json.loads(Path(plan_path).read_text())
    validate_plan(plan, max_visual_age_s)
    return run_mpc_stage(plan_path, stage, duration, max_visual_age_s,
                         node_name="box_mpc_top_grasp")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--plan", required=True)
    parser.add_argument("--stage", choices=tuple(STAGE_TARGET), required=True)
    parser.add_argument("--duration", type=float, default=6.0)
    parser.add_argument("--max-visual-age", type=float, default=120.0)
    parser.add_argument("--output", required=True)
    parser.add_argument("--execute", action="store_true", required=True)
    args = parser.parse_args()
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    try:
        result = run(args.plan, args.stage, args.duration, args.max_visual_age)
    except Exception as exc:
        output.write_text(json.dumps({"status": "failed", "stage": args.stage,
                                      "error": str(exc)}, indent=2) + "\n")
        raise
    output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
