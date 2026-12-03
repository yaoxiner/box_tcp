#!/usr/bin/env bash
set -euo pipefail

# One invocation sends exactly one hand joint service request.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
if [[ $# -lt 2 || $# -gt 3 || ! "$1" =~ ^(left|right)$ || ! "$2" =~ ^(initial|thumb|contact)$ ]]; then
  echo "Usage: bash scripts/apply_25mm_hand.sh left|right initial|thumb|contact [--execute]" >&2
  exit 2
fi
arm="$1"
stage="$2"
execute_args=()
if [[ $# -eq 3 ]]; then
  if [[ "$3" != --execute ]]; then
    echo "Third argument must be --execute" >&2
    exit 2
  fi
  execute_args=(--execute)
fi
record_name="${arm}_hand_25mm_${stage}_$(date +%Y%m%d_%H%M%S_%N)"
output_path="/work/outputs/hand_trials/$record_name.json"
if [[ -n "${HAND_TRIAL_RUN_NAME:-}" ]]; then
  if [[ ! "$HAND_TRIAL_RUN_NAME" =~ ^[A-Za-z0-9_-]+$ || ! -d "outputs/$HAND_TRIAL_RUN_NAME" ]]; then
    echo "HAND_TRIAL_RUN_NAME must name an existing outputs run" >&2
    exit 2
  fi
  output_path="/work/outputs/$HAND_TRIAL_RUN_NAME/${arm}_hand_${stage}.json"
fi
docker run --rm --pull never --network host \
  --user "$(id -u):$(id -g)" \
  -e "ROS_MASTER_URI=${ROS_MASTER_URI:-http://192.168.217.1:11311}" \
  -v "$project_dir/outputs:/work/outputs" \
  -v "$project_dir/grasp/config:/opt/box_grasp/config:ro" \
  -v "$project_dir/grasp/profile.py:/opt/box_grasp/profile.py:ro" \
  -v "$project_dir/grasp/apply_hand_trial.py:/opt/box_grasp/apply_hand_trial.py:ro" \
  "${BOX_GRASP_IMAGE:-box-grasp:amd64}" bash -lc \
  '. /opt/ros/noetic/setup.bash && . /opt/mpc_ws/setup.bash && exec python3 /opt/box_grasp/apply_hand_trial.py "$@"' \
  hand-trial --config /opt/box_grasp/config/boxes.yaml \
  --arm "$arm" --thickness-mm 25 --stage "$stage" \
  --output "$output_path" \
  "${execute_args[@]}"
