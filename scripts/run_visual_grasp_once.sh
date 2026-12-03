#!/usr/bin/env bash
set -euo pipefail

# One synchronized RGB-D scan through YOLOE, FoundationPose, pose quality,
# support normal, head TF, and CAD-based grasp geometry. No robot motion.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
box_id="${1:-${BOX_ID:-}}"
if [[ ! "$box_id" =~ ^box_[0-9p]+x[0-9p]+x[0-9p]+$ ]]; then
  echo "Usage: bash scripts/run_visual_grasp_once.sh box_060x025x140 [run_name]" >&2
  exit 2
fi
run_name="${2:-live_${box_id}_$(date +%Y%m%d_%H%M%S)}"
if [[ ! "$run_name" =~ ^[A-Za-z0-9_-]+$ ]]; then
  echo "run_name may contain letters, digits, underscores and hyphens only" >&2
  exit 2
fi
output_dir="$project_dir/outputs/$run_name"
if [[ -e "$output_dir" ]]; then
  echo "Run directory already exists: $output_dir" >&2
  exit 2
fi
target_args=()
if [[ -n "${BOX_TARGET_X:-}" || -n "${BOX_TARGET_Y:-}" ]]; then
  if [[ ! "${BOX_TARGET_X:-}" =~ ^[0-9]+$ || ! "${BOX_TARGET_Y:-}" =~ ^[0-9]+$ ]]; then
    echo "Set both BOX_TARGET_X and BOX_TARGET_Y to image pixel coordinates" >&2
    exit 2
  fi
  target_args=(--target-x "$BOX_TARGET_X" --target-y "$BOX_TARGET_Y")
fi
tie_arm_args=()
if [[ -n "${SIDE_TIE_ARM:-}" ]]; then
  if [[ "$SIDE_TIE_ARM" != "left" && "$SIDE_TIE_ARM" != "right" ]]; then
    echo "SIDE_TIE_ARM must be left or right" >&2
    exit 2
  fi
  tie_arm_args=(--tie-arm "$SIDE_TIE_ARM")
fi
mkdir "$output_dir"

BOX_APP=/work/experiments/grasp/capture_tf.py bash scripts/run_demo.sh \
  --output "/work/outputs/$run_name/tf.json" --seconds 20 \
  --target-metadata "/work/outputs/$run_name/metadata.json" \
  > "$output_dir/tf_capture.log" 2>&1 &
tf_pid=$!
trap 'kill "$tf_pid" 2>/dev/null || true' EXIT

BOX_APP=/opt/app/ros_infer.py bash scripts/run_demo.sh --analyze-grasp --analysis-only \
  --box-id "$box_id" --segment-config /work/models/segmentation.json \
  --max-frames 1 --analysis-dir "/work/outputs/$run_name" \
  "${target_args[@]}" \
  > "$output_dir/vision.log" 2>&1

python3 - "$output_dir" <<'PY'
import json
import sys
from pathlib import Path

directory = Path(sys.argv[1])
summary = json.loads((directory / "summary.json").read_text())
if summary["status"] != "valid":
    raise SystemExit(f"Visual grasp plan is not valid: {summary['status']}; see {directory}")
PY

wait "$tf_pid"
trap - EXIT

BOX_APP=/work/experiments/grasp/live_orientation.py bash scripts/run_demo.sh \
  --pose "/work/outputs/$run_name/pose.json" \
  --plan "/work/outputs/$run_name/grasp_plan.json" \
  --tf "/work/outputs/$run_name/tf.json" \
  --cam2head /work/config/cam2head.json \
  --reference /work/outputs/right_hand_orientation_compare.json \
  --metadata "/work/outputs/$run_name/metadata.json" \
  --box-id "$box_id" \
  --output "/work/outputs/$run_name/orientation.json" \
  > "$output_dir/orientation.log" 2>&1

python3 - "$output_dir" <<'PY'
import json
import sys
from pathlib import Path

directory = Path(sys.argv[1])
orientation = json.loads((directory / "orientation.json").read_text())
stamp = float(orientation["visual_stamp"])
gap = min(abs(float(value) - stamp) for value in orientation["tf_stamp_range"])
if gap > 0.5:
    raise SystemExit(f"Head TF is {gap:.3f} s from the RGB frame; see {directory}")
print(f"RGB/TF nearest timestamp gap: {gap:.3f} s")
PY

if python3 - "$output_dir" <<'PY'
import json
import sys
from pathlib import Path
plan = json.loads((Path(sys.argv[1]) / "grasp_plan.json").read_text())
raise SystemExit(0 if plan["grasp_mode"] == "side" else 1)
PY
then
  docker run --rm --pull never --network host \
    --user "$(id -u):$(id -g)" \
    -v "$project_dir/outputs:/work/outputs" \
    -v "$project_dir/grasp/config:/opt/box_grasp/config:ro" \
    -v "$project_dir/grasp/profile.py:/opt/box_grasp/profile.py:ro" \
    box-grasp:amd64 python3 /opt/box_grasp/side_selection.py \
      --orientation "/work/outputs/$run_name/orientation.json" \
      --config /opt/box_grasp/config/boxes.yaml \
      --output "/work/outputs/$run_name/side_selection.json" \
      "${tie_arm_args[@]}" \
    > "$output_dir/side_selection.log" 2>&1
fi

python3 - "$output_dir" <<'PY'
import json
import sys
from pathlib import Path

directory = Path(sys.argv[1])
vision = json.loads((directory / "summary.json").read_text())
orientation = json.loads((directory / "orientation.json").read_text())
side_path = directory / "side_selection.json"
selection = json.loads(side_path.read_text()) if side_path.exists() else None
arm = None if selection is None else selection["selected_arm"]
index = None if selection is None else selection["selected_candidate_index"]
candidate = None if index is None else orientation["candidates"][index]
status = ("ready_for_manual_offset_test" if orientation["grasp_mode"] == "side" and arm == "right"
          else "left_hand_orientation_pending" if orientation["grasp_mode"] == "side" and arm == "left"
          else "arm_selection_pending" if orientation["grasp_mode"] == "side"
          else "top_offset_pending")
result = {
    "status": status,
    "box_id": vision["box_id"],
    "visual_stamp": orientation["visual_stamp"],
    "tf_nearest_gap_s": min(abs(float(value) - float(orientation["visual_stamp"]))
                            for value in orientation["tf_stamp_range"]),
    "grasp_mode": orientation["grasp_mode"],
    "face_down": orientation["face_down"],
    "box_center_base_m": orientation["box_center_base_m"],
    "selected_arm": arm,
    "selected_candidate_index": index,
    "selected_hand_approach_base": None if selection is None else selection["selected_hand_approach_base"],
    "selected_box_side_outward_base": None if candidate is None else candidate["box_side_outward_base"],
    "right_tcp_quaternion_xyzw_axis_aligned_test": (candidate["tcp_quaternion_xyzw_axis_aligned_test"]
                                                     if candidate is not None and arm == "right" else None),
    "pose_quality": vision["pose_quality"]["metrics"],
    "hand_offset_status": "pending_calibration",
    "files": {"vision": "summary.json", "plan": "grasp_plan.json",
              "orientation": "orientation.json", "side_selection": "side_selection.json" if selection else None,
              "overlay": "pose_overlay.png"},
}
(directory / "scan.json").write_text(json.dumps(result, indent=2) + "\n")
print(json.dumps(result, indent=2))
PY
