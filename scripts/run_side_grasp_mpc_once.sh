#!/usr/bin/env bash
set -euo pipefail

# Capture -> checked side pose -> MPC pregrasp/grasp/lift, with hand stages.
# The preview mode reads a saved visual run and never connects to ROS.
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
  echo "MPC stage: $stage (timeout ${limit}s)" >&2
  if timeout --foreground --signal=TERM --kill-after=2s "${limit}s" \
      docker run --name "$active_container" "$@"; then
    active_container=""
  else
    status=$?
    if [[ "$status" == 124 || "$status" == 137 ]]; then
      echo "MPC stage $stage timed out after ${limit}s; no later stage was called" >&2
    else
      echo "MPC stage $stage failed (exit $status)" >&2
    fi
    return "$status"
  fi
}

usage='Usage: bash scripts/run_side_grasp_mpc_once.sh --execute | --preview-existing outputs/RUN_DIR'
if [[ $# -eq 1 && "$1" == --execute ]]; then
  mode=execute
  box_id=box_060x025x140
  run_name="side_mpc_${box_id}_$(date +%Y%m%d_%H%M%S_%N)"
  run_dir="$project_dir/outputs/$run_name"
  neck_record="$project_dir/outputs/${run_name}_mpc_neck_start.json"
  run_mpc_container neck 20 --rm --pull never --network host \
    --user "$(id -u):$(id -g)" \
    -e "ROS_MASTER_URI=${ROS_MASTER_URI:-http://192.168.217.1:11311}" \
    -v "$project_dir/outputs:/work/outputs" \
    -v "$project_dir/grasp/mpc_side_motion.py:/opt/box_grasp/mpc_side_motion.py:ro" \
    -v "$project_dir/grasp/mpc_neck.py:/opt/box_grasp/mpc_neck.py:ro" \
    "${BOX_GRASP_IMAGE:-box-grasp:amd64}" bash -lc \
    '. /opt/ros/noetic/setup.bash && . /opt/mpc_ws/setup.bash && exec python3 /opt/box_grasp/mpc_neck.py "$@"' \
    box-mpc-neck --joint 0 0.34 --time 3 \
    --output "/work/outputs/${run_name}_mpc_neck_start.json" --execute
  SIDE_TIE_ARM="${SIDE_TIE_ARM:-right}" bash scripts/run_side_pregrasp_sam2_once.sh \
    "$box_id" "$run_name" --angle-only
  mv "$neck_record" "$run_dir/mpc_neck_start.json"
elif [[ $# -eq 2 && "$1" == --preview-existing ]]; then
  mode=preview
  run_dir="$(realpath -e "$2")"
  case "$run_dir" in
    "$project_dir"/outputs/*) ;;
    *) echo 'Preview path must be within outputs/' >&2; exit 2 ;;
  esac
  run_name="${run_dir##*/}"
else
  echo "$usage" >&2
  exit 2
fi

docker run --rm --pull never --network host \
  --user "$(id -u):$(id -g)" \
  -v "$project_dir/outputs:/work/outputs" \
  -v "$project_dir/grasp/config:/opt/box_grasp/config:ro" \
  -v "$project_dir/grasp/profile.py:/opt/box_grasp/profile.py:ro" \
  -v "$project_dir/grasp/mpc_side_plan.py:/opt/box_grasp/mpc_side_plan.py:ro" \
  -v "$project_dir/grasp/prepare_side_pregrasp.py:/opt/box_grasp/prepare_side_pregrasp.py:ro" \
  -v "$project_dir/grasp/left_trial_orientation.py:/opt/box_grasp/left_trial_orientation.py:ro" \
  -v "$project_dir/grasp/side_offset.py:/opt/box_grasp/side_offset.py:ro" \
  "${BOX_GRASP_IMAGE:-box-grasp:amd64}" python3 /opt/box_grasp/mpc_side_plan.py \
  --run-dir "/work/outputs/$run_name" \
  --config /opt/box_grasp/config/boxes.yaml \
  --right-reference /work/outputs/side_full_box_060x025x140_20261130_161858/side_pregrasp_preview.json \
  > "$run_dir/mpc_plan.log"
cat "$run_dir/mpc_plan.log"
if [[ "$mode" == preview ]]; then
  echo "Read-only MPC plan: $run_dir/mpc_side_plan.json"
  exit 0
fi

arm="$(python3 - "$run_dir/mpc_side_plan.json" <<'PY'
import json
import sys
print(json.load(open(sys.argv[1]))['selected_arm'])
PY
)"

mpc_stage() {
  local stage="$1" duration="$2"
  run_mpc_container "$stage" 35 --rm --pull never --network host \
    --user "$(id -u):$(id -g)" \
    -e "ROS_MASTER_URI=${ROS_MASTER_URI:-http://192.168.217.1:11311}" \
    -v "$project_dir/outputs:/work/outputs" \
    -v "$project_dir/grasp/mpc_side_motion.py:/opt/box_grasp/mpc_side_motion.py:ro" \
    "${BOX_GRASP_IMAGE:-box-grasp:amd64}" bash -lc \
    '. /opt/ros/noetic/setup.bash && . /opt/mpc_ws/setup.bash && exec python3 /opt/box_grasp/mpc_side_motion.py "$@"' \
    box-mpc --plan "/work/outputs/$run_name/mpc_side_plan.json" \
    --stage "$stage" --duration "$duration" \
    --output "/work/outputs/$run_name/mpc_${stage}_result.json" --execute \
    > "$run_dir/mpc_${stage}.log" 2>&1 || {
      cat "$run_dir/mpc_${stage}.log" >&2
      return 1
    }
  cat "$run_dir/mpc_${stage}.log"
}

# Hand service controls only the dexterous hand. It does not send an arm trajectory.
bash scripts/set_25mm_pregrasp_hand.sh "$arm" "$run_name"
mpc_stage pregrasp "${MPC_PREGRASP_SECONDS:-6}"
mpc_stage grasp "${MPC_GRASP_SECONDS:-6}"
HAND_TRIAL_RUN_NAME="$run_name" bash scripts/apply_25mm_hand.sh "$arm" contact --execute
mpc_stage lift "${MPC_LIFT_SECONDS:-6}"

echo "MPC side-grasp run complete: $run_dir"
