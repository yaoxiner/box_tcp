#!/usr/bin/env bash
set -euo pipefail

# Provisional left-hand trial, explicitly operator-triggered.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "Usage: bash scripts/run_left_side_grasp_full_once.sh [--flat-compare] --execute" >&2
  echo "Preview first with: bash scripts/run_left_side_pregrasp_once.sh" >&2
  exit 2
fi
flat_compare_args=()
execute_requested=false
for arg in "$@"; do
  case "$arg" in
    --flat-compare) flat_compare_args=(--left-flat-compare) ;;
    --execute) execute_requested=true ;;
    *) echo "Unknown argument: $arg" >&2; exit 2 ;;
  esac
done
if [[ "$execute_requested" != true ]]; then
  echo "Complete left-side trial requires --execute" >&2
  exit 2
fi
run_name="left_full_box_060x025x140_$(date +%Y%m%d_%H%M%S)"

# Acquire one checked side pose; selected arm must be left.
SIDE_TIE_ARM=left bash scripts/run_side_pregrasp_sam2_once.sh \
  box_060x025x140 "$run_name" --left-mirror-trial "${flat_compare_args[@]}"

mapfile -t left_quat < <(python3 - "$project_dir/outputs/$run_name/left_trial_orientation.json" <<'PY'
import json
import sys
for value in json.load(open(sys.argv[1]))["left_tcp_quaternion_xyzw"]:
    print(value)
PY
)
if [[ ${#left_quat[@]} -ne 4 ]]; then
  echo "Could not load the four-component left trial orientation" >&2
  exit 1
fi

# The pregrasp entry calls initial and second-step hand services separately.
bash scripts/side_pregrasp.sh "outputs/$run_name" \
  --left-quat "${left_quat[@]}" "${flat_compare_args[@]}" --execute
python3 - "$run_name" <<'PY'
import json
import math
import sys
from pathlib import Path

motion = json.loads((Path("outputs") / sys.argv[1] / "side_pregrasp_preview.json").read_text())
after = motion.get("execution", {}).get("tcp_after", {}).get("left", {}).get("position")
if (motion.get("status") != "service_succeeded" or after is None or
        math.dist(after, motion["target_tcp_position_base_m"]) > 0.01):
    raise SystemExit("Left pregrasp did not reach its target within 10 mm")
PY

bash scripts/move_saved_side_target.sh --run-name "$run_name" --grasp --execute
python3 grasp/report_side_trial.py "outputs/$run_name"
HAND_TRIAL_RUN_NAME="$run_name" bash scripts/apply_25mm_hand.sh left contact --execute
bash scripts/move_saved_side_target.sh --run-name "$run_name" --lift --execute

echo "Provisional left side-grasp trial results: $project_dir/outputs/$run_name"
