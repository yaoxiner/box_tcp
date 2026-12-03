#!/usr/bin/env bash
set -euo pipefail

# MPC top grasp: neck -> SAM2/FoundationPose -> plan -> hand -> arm stages.
# MPC mode must be enabled outside this script. No SDK arm or neck motion is sent.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
active_container=""
cleanup() {
  if [[ -n "$active_container" ]]; then
    docker rm -f "$active_container" >/dev/null 2>&1 || true
  fi
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
run_mpc_container() {
  local stage="$1" limit="$2" status
  shift 2
  active_container="box_${run_name}_${stage}"
  echo "MPC top stage: $stage (timeout ${limit}s)" >&2
  if timeout --foreground --signal=TERM --kill-after=2s "${limit}s" \
      docker run --name "$active_container" "$@"; then
    active_container=""
  else
    status=$?
    if [[ "$status" == 124 || "$status" == 137 ]]; then
      echo "MPC top stage $stage timed out after ${limit}s; later stages were not called" >&2
    else
      echo "MPC top stage $stage failed (exit $status)" >&2
    fi
    return "$status"
  fi
}

usage='Usage: bash scripts/run_top_grasp_mpc_once.sh --preview-existing outputs/RUN_DIR | --execute-pregrasp | --execute --allow-unverified-top'
mode=""
from_run=""
allow_unverified=false
while [[ $# -gt 0 ]]; do
  case "$1" in
    --preview-existing)
      mode=preview
      from_run="${2:?--preview-existing needs outputs/RUN_DIR}"
      shift ;;
    --execute-pregrasp) mode=pregrasp ;;
    --execute) mode=all ;;
    --allow-unverified-top) allow_unverified=true ;;
    *) echo "$usage" >&2; exit 2 ;;
  esac
  shift
done
if [[ -z "$mode" || ( "$mode" == all && "$allow_unverified" != true ) ||
      ( "$mode" != preview && -n "$from_run" ) ||
      ( "$mode" == preview && ( -z "$from_run" || "$allow_unverified" == true ) ) ]]; then
  echo "$usage" >&2
  exit 2
fi

if [[ "$mode" == preview ]]; then
  run_dir="$(realpath -e "$from_run")"
  case "$run_dir" in "$project_dir"/outputs/*) ;; *) echo 'Preview path must be within outputs/' >&2; exit 2 ;; esac
  run_name="${run_dir##*/}"
else
  box_id=box_060x025x140
  run_name="top_mpc_${box_id}_$(date +%Y%m%d_%H%M%S_%N)"
  run_dir="$project_dir/outputs/$run_name"
  neck_record="$project_dir/outputs/${run_name}_mpc_neck_start.json"
  run_mpc_container neck 20 --rm --pull never --network host \
    --user "$(id -u):$(id -g)" \
    -e "ROS_MASTER_URI=${ROS_MASTER_URI:-http://192.168.217.1:11311}" \
    -v "$project_dir/outputs:/work/outputs" \
    -v "$project_dir/grasp/mpc_side_motion.py:/opt/box_grasp/mpc_side_motion.py:ro" \
    -v "$project_dir/grasp/mpc_neck.py:/opt/box_grasp/mpc_neck.py:ro" \
    --entrypoint bash "${BOX_GRASP_IMAGE:-box-grasp:amd64}" -lc \
    '. /opt/ros/noetic/setup.bash && . /opt/mpc_ws/setup.bash && exec python3 /opt/box_grasp/mpc_neck.py "$@"' \
    box-mpc-neck --joint 0 0.34 --time 3 \
    --output "/work/outputs/${run_name}_mpc_neck_start.json" --execute
  bash scripts/run_top_visual_once.sh "$box_id" "$run_name"
  mv "$neck_record" "$run_dir/mpc_neck_start.json"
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
docker run --rm --pull never --network none \
  --user "$(id -u):$(id -g)" \
  -v "$project_dir/outputs:/work/outputs" \
  -v "$project_dir/grasp/config:/opt/box_grasp/config:ro" \
  -v "$project_dir/grasp/profile.py:/opt/box_grasp/profile.py:ro" \
  -v "$project_dir/grasp/mpc_top_plan.py:/opt/box_grasp/mpc_top_plan.py:ro" \
  -v "$project_dir/grasp/top_plan.py:/opt/box_grasp/top_plan.py:ro" \
  -v "$project_dir/grasp/face_frame.py:/opt/box_grasp/face_frame.py:ro" \
  -v "$project_dir/grasp/left_trial_orientation.py:/opt/box_grasp/left_trial_orientation.py:ro" \
  --entrypoint python3 "${BOX_GRASP_IMAGE:-box-grasp:amd64}" \
  /opt/box_grasp/mpc_top_plan.py \
  --run-dir "/work/outputs/$run_name" --config /opt/box_grasp/config/boxes.yaml \
  --tie-arm "${TOP_TIE_ARM:-right}" "${arm_args[@]}" "${clearance_args[@]}" \
  > "$run_dir/mpc_top_plan.log"
