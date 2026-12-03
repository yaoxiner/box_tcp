#!/usr/bin/env bash
set -euo pipefail

# Resume one saved, reached SDK top pregrasp. Default is read-only.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
if [[ $# -lt 1 || $# -gt 2 || ( $# -eq 2 && "$2" != --execute ) ]]; then
  echo 'Usage: bash scripts/run_top_grasp_from_pregrasp.sh outputs/RUN_DIR [--execute]' >&2
  exit 2
fi
run_dir="$(realpath -e "$1")"
case "$run_dir" in "$project_dir"/outputs/*) ;; *) echo 'Run must be within outputs/' >&2; exit 2 ;; esac
run_name="${run_dir##*/}"
if [[ ! -f "$run_dir/top_pregrasp_result.json" ]]; then
  echo 'This run has no reached top-pregrasp result' >&2
  exit 2
fi

# Recompute only the trial grasp target; the reached pregrasp must match it.
/usr/bin/python3 grasp/top_plan.py --run-dir "$run_dir" \
  --config grasp/config/boxes.yaml > "$run_dir/top_plan.log"
arm="$(python3 - "$run_dir" <<'PY'
import json,math,sys
from pathlib import Path
run=Path(sys.argv[1])
p=json.loads((run/'top_grasp_plan.json').read_text())
r=json.loads((run/'top_pregrasp_result.json').read_text())
pre=p['pregrasp_tcp_base'];grasp=p['grasp_tcp_base']
delta=[a-b for a,b in zip(grasp['position_m'],pre['position_m'])]
if (p['status']!='provisional_read_only' or p['box_id']!='box_060x025x140' or
        p['face_down']!='medium' or p['contact_face']!='large' or
        abs(p['finger_gap_m']-.025)>1e-6 or not p['hand_sample_available'] or
        r.get('status')!='reached' or r.get('arm')!=p['selected_arm'] or
        r.get('source_visual_stamp')!=p['source_visual_stamp'] or
        math.dist(r.get('target_tcp_position_base_m',[]),pre['position_m'])>.005 or
        math.dist(r.get('tcp_after',{}).get('position',[]),pre['position_m'])>.015 or
        max(abs(a-b) for a,b in zip(delta,p['grasp_from_pregrasp_base_m']))>1e-6 or
        grasp['quaternion_xyzw']!=pre['quaternion_xyzw']):
    raise SystemExit('Saved reached top pregrasp does not match the current face-frame plan')
print(json.dumps({'selected_arm':p['selected_arm'],'frame':p['frame'],
                  'reached_pregrasp_tcp_base_m':r['tcp_after']['position'],
                  'planned_pregrasp_tcp_base_m':pre['position_m'],
                  'trial_grasp_tcp_base_m':grasp['position_m'],
                  'grasp_from_pregrasp_base_m':delta,
                  'tcp_quaternion_xyzw':grasp['quaternion_xyzw'],
                  'arm_type':11},indent=2),file=sys.stderr)
print(p['selected_arm'])
PY
)"
if [[ $# -eq 1 ]]; then
  echo "Read-only trial grasp: $run_dir/top_grasp_plan.json"
  exit 0
fi

# The current arm pose and the standby arm are checked again inside top_motion.
bash scripts/set_25mm_pregrasp_hand.sh "$arm" "$run_name"
docker run --rm --pull never --network host \
  --user "$(id -u):$(id -g)" \
  -e "ROS_MASTER_URI=${ROS_MASTER_URI:-http://192.168.217.1:11311}" \
  -v "$project_dir/outputs:/work/outputs" \
  -v "$project_dir/grasp/top_motion.py:/opt/box_grasp/top_motion.py:ro" \
  -v "$project_dir/grasp/dual_side_pregrasp.py:/opt/box_grasp/dual_side_pregrasp.py:ro" \
  --entrypoint bash "${BOX_GRASP_IMAGE:-box-grasp:amd64}" -lc \
  '. /opt/ros/noetic/setup.bash && . /opt/mpc_ws/setup.bash && exec python3 /opt/box_grasp/top_motion.py "$@"' \
  box-top-grasp-trial --plan "/work/outputs/$run_name/top_grasp_plan.json" \
  --stage grasp --output "/work/outputs/$run_name/top_grasp_result.json" --execute
echo "Trial grasp result: $run_dir/top_grasp_result.json"
