#!/usr/bin/env bash
set -euo pipefail

# Read-only camera/TF -> top pose -> MPC plan -> labeled TCP-axis image.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
box_id="${1:-box_060x025x140}"
if [[ ! "$box_id" =~ ^box_[0-9p]+x[0-9p]+x[0-9p]+$ ]]; then
  echo 'Usage: bash scripts/inspect_top_orientation_once.sh [BOX_ID] [--from-run outputs/RUN_DIR]' >&2
  exit 2
fi
shift || true
if [[ $# -eq 0 ]]; then
  run_name="${TOP_INSPECT_RUN_NAME:-top_orientation_${box_id}_$(date +%Y%m%d_%H%M%S_%N)}"
  bash scripts/run_top_visual_once.sh "$box_id" "$run_name"
  run_dir="$project_dir/outputs/$run_name"
elif [[ $# -eq 2 && "$1" == --from-run ]]; then
  run_dir="$(realpath -e "$2")"
  case "$run_dir" in "$project_dir"/outputs/*) ;; *) echo '--from-run must be within outputs/' >&2; exit 2 ;; esac
else
  echo 'Usage: bash scripts/inspect_top_orientation_once.sh [BOX_ID] [--from-run outputs/RUN_DIR]' >&2
  exit 2
fi

bash scripts/run_top_grasp_mpc_once.sh --preview-existing "$run_dir" \
  > "$run_dir/top_orientation_plan.log"
docker run --rm --pull never --network none \
  --user "$(id -u):$(id -g)" \
  -v "$project_dir/outputs:/work/outputs" \
  -v "$project_dir/config:/work/config:ro" \
  -v "$project_dir/experiments/grasp/render_top_orientation.py:/work/render_top_orientation.py:ro" \
  --entrypoint python "${BOX_IMAGE:-box-foundationpose:cuda128}" \
  /work/render_top_orientation.py --run-dir "/work/outputs/${run_dir##*/}" \
  --cam2head /work/config/cam2head.json > "$run_dir/top_orientation_render.log"

python3 - "$run_dir" <<'PY'
import json,sys
from pathlib import Path
run=Path(sys.argv[1])
report=json.loads((run/'top_orientation_inspection.json').read_text())
keys=('box_id','selected_arm','face_down','contact_face','finger_gap_mm',
      'away_from_robot_tilt_deg',
      'tcp_quaternion_xyzw_base','tcp_plus_x_base','tcp_plus_y_base',
      'tcp_minus_z_base','box_pinch_axis_base',
      'tcp_plus_y_to_pinch_axis_deg','silhouette_iou',
      'depth_median_absolute_error_mm')
print(json.dumps({key:report[key] for key in keys},indent=2))
print(f"Top orientation image: {run/'top_orientation_overlay.png'}")
print(f"Top orientation crop: {run/'top_orientation_crop.png'}")
print(f"Report: {run/'top_orientation_inspection.json'}")
print('Read-only inspection complete; no motion service was called.')
PY
