#!/usr/bin/env bash
set -euo pipefail

# One operator-triggered capture -> arm selection -> hand/pregrasp/grasp/lift run.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
if [[ $# -ne 1 || "$1" != --execute ]]; then
  echo "Usage: bash scripts/run_side_grasp_auto_once.sh --execute" >&2
  exit 2
fi
box_id=box_060x025x140
run_name="side_auto_${box_id}_$(date +%Y%m%d_%H%M%S_%N)"
run_dir="$project_dir/outputs/$run_name"

# The right arm wins only a near-tie; a clearly nearer left end still selects left.
SIDE_TIE_ARM="${SIDE_TIE_ARM:-right}" bash scripts/run_side_pregrasp_sam2_once.sh \
  "$box_id" "$run_name" --angle-only

arm="$(python3 - "$run_dir" "$box_id" <<'PY'
import json
import sys
from pathlib import Path

directory = Path(sys.argv[1])
scan = json.loads((directory / "scan.json").read_text())
selection = json.loads((directory / "side_selection.json").read_text())
if (scan.get("box_id") != sys.argv[2] or scan.get("grasp_mode") != "side" or
        scan.get("selected_arm") != selection.get("selected_arm") or
        scan.get("selected_arm") not in ("left", "right")):
    raise SystemExit("No valid selected arm for this side-grasp run")
print(scan["selected_arm"])
PY
)"
echo "Selected $arm arm; checked visual run: $run_dir"

pregrasp_args=()
if [[ "$arm" == left ]]; then
  python3 grasp/left_trial_orientation.py \
    --orientation "$run_dir/orientation.json" \
    --selection "$run_dir/side_selection.json" \
    --right-reference "outputs/side_full_box_060x025x140_20261130_161858/side_pregrasp_preview.json" \
    --yaw-deg 40 \
    --output "$run_dir/left_trial_orientation.json" \
    > "$run_dir/left_trial_orientation.log"
  mapfile -t left_quat < <(python3 - "$run_dir/left_trial_orientation.json" <<'PY'
import json
import sys
for value in json.load(open(sys.argv[1]))["left_tcp_quaternion_xyzw"]:
    print(value)
PY
)
  if [[ ${#left_quat[@]} -ne 4 ]]; then
    echo "Could not calculate the left-hand quaternion" >&2
    exit 1
  fi
  pregrasp_args=(--left-quat "${left_quat[@]}")
fi

# Check the chosen hand and both arm targets before any hand or arm movement.
bash scripts/side_pregrasp.sh "outputs/$run_name" "${pregrasp_args[@]}" \
  > "$run_dir/pregrasp_run.log" 2>&1 || {
    cat "$run_dir/pregrasp_run.log" >&2
    exit 1
  }
python3 - "$run_dir" "$arm" <<'PY'
import json
import sys
from pathlib import Path

directory = Path(sys.argv[1])
arm = sys.argv[2]
preview = json.loads((directory / "side_pregrasp_preview.json").read_text())
if preview.get("status") != "prepared_read_only" or preview.get("arm") != arm:
    raise SystemExit("Pregrasp preview disagrees with the selected arm")
print(json.dumps({
    "selected_arm": arm,
    "box_horizontal_yaw_deg": preview["box_horizontal_yaw_deg"],
    "box_center_base_m": preview["box_center_base_m"],
    "pregrasp_offset_base_m": preview["offset_base_m"],
    "grasp_offset_base_m": preview["side_offset_plan"]["grasp_offset_base_m"],
    "pregrasp_target_tcp_base_m": preview["target_tcp_position_base_m"],
    "preview": str(directory / "side_pregrasp_preview.json"),
}, indent=2))
PY

bash scripts/side_pregrasp.sh "outputs/$run_name" "${pregrasp_args[@]}" --execute
python3 - "$run_dir" "$arm" <<'PY'
import json
import math
import sys
from pathlib import Path

directory = Path(sys.argv[1])
arm = sys.argv[2]
motion = json.loads((directory / "side_pregrasp_preview.json").read_text())
after = motion.get("execution", {}).get("tcp_after", {}).get(arm, {}).get("position")
if (motion.get("status") != "service_succeeded" or after is None or
        math.dist(after, motion["target_tcp_position_base_m"]) > 0.01):
    raise SystemExit("Selected arm did not reach the pregrasp target within 10 mm")
PY

bash scripts/move_saved_side_target.sh --run-name "$run_name" --grasp --execute
python3 grasp/report_side_trial.py "$run_dir"

HAND_TRIAL_RUN_NAME="$run_name" bash scripts/apply_25mm_hand.sh "$arm" contact --execute
bash scripts/move_saved_side_target.sh --run-name "$run_name" --lift --execute

echo "Automatic side-grasp run complete: $run_dir"
