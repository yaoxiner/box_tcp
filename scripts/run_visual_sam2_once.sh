#!/usr/bin/env bash
set -euo pipefail

# One visual-only SAM2 + FoundationPose scan. It never moves the robot.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
box_id="${1:-${BOX_ID:-}}"
if [[ ! "$box_id" =~ ^box_[0-9p]+x[0-9p]+x[0-9p]+$ ]]; then
  echo "Usage: bash scripts/run_visual_sam2_once.sh box_085x037x062 [run_name]" >&2
  exit 2
fi
run_name="${2:-sam2_${box_id}_$(date +%Y%m%d_%H%M%S)}"
if [[ ! "$run_name" =~ ^[A-Za-z0-9_-]+$ ]]; then
  echo "run_name may contain letters, digits, underscores and hyphens only" >&2
  exit 2
fi
background_args=()
if [[ -n "${BOX_BACKGROUND_REL:-}" ]]; then
  background_rel="$BOX_BACKGROUND_REL"
  if [[ "$background_rel" = /* || "$background_rel" = *..* || ! -f "$project_dir/$background_rel" ]]; then
    echo "BOX_BACKGROUND_REL must name an existing depth image inside this project" >&2
    exit 2
  fi
  background_args=(--background-depth "/work/$background_rel")
fi
output_dir="$project_dir/outputs/$run_name"
if [[ -e "$output_dir" ]]; then
  echo "Run directory already exists: $output_dir" >&2
  exit 2
fi
mkdir "$output_dir"
BOX_APP=/work/app/ros_sam2.py bash scripts/run_demo.sh \
  --box-id "$box_id" \
  "${background_args[@]}" \
  --roi "${BOX_FOREGROUND_ROI:-550,380,1100,700}" \
  --max-frames "${BOX_CHECK_FRAMES:-3}" \
  --output-dir "/work/outputs/$run_name" \
  > "$output_dir/vision.log" 2>&1
python3 - "$output_dir" <<'PY'
import json
import sys
from pathlib import Path

directory = Path(sys.argv[1])
results = sorted(directory.glob("frame_*/summary.json"))
if not results:
    raise SystemExit(f"No SAM2 result; inspect {directory / 'vision.log'}")
successful = [path for path in results
              if json.loads(path.read_text()).get("status") == "visual_pose_valid"]
path = successful[-1] if successful else results[-1]
result = json.loads(path.read_text())
latest = json.loads(results[-1].read_text())
print(json.dumps({"status": result.get("status", "failed"),
                  "latest_frame_status": latest.get("status", "failed"),
                  "successful_frames": len(successful), "attempted_frames": len(results),
                  "summary": str(path),
                  "grasp_decision_status": result.get("grasp_decision_status"),
                  "pose_overlay": str(path.parent / "pose_overlay.png")
                  if (path.parent / "pose_overlay.png").is_file() else None,
                  "rejected_pose_overlay": str(path.parent / "diagnostic_pose_overlay.png")
                  if (path.parent / "diagnostic_pose_overlay.png").is_file() else None,
                  "selected_mask": str(path.parent / "selected/mask_00.png")
                  if (path.parent / "selected/mask_00.png").is_file() else None},
                 indent=2))
if not successful:
    raise SystemExit(1)
PY
