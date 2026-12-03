#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
box_id="${1:-box_060x025x140}"
shift || true
mode=preview
from_run=""
allow_unverified=false
while [[ $# -gt 0 ]]; do
  case "$1" in
    --preview) mode=preview ;;
    --execute-pregrasp) mode=pregrasp ;;
    --execute-all) mode=all ;;
    --allow-unverified-top) allow_unverified=true ;;
    --from-run) from_run="${2:?--from-run needs outputs/RUN_DIR}"; shift ;;
    *) echo 'Usage: bash scripts/run_top_grasp_once.sh BOX_ID [--preview|--execute-pregrasp|--execute-all --allow-unverified-top] [--from-run outputs/RUN_DIR]' >&2; exit 2 ;;
  esac
  shift
done
if [[ ! "$box_id" =~ ^box_[0-9p]+x[0-9p]+x[0-9p]+$ ]]; then
  echo "Invalid box ID: $box_id" >&2
  exit 2
fi
if [[ -n "$from_run" ]]; then
  run_dir="$(realpath -e "$from_run")"
  case "$run_dir" in "$project_dir"/outputs/*) ;; *) echo '--from-run must be within outputs/' >&2; exit 2 ;; esac
  run_name="${run_dir##*/}"
else
  run_name="top_${box_id}_$(date +%Y%m%d_%H%M%S_%N)"
  bash scripts/run_top_visual_once.sh "$box_id" "$run_name"
  run_dir="$project_dir/outputs/$run_name"
fi

arm_args=()
if [[ -n "${TOP_ARM:-}" ]]; then arm_args=(--arm "$TOP_ARM"); fi
clearance_args=()
if [[ -n "${TOP_PRE_CLEARANCE_M:-}" ]]; then
  clearance_args+=(--pre-clearance-m "$TOP_PRE_CLEARANCE_M")
fi
if [[ -n "${TOP_CONTACT_CLEARANCE_M:-}" ]]; then
  clearance_args+=(--contact-clearance-m "$TOP_CONTACT_CLEARANCE_M")
fi
if [[ -n "${TOP_AWAY_TILT_DEG:-}" ]]; then
  clearance_args+=(--away-tilt-deg "$TOP_AWAY_TILT_DEG")
fi
docker run --rm --pull never --network host \
  --user "$(id -u):$(id -g)" \
  -v "$project_dir/outputs:/work/outputs" \
  -v "$project_dir/grasp/config:/opt/box_grasp/config:ro" \
  -v "$project_dir/grasp/profile.py:/opt/box_grasp/profile.py:ro" \
  -v "$project_dir/grasp/top_plan.py:/opt/box_grasp/top_plan.py:ro" \
  -v "$project_dir/grasp/face_frame.py:/opt/box_grasp/face_frame.py:ro" \
  -v "$project_dir/grasp/left_trial_orientation.py:/opt/box_grasp/left_trial_orientation.py:ro" \
  --entrypoint python3 \
  "${BOX_GRASP_IMAGE:-box-grasp:amd64}" /opt/box_grasp/top_plan.py \
  --run-dir "/work/outputs/$run_name" --config /opt/box_grasp/config/boxes.yaml \
  --tie-arm "${TOP_TIE_ARM:-right}" "${arm_args[@]}" \
  "${clearance_args[@]}" \
  > "$run_dir/top_plan.log"

python3 - "$run_dir/top_grasp_plan.json" <<'PY'
import json,sys
p=json.load(open(sys.argv[1]))
print(json.dumps({k:p[k] for k in ('box_id','face_down','contact_face','selected_arm',
      'arm_selection','left_tcp_correction_base_m','finger_gap_m',
      'hand_sample_available','pregrasp_tcp_base','grasp_tcp_base',
      'lift_tcp_base','calibration_status')},indent=2))
PY
if [[ "$mode" == preview ]]; then
  echo "Read-only top-grasp plan: $run_dir/top_grasp_plan.json"
  exit 0
fi

python3 - "$run_dir/top_grasp_plan.json" "$box_id" "$mode" "$allow_unverified" <<'PY'
import json,sys,time
p=json.load(open(sys.argv[1]))
if p['box_id']!=sys.argv[2] or p['box_id']!='box_060x025x140' or p['face_down']!='medium':
 raise SystemExit('First SDK top-grasp motion trial supports only 60x25x140 mm, medium face down')
if abs(p['finger_gap_m']-.025)>1e-6 or not p['hand_sample_available']:
 raise SystemExit('A calibrated 25 mm hand sample is required')
age=time.time()-float(p['source_visual_stamp'])
if not -2<=age<=120:
 raise SystemExit(f'Visual frame is stale ({age:.1f} s); capture again before hand motion')
if sys.argv[3]=='all' and sys.argv[4]!='true':
 raise SystemExit('Top contact point and palm pose are unverified; add --allow-unverified-top for a deliberate full trial')
PY
arm="$(python3 - "$run_dir/top_grasp_plan.json" <<'PY'
import json,sys
print(json.load(open(sys.argv[1]))['selected_arm'])
PY
)"

# Check both SDK TCPs before changing either hand pose. A stale or moved robot
# must fail before the first hand service is called.
docker run --rm --pull never --network host \
  --user "$(id -u):$(id -g)" \
  -e "ROS_MASTER_URI=${ROS_MASTER_URI:-http://192.168.217.1:11311}" \
  -v "$project_dir/outputs:/work/outputs" \
  -v "$project_dir/grasp/check_top_start.py:/opt/box_grasp/check_top_start.py:ro" \
  -v "$project_dir/grasp/dual_side_pregrasp.py:/opt/box_grasp/dual_side_pregrasp.py:ro" \
  --entrypoint bash \
  "${BOX_GRASP_IMAGE:-box-grasp:amd64}" -lc \
  '. /opt/ros/noetic/setup.bash && . /opt/mpc_ws/setup.bash && exec python3 /opt/box_grasp/check_top_start.py "$@"' \
  box-top-start --plan "/work/outputs/$run_name/top_grasp_plan.json" \
  --output "/work/outputs/$run_name/top_start_check.json"

top_stage() {
  local stage="$1"
  docker run --rm --pull never --network host \
    --user "$(id -u):$(id -g)" \
    -e "ROS_MASTER_URI=${ROS_MASTER_URI:-http://192.168.217.1:11311}" \
    -v "$project_dir/outputs:/work/outputs" \
    -v "$project_dir/grasp/top_motion.py:/opt/box_grasp/top_motion.py:ro" \
    -v "$project_dir/grasp/dual_side_pregrasp.py:/opt/box_grasp/dual_side_pregrasp.py:ro" \
    --entrypoint bash \
    "${BOX_GRASP_IMAGE:-box-grasp:amd64}" -lc \
    '. /opt/ros/noetic/setup.bash && . /opt/mpc_ws/setup.bash && exec python3 /opt/box_grasp/top_motion.py "$@"' \
    box-top --plan "/work/outputs/$run_name/top_grasp_plan.json" \
    --stage "$stage" --output "/work/outputs/$run_name/top_${stage}_result.json" --execute
}

bash scripts/set_25mm_pregrasp_hand.sh "$arm" "$run_name"
top_stage pregrasp
if [[ "$mode" == pregrasp ]]; then
  echo "Top pregrasp reached; inspect the hand before tuning contact: $run_dir"
  exit 0
fi
top_stage grasp
HAND_TRIAL_RUN_NAME="$run_name" bash scripts/apply_25mm_hand.sh "$arm" contact --execute
top_stage lift
echo "Provisional SDK top-grasp sequence complete: $run_dir"
