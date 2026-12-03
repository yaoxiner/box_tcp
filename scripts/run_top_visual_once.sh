#!/usr/bin/env bash
set -euo pipefail

# One SAM2 + FoundationPose top-grasp frame with synchronized head TF.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
box_id="${1:-box_060x025x140}"
run_name="${2:-top_${box_id}_$(date +%Y%m%d_%H%M%S_%N)}"
if [[ ! "$box_id" =~ ^box_[0-9p]+x[0-9p]+x[0-9p]+$ ||
      ! "$run_name" =~ ^[A-Za-z0-9_-]+$ || -e "outputs/$run_name" ]]; then
  echo 'Usage: bash scripts/run_top_visual_once.sh box_060x025x140 [unique_run_name]' >&2
  exit 2
fi
run_dir="$project_dir/outputs/$run_name"
mkdir -p "$run_dir"

BOX_APP=/work/experiments/grasp/capture_tf.py bash scripts/run_demo.sh \
  --output "/work/outputs/$run_name/tf.json" --seconds 45 \
  --target-metadata "/work/outputs/$run_name/metadata.json" \
  --after-target-seconds 1.5 > "$run_dir/tf_capture.log" 2>&1 &
tf_pid=$!
trap 'kill "$tf_pid" 2>/dev/null || true' EXIT

BOX_APP=/work/app/ros_sam2.py bash scripts/run_demo.sh \
  --box-id "$box_id" \
  --roi "${BOX_FOREGROUND_ROI:-380,350,1100,700}" \
  --support-roi "${BOX_SUPPORT_ROI:-500,450,850,700}" \
  --min-silhouette-iou 0.75 \
  --max-frames "${BOX_CHECK_FRAMES:-2}" \
  --output-dir "/work/outputs/$run_name/visual" \
  > "$run_dir/vision.log" 2>&1

python3 - "$run_dir" "$box_id" <<'PY'
import json
import shutil
import sys
from pathlib import Path

directory = Path(sys.argv[1])
box_id = sys.argv[2]
valid = []
rejected = []
min_top_silhouette_iou = 0.75
for path in sorted((directory / "visual").glob("frame_*/summary.json")):
    frame = path.parent
    summary = json.loads(path.read_text())
    plan_path = frame / "grasp/grasp_plan.json"
    quality_path = frame / "grasp/summary.json"
    if not plan_path.is_file() or not quality_path.is_file():
        rejected.append(summary.get("error", summary.get("status", "no grasp plan")))
        continue
    plan = json.loads(plan_path.read_text())
    quality = json.loads(quality_path.read_text())
    iou = quality.get("pose_quality", {}).get("metrics", {}).get("silhouette_iou", 0)
    if (summary.get("status") == "visual_pose_valid" and
            plan.get("status") == "valid" and plan.get("box_id") == box_id and
            plan.get("grasp_mode") == "top" and quality.get("status") == "valid" and
            quality.get("pose_quality", {}).get("accepted") and
            iou >= min_top_silhouette_iou):
        valid.append((iou, frame))
    else:
        rejected.append(f"{summary.get('status', 'unknown')}: silhouette IoU={iou:.3f}")
if not valid:
    reasons = "; ".join(dict.fromkeys(rejected)) or "no frames captured"
    raise SystemExit(f"No checked top-grasp frame: {reasons}; "
                     f"inspect {directory / 'vision.log'}")
iou, frame = max(valid, key=lambda item: item[0])
for source, target in (("metadata.json", "metadata.json"),
                       ("pose.json", "pose.json"),
                       ("grasp/grasp_plan.json", "grasp_plan.json"),
                       ("grasp/summary.json", "summary.json")):
    shutil.copy2(frame / source, directory / target)
(directory / "source_frame.txt").write_text(str(frame) + "\n")
print(f"Selected checked top-grasp frame: {frame} (silhouette IoU={iou:.3f})")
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
  --box-id "$box_id" --output "/work/outputs/$run_name/orientation.json" \
  > "$run_dir/orientation.log" 2>&1

python3 - "$run_dir/orientation.json" <<'PY'
import json
import sys
o = json.load(open(sys.argv[1]))
stamp = float(o["visual_stamp"])
gap = min(abs(float(x) - stamp) for x in o["tf_stamp_range"])
if o.get("grasp_mode") != "top" or gap > 0.5:
    raise SystemExit(f"Top-grasp orientation/TF check failed (gap={gap:.3f} s)")
print(f"Top face: {o['face_down']}, contact face: {o['contact_face']}, TF gap: {gap:.3f} s")
PY

echo "Top visual run: $run_dir"
