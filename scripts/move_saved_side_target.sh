#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
saved_run="side_sam2_box_060x025x140_20261130_140533"
stage=grasp
execute_args=()
execute_requested=false
while [[ $# -gt 0 ]]; do
  case "$1" in
    --run-name)
      if [[ $# -lt 2 || ! "$2" =~ ^[A-Za-z0-9_-]+$ ]]; then
        echo "--run-name requires a run directory name" >&2
        exit 2
      fi
      saved_run="$2"
      shift
      ;;
    --pregrasp) stage=pregrasp ;;
    --grasp) stage=grasp ;;
    --lift) stage=lift ;;
    --execute) execute_args=(--execute); execute_requested=true ;;
    *) echo "Usage: bash scripts/move_saved_side_target.sh [--run-name NAME] [--pregrasp|--grasp|--lift] [--execute]" >&2; exit 2 ;;
  esac
  shift
done
source_file="$project_dir/outputs/$saved_run/side_pregrasp_preview.json"
if [[ ! -f "$source_file" ]]; then
  echo "Saved pregrasp is missing: $source_file" >&2
  exit 1
fi
arm="$(python3 - "$source_file" <<'PY'
import json
import sys
print(json.load(open(sys.argv[1]))["arm"])
PY
)"
if [[ "$arm" != left && "$arm" != right ]]; then
  echo "Saved side pregrasp has an invalid arm: $arm" >&2
  exit 1
fi
offset_text="$(python3 - "$source_file" "$stage" <<'PY'
import json
import math
import sys

saved = json.load(open(sys.argv[1]))
stage = sys.argv[2]
arm = saved["arm"]
plan = saved.get("side_offset_plan")
if plan is not None:
    if plan.get("mode") not in ("rotate_side_trial_xy_with_box_yaw",
                                "rotate_right_trial_xy_with_box_yaw",
                                "mirror_right_trial_for_left",
                                "mirror_right_trial_for_left_with_position_correction",
                                "mirror_right_trial_for_left_flat_compare") or plan.get("arm", arm) != arm:
        raise SystemExit("Unknown or mismatched saved side-grasp offset plan")
    if any(abs(float(a) - float(b)) > 1e-6 for a, b in
           zip(saved["offset_base_m"], plan["pregrasp_offset_base_m"])):
        raise SystemExit("Saved pregrasp offset does not match the rotated plan")
    grasp_offset = list(map(float, plan["grasp_offset_base_m"]))
else:
    pregrasp_offset = list(map(float, saved["offset_base_m"]))
    grasp_offset = [pregrasp_offset[0], pregrasp_offset[1], 0.000603184]
if stage == "pregrasp":
    offset = saved["offset_base_m"]
elif stage == "grasp":
    offset = grasp_offset
else:
    offset = [grasp_offset[0], grasp_offset[1], grasp_offset[2] + 0.2]
if len(offset) != 3 or not all(math.isfinite(float(value)) for value in offset):
    raise SystemExit("Saved side-grasp offset is invalid")
print(*offset)
PY
)"
read -r -a offset <<< "$offset_text"
if [[ "$stage" == lift ]]; then
  python3 - "$project_dir/outputs/$saved_run" <<'PY'
import json
import sys
from pathlib import Path

directory = Path(sys.argv[1])
grasp = json.loads((directory / "saved_side_grasp_motion.json").read_text())
arm = json.loads((directory / "side_pregrasp_preview.json").read_text())["arm"]
hand = json.loads((directory / f"{arm}_hand_contact.json").read_text())
if (grasp.get("status") != "service_succeeded" or
        grasp.get("arm", arm) != arm or hand.get("status") != "service_succeeded"):
    raise SystemExit("Lift requires successful grasp-position and final hand service calls")
PY
fi
prior_args=()
if [[ "$stage" == lift ]]; then
  prior_args=(--prior-motion "/work/outputs/$saved_run/saved_side_grasp_motion.json" --lift-current-z 0.2)
fi
if [[ "$stage" == pregrasp && "$execute_requested" == true ]]; then
  bash scripts/set_25mm_pregrasp_hand.sh "$arm" "$saved_run"
fi
docker run --rm --pull never --network host \
  --user "$(id -u):$(id -g)" \
  -e "ROS_MASTER_URI=${ROS_MASTER_URI:-http://192.168.217.1:11311}" \
  -v "$project_dir/outputs:/work/outputs" \
  -v "$project_dir/grasp/move_saved_side_target.py:/opt/box_grasp/move_saved_side_target.py:ro" \
  "${BOX_GRASP_IMAGE:-box-grasp:amd64}" bash -lc \
  '. /opt/ros/noetic/setup.bash && . /opt/mpc_ws/setup.bash && exec python3 /opt/box_grasp/move_saved_side_target.py "$@"' \
  saved-side --request "/work/outputs/$saved_run/side_pregrasp_preview.json" \
  --offset-base "${offset[@]}" \
  "${prior_args[@]}" \
  --output "/work/outputs/$saved_run/saved_side_${stage}_motion.json" \
  "${execute_args[@]}"
