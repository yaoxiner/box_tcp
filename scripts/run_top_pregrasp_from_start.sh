#!/usr/bin/env bash
set -euo pipefail

# Fresh visual top plan; SDK dual-arm move directly from the recorded start to
# the tuned pregrasp. The two hand stages finish before arm motion.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
mode=preview
if [[ $# -eq 1 && "$1" == --execute ]]; then
  mode=execute
elif [[ $# -ne 0 ]]; then
  echo 'Usage: bash scripts/run_top_pregrasp_from_start.sh [--execute]' >&2
  exit 2
fi
box_id=box_060x025x140
run_name="top_pregrasp_start_${box_id}_$(date +%Y%m%d_%H%M%S_%N)"
TOP_INSPECT_RUN_NAME="$run_name" bash scripts/inspect_top_orientation_once.sh "$box_id"
run_dir="$project_dir/outputs/$run_name"
python3 - "$run_dir/top_grasp_plan.json" <<'PY'
import json,math,sys
p=json.load(open(sys.argv[1]))
if (p['status']!='provisional_read_only' or p['box_id']!='box_060x025x140' or
        p['face_down']!='medium' or p['contact_face']!='large' or
        abs(p['finger_gap_m']-0.025)>1e-6):
    raise SystemExit('Fresh top plan is not the supported 25 mm medium-face-down grasp')
high=p['observation_tcp_base'];pre=p['pregrasp_tcp_base']
delta=[a-b for a,b in zip(pre['position_m'],high['position_m'])]
if (max(abs(a-b) for a,b in zip(delta,p['pregrasp_from_high_observation_base_m']))>1e-6 or
        pre['quaternion_xyzw']!=high['quaternion_xyzw']):
    raise SystemExit('Tuned top pregrasp no longer matches the recorded high-point offset')
print(json.dumps({'selected_arm':p['selected_arm'],'frame':p['frame'],
                  'box_center_base_m':p['box_center_base_m'],
                  'high_observation_tcp_base':high,
                  'new_pregrasp_tcp_base':pre,
                  'pregrasp_from_high_offset_base_m':delta,
                  'arm_type':11},indent=2))
PY
echo "Orientation image: $run_dir/top_orientation_overlay.png"
if [[ "$mode" == preview ]]; then
  echo "Read-only pregrasp plan: $run_dir/top_grasp_plan.json"
  exit 0
fi

arm="$(python3 - "$run_dir/top_grasp_plan.json" <<'PY'
import json,sys
print(json.load(open(sys.argv[1]))['selected_arm'])
PY
)"
bash scripts/set_25mm_pregrasp_hand.sh "$arm" "$run_name"

docker run --rm --pull never --network host \
  --user "$(id -u):$(id -g)" \
  -e "ROS_MASTER_URI=${ROS_MASTER_URI:-http://192.168.217.1:11311}" \
  -v "$project_dir/outputs:/work/outputs" \
  -v "$project_dir/grasp/top_motion.py:/opt/box_grasp/top_motion.py:ro" \
  -v "$project_dir/grasp/dual_side_pregrasp.py:/opt/box_grasp/dual_side_pregrasp.py:ro" \
  --entrypoint bash "${BOX_GRASP_IMAGE:-box-grasp:amd64}" -lc \
  '. /opt/ros/noetic/setup.bash && . /opt/mpc_ws/setup.bash && exec python3 /opt/box_grasp/top_motion.py "$@"' \
  box-top-pregrasp-start --plan "/work/outputs/$run_name/top_grasp_plan.json" \
  --stage pregrasp --output "/work/outputs/$run_name/top_pregrasp_result.json" --execute
echo "Top pregrasp result: $run_dir/top_pregrasp_result.json"
