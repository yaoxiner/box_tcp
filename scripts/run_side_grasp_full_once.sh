#!/usr/bin/env bash
set -euo pipefail

# One operator-triggered run: camera -> initial and second-step hand -> pregrasp -> grasp -> contact.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
box_id="${1:-box_060x025x140}"
if [[ "$box_id" != box_060x025x140 ]]; then
  echo "This trial is calibrated only for box_060x025x140" >&2
  exit 2
fi
if [[ $# -gt 1 ]]; then
  echo "Usage: bash scripts/run_side_grasp_full_once.sh [box_060x025x140]" >&2
  exit 2
fi
run_name="side_full_${box_id}_$(date +%Y%m%d_%H%M%S)"

# Capture and validate one pose first. This invocation only prepares the arm target.
SIDE_TIE_ARM=right bash scripts/run_side_pregrasp_sam2_once.sh \
  "$box_id" "$run_name"

# Move to the prepared pregrasp using the same checked camera pose.
# The pregrasp entry calls the initial and second-step hand services separately.
bash scripts/side_pregrasp.sh "outputs/$run_name" \
  --execute
python3 - "$run_name" <<'PY'
import json
import sys
from pathlib import Path

path = Path("outputs") / sys.argv[1] / "side_pregrasp_preview.json"
motion = json.loads(path.read_text())
if motion.get("status") != "service_succeeded":
    raise SystemExit("Right pregrasp service did not succeed; stopping the full run")
PY

# Reuse the same captured box/base pose. No second camera capture or TF lookup.
bash scripts/move_saved_side_target.sh --run-name "$run_name" --grasp --execute
python3 grasp/report_side_trial.py "outputs/$run_name"

HAND_TRIAL_RUN_NAME="$run_name" bash scripts/apply_25mm_right_hand.sh contact --execute

# Lift in base +Z after the contact service succeeds; X/Y and TCP orientation stay fixed.
bash scripts/move_saved_side_target.sh --run-name "$run_name" --lift --execute

echo "Full side-grasp trial results: $project_dir/outputs/$run_name"