cat "$run_dir/mpc_top_plan.log"
if [[ "$mode" == preview ]]; then
  echo "Read-only MPC top plan: $run_dir/mpc_top_plan.json"
  exit 0
fi

# Fail before any hand actuation if this is an unsupported or stale visual plan.
python3 - "$run_dir/mpc_top_plan.json" <<'PY'
import json,sys,time
plan=json.load(open(sys.argv[1]))
if (plan['box_id']!='box_060x025x140' or plan['face_down']!='medium' or
        abs(plan['hand_thickness_mm']-25)>1e-6 or not plan['hand_sample_available']):
    raise SystemExit('MPC top motion supports only 60x25x140 mm, medium face down, 25 mm grip')
age=time.time()-plan['source_visual_stamp']
if not -2<=age<=120:
    raise SystemExit(f'Visual result is stale ({age:.1f} s); capture again')
PY
arm="$(python3 - "$run_dir/mpc_top_plan.json" <<'PY'
import json,sys
print(json.load(open(sys.argv[1]))['selected_arm'])
PY
)"

mpc_stage() {
  local stage="$1" duration="$2"
  run_mpc_container "$stage" 35 --rm --pull never --network host \
    --user "$(id -u):$(id -g)" \
    -e "ROS_MASTER_URI=${ROS_MASTER_URI:-http://192.168.217.1:11311}" \
    -v "$project_dir/outputs:/work/outputs" \
    -v "$project_dir/grasp/mpc_top_motion.py:/opt/box_grasp/mpc_top_motion.py:ro" \
    -v "$project_dir/grasp/mpc_side_motion.py:/opt/box_grasp/mpc_side_motion.py:ro" \
    --entrypoint bash "${BOX_GRASP_IMAGE:-box-grasp:amd64}" -lc \
    '. /opt/ros/noetic/setup.bash && . /opt/mpc_ws/setup.bash && exec python3 /opt/box_grasp/mpc_top_motion.py "$@"' \
    box-mpc-top --plan "/work/outputs/$run_name/mpc_top_plan.json" \
    --stage "$stage" --duration "$duration" \
    --output "/work/outputs/$run_name/mpc_${stage}_result.json" --execute \
    > "$run_dir/mpc_${stage}.log" 2>&1 || {
      cat "$run_dir/mpc_${stage}.log" >&2
      return 1
    }
  cat "$run_dir/mpc_${stage}.log"
}

bash scripts/set_25mm_pregrasp_hand.sh "$arm" "$run_name"
mpc_stage pregrasp "${MPC_PREGRASP_SECONDS:-6}"
if [[ "$mode" == pregrasp ]]; then
  echo "MPC top pregrasp reached; inspect before contact: $run_dir"
  exit 0
fi
mpc_stage grasp "${MPC_GRASP_SECONDS:-6}"
HAND_TRIAL_RUN_NAME="$run_name" bash scripts/apply_25mm_hand.sh "$arm" contact --execute
mpc_stage lift "${MPC_LIFT_SECONDS:-6}"
echo "MPC top-grasp trial complete: $run_dir"
