#!/usr/bin/env bash
set -euo pipefail

# Continue from a successfully reached SDK high observation, with the same
# captured box pose. Default is read-only; --execute moves only to pregrasp.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
if [[ $# -lt 1 || $# -gt 2 || ( $# -eq 2 && "$2" != --execute ) ]]; then
  echo 'Usage: bash scripts/run_top_pregrasp_from_observation.sh outputs/RUN_DIR [--execute]' >&2
  exit 2
fi
run_dir="$(realpath -e "$1")"
case "$run_dir" in "$project_dir"/outputs/*) ;; *) echo 'Run must be within outputs/' >&2; exit 2 ;; esac
run_name="${run_dir##*/}"
if [[ ! -f "$run_dir/top_observation_result.json" ]]; then
  echo 'This run has no reached high-observation result' >&2
  exit 2
fi

# Recompute the pregrasp from the same visual frame with the current recorded
# offset; the high observation pose must still match its saved execution.
/usr/bin/python3 grasp/top_plan.py --run-dir "$run_dir" \
  --config grasp/config/boxes.yaml > "$run_dir/top_plan.log"
python3 - "$run_dir" <<'PY'
import json,math,sys
from pathlib import Path
run=Path(sys.argv[1]);p=json.loads((run/'top_grasp_plan.json').read_text())
o=json.loads((run/'top_observation_result.json').read_text())
if (p['box_id']!='box_060x025x140' or p['face_down']!='medium' or
        p['contact_face']!='large' or p['selected_arm']!=o.get('arm') or
        o.get('status')!='reached' or not o.get('execution',{}).get('service_success')):
    raise SystemExit('Expected a reached 60x25x140 mm top high observation')
high=p['observation_tcp_base'];pre=p['pregrasp_tcp_base']
delta=[a-b for a,b in zip(pre['position_m'],high['position_m'])]
if (max(abs(a-b) for a,b in zip(delta,p['pregrasp_from_high_observation_base_m']))>1e-6 or
        pre['quaternion_xyzw']!=high['quaternion_xyzw'] or
        math.dist(high['position_m'],o['target_tcp_position_base_m'])>0.005):
    raise SystemExit('The current top plan no longer matches the reached observation')
actual=o['tcp_after']['position']
print(json.dumps({'selected_arm':p['selected_arm'],'frame':p['frame'],
                  'reached_high_observation_tcp_base_m':actual,
                  'planned_high_observation_tcp_base_m':high['position_m'],
                  'new_pregrasp_tcp_base_m':pre['position_m'],
                  'pregrasp_from_high_offset_base_m':delta,
                  'tcp_quaternion_xyzw':pre['quaternion_xyzw'],
                  'arm_type':11},indent=2))
PY
if [[ $# -eq 1 ]]; then
  echo "Read-only tuned pregrasp: $run_dir/top_grasp_plan.json"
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
  box-top-pregrasp --plan "/work/outputs/$run_name/top_grasp_plan.json" \
  --stage pregrasp_from_observation \
  --output "/work/outputs/$run_name/top_pregrasp_result.json" --execute
echo "Tuned pregrasp result: $run_dir/top_pregrasp_result.json"
