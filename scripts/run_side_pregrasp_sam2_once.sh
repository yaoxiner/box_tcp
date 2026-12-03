#!/usr/bin/env bash
set -euo pipefail

# Fresh SAM2 pose and synchronized TF, then a read-only side-pregrasp preview.
# Robot movement is deliberately a separate operator command.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
box_id="${1:-box_060x025x140}"
if [[ ! "$box_id" =~ ^box_[0-9p]+x[0-9p]+x[0-9p]+$ ]]; then
  echo "Usage: bash scripts/run_side_pregrasp_sam2_once.sh box_060x025x140 [run_name] [--angle-only|--execute] [--left-mirror-trial] [offset options]" >&2
  exit 2
fi
if [[ $# -gt 0 ]]; then
  shift
fi
run_name="side_sam2_${box_id}_$(date +%Y%m%d_%H%M%S)"
if [[ $# -gt 0 && "$1" != --* ]]; then
  run_name="$1"
  shift
fi
pregrasp_args=()
left_mirror_trial=false
angle_only=false
for arg in "$@"; do
  if [[ "$arg" == --left-mirror-trial ]]; then
    left_mirror_trial=true
  elif [[ "$arg" == --angle-only ]]; then
    angle_only=true
  else
    pregrasp_args+=("$arg")
  fi
done
if [[ ! "$run_name" =~ ^[A-Za-z0-9_-]+$ ]]; then
  echo "run_name may contain letters, digits, underscores and hyphens only" >&2
  exit 2
fi
output_dir="$project_dir/outputs/$run_name"
if [[ -e "$output_dir" ]]; then
  echo "Run directory already exists: $output_dir" >&2
  exit 2
fi
mkdir -p "$output_dir"

BOX_APP=/work/experiments/grasp/capture_tf.py bash scripts/run_demo.sh \
  --output "/work/outputs/$run_name/tf.json" --seconds 45 \
  --target-metadata "/work/outputs/$run_name/metadata.json" \
  --after-target-seconds 1.5 > "$output_dir/tf_capture.log" 2>&1 &
tf_pid=$!
trap 'kill "$tf_pid" 2>/dev/null || true' EXIT

BOX_APP=/work/app/ros_sam2.py bash scripts/run_demo.sh \
  --box-id "$box_id" \
  --roi "${BOX_FOREGROUND_ROI:-380,350,1100,700}" \
  --support-roi "${BOX_SUPPORT_ROI:-500,450,850,700}" \
  --max-frames "${BOX_CHECK_FRAMES:-2}" \
  --output-dir "/work/outputs/$run_name/visual" \
  > "$output_dir/vision.log" 2>&1

python3 - "$output_dir" <<'PY'
import json
import shutil
import sys
from pathlib import Path

directory = Path(sys.argv[1])
frames = sorted((directory / "visual").glob("frame_*/summary.json"))
valid = []
for path in frames:
    summary = json.loads(path.read_text())
    plan_path = path.parent / "grasp/grasp_plan.json"
    if (summary.get("status") == "visual_pose_valid" and plan_path.is_file() and
            json.loads(plan_path.read_text()).get("grasp_mode") == "side"):
        valid.append(path)
if not valid:
    raise SystemExit(f"No checked side-grasp pose; inspect {directory / 'vision.log'}")
chosen = valid[-1].parent
for source, target in (("metadata.json", "metadata.json"),
                       ("pose.json", "pose.json"),
                       ("grasp/grasp_plan.json", "grasp_plan.json"),
                       ("grasp/summary.json", "summary.json")):
    shutil.copy2(chosen / source, directory / target)
(directory / "source_frame.txt").write_text(str(chosen) + "\n")
print(f"Selected checked side-grasp frame: {chosen}")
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
  > "$output_dir/orientation.log" 2>&1

tie_arm_args=()
if [[ -n "${SIDE_TIE_ARM:-}" ]]; then
  if [[ "$SIDE_TIE_ARM" != left && "$SIDE_TIE_ARM" != right ]]; then
    echo "SIDE_TIE_ARM must be left or right" >&2
    exit 2
  fi
  tie_arm_args=(--tie-arm "$SIDE_TIE_ARM")
fi
docker run --rm --pull never --network host \
  --user "$(id -u):$(id -g)" \
  -v "$project_dir/outputs:/work/outputs" \
  -v "$project_dir/grasp/config:/opt/box_grasp/config:ro" \
  -v "$project_dir/grasp/profile.py:/opt/box_grasp/profile.py:ro" \
  -v "$project_dir/grasp/side_selection.py:/opt/box_grasp/side_selection.py:ro" \
  "${BOX_GRASP_IMAGE:-box-grasp:amd64}" python3 /opt/box_grasp/side_selection.py \
  --orientation "/work/outputs/$run_name/orientation.json" \
  --config /opt/box_grasp/config/boxes.yaml \
  --output "/work/outputs/$run_name/side_selection.json" \
  "${tie_arm_args[@]}" > "$output_dir/side_selection.log" 2>&1

python3 - "$output_dir" "$box_id" "$angle_only" <<'PY'
import csv
import fcntl
import json
import sys
from pathlib import Path

directory = Path(sys.argv[1])
box_id = sys.argv[2]
angle_only = sys.argv[3] == "true"
orientation = json.loads((directory / "orientation.json").read_text())
selection = json.loads((directory / "side_selection.json").read_text())
stamp = orientation["visual_stamp"]
tf_gap = min(abs(float(value) - stamp) for value in orientation["tf_stamp_range"])
if tf_gap > 0.5:
    raise SystemExit(f"Head TF is {tf_gap:.3f} s from RGB; pregrasp preview refused")
arm = selection["selected_arm"]
result = {"status": "orientation_measured" if angle_only else
           "ready_for_manual_offset_test" if arm == "right" else
           "left_hand_orientation_pending" if arm == "left" else "arm_selection_pending",
          "box_id": box_id, "visual_stamp": stamp, "tf_nearest_gap_s": tf_gap,
          "grasp_mode": orientation["grasp_mode"], "face_down": orientation["face_down"],
          "box_center_base_m": orientation["box_center_base_m"],
          "box_horizontal_yaw_deg": selection["box_horizontal_yaw_deg"],
          "box_horizontal_yaw_convention": selection["box_horizontal_yaw_convention"],
          "right_minus_left_x_m": selection["right_minus_left_x_m"],
          "selected_arm": arm,
          "selected_candidate_index": selection["selected_candidate_index"],
          "pose_overlay": str(Path((directory / "source_frame.txt").read_text().strip()) /
                              "pose_overlay.png")}
(directory / "scan.json").write_text(json.dumps(result, indent=2) + "\n")
history_path = directory.parent / "box_angle_history.csv"
fields = ["run_name", "box_id", "visual_stamp", "face_down", "grasp_mode",
          "box_horizontal_yaw_deg", "right_minus_left_x_m", "selected_arm", "pose_overlay"]
row = {"run_name": directory.name, **{field: result.get(field) for field in fields[1:]}}
with history_path.open("a+", newline="") as history:
    fcntl.flock(history, fcntl.LOCK_EX)
    history.seek(0, 2)
    writer = csv.DictWriter(history, fieldnames=fields)
    if history.tell() == 0:
        writer.writeheader()
    writer.writerow(row)
print(json.dumps(result, indent=2))
print(f"Angle history: {history_path}")
PY

if [[ "$angle_only" == true ]]; then
  exit 0
fi

if [[ "$left_mirror_trial" == true ]]; then
  if [[ "$(python3 - "$output_dir/scan.json" <<'PY'
import json
import sys
print(json.load(open(sys.argv[1]))["selected_arm"])
PY
)" != left ]]; then
    echo "Left mirror trial requested but the visual rule selected the right arm" >&2
    exit 1
  fi
  python3 grasp/left_trial_orientation.py \
    --orientation "$output_dir/orientation.json" \
    --selection "$output_dir/side_selection.json" \
    --right-reference "outputs/side_full_box_060x025x140_20261130_161858/side_pregrasp_preview.json" \
    --yaw-deg 40 \
    --output "$output_dir/left_trial_orientation.json" \
    > "$output_dir/left_trial_orientation.log"
  mapfile -t left_quat < <(python3 - "$output_dir/left_trial_orientation.json" <<'PY'
import json
import sys
for value in json.load(open(sys.argv[1]))["left_tcp_quaternion_xyzw"]:
    print(value)
PY
)
  if [[ ${#left_quat[@]} -ne 4 ]]; then
    echo "Failed to calculate the four-component left trial quaternion" >&2
    exit 1
  fi
  pregrasp_args+=(--left-quat "${left_quat[@]}")
fi

if ! bash scripts/side_pregrasp.sh "outputs/$run_name" "${pregrasp_args[@]}" \
  > "$output_dir/pregrasp_run.log" 2>&1; then
  cat "$output_dir/pregrasp_run.log" >&2
  exit 1
fi
python3 - "$output_dir/side_pregrasp_preview.json" <<'PY'
import json
import sys
data = json.load(open(sys.argv[1]))
print(json.dumps({"status": data["status"], "arm": data["arm"],
                  "box_horizontal_yaw_deg": data.get("box_horizontal_yaw_deg"),
                  "box_center_base_m": data["box_center_base_m"],
                  "offset_base_m": data["offset_base_m"],
                  "side_offset_plan": data.get("side_offset_plan"),
                  "target_tcp_position_base_m": data["target_tcp_position_base_m"],
                  "target_tcp_quaternion_xyzw": data["target_tcp_quaternion_xyzw"],
                  "standby_arm_target": data["target_tcp_poses_base"]["left" if data["arm"] == "right" else "right"],
                  "source_visual_stamp": data["source_visual_stamp"],
                  "execution": data.get("execution"),
                  "preview": sys.argv[1]}, indent=2))
if data.get("execution") is not None and not data["execution"]["service_success"]:
    raise SystemExit("Robot service reported failure; inspect the saved execution JSON")
PY
