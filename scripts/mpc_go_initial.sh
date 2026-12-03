#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
if [[ $# -ne 1 || "$1" != --execute ]]; then
  echo 'Usage: bash scripts/mpc_go_initial.sh --execute' >&2
  exit 2
fi
run_name="mpc_initial_$(date +%Y%m%d_%H%M%S_%N)"
mkdir -p "outputs/$run_name"
common=(--rm --pull never --network host --user "$(id -u):$(id -g)"
  -e "ROS_MASTER_URI=${ROS_MASTER_URI:-http://192.168.217.1:11311}"
  -v "$project_dir/outputs:/work/outputs"
  -v "$project_dir/grasp/config:/opt/box_grasp/config:ro"
  -v "$project_dir/grasp/mpc_side_motion.py:/opt/box_grasp/mpc_side_motion.py:ro")
active_container=""
cleanup() {
  if [[ -n "$active_container" ]]; then
    docker rm -f "$active_container" >/dev/null 2>&1 || true
  fi
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
run_stage() {
  local stage="$1" limit="$2" status
  shift 2
  active_container="box_${run_name}_${stage}"
  echo "MPC stage: $stage (timeout ${limit}s)" >&2
  if timeout --foreground --signal=TERM --kill-after=2s "${limit}s" \
      docker run --name "$active_container" "${common[@]}" "$@"; then
    active_container=""
  else
    status=$?
    if [[ "$status" == 124 || "$status" == 137 ]]; then
      echo "MPC stage $stage timed out after ${limit}s; no later stage was called" >&2
    else
      echo "MPC stage $stage failed (exit $status); see outputs/$run_name" >&2
    fi
    exit "$status"
  fi
}

run_stage arms 40 \
  -v "$project_dir/grasp/mpc_initial_pose.py:/opt/box_grasp/mpc_initial_pose.py:ro" \
  "${BOX_GRASP_IMAGE:-box-grasp:amd64}" bash -lc \
  '. /opt/ros/noetic/setup.bash && . /opt/mpc_ws/setup.bash && exec python3 /opt/box_grasp/mpc_initial_pose.py "$@"' \
  box-mpc-initial --initial /opt/box_grasp/config/mpc_initial_wa2.json \
  --output "/work/outputs/$run_name/arms.json" --execute

run_stage neck 20 \
  -v "$project_dir/grasp/mpc_neck.py:/opt/box_grasp/mpc_neck.py:ro" \
  "${BOX_GRASP_IMAGE:-box-grasp:amd64}" bash -lc \
  '. /opt/ros/noetic/setup.bash && . /opt/mpc_ws/setup.bash && exec python3 /opt/box_grasp/mpc_neck.py "$@"' \
  box-mpc-neck --joint 0 0.34 --time 3 \
  --output "/work/outputs/$run_name/neck.json" --execute

echo "MPC initial posture run: $project_dir/outputs/$run_name"
