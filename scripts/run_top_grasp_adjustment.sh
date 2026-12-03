#!/usr/bin/env bash
set -euo pipefail

# Continue downward from the latest reached top-grasp trial point; no new camera capture.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
if [[ $# -lt 1 || $# -gt 2 || ( $# -eq 2 && "$2" != --execute ) ]]; then
  echo 'Usage: bash scripts/run_top_grasp_adjustment.sh outputs/RUN_DIR [--execute]' >&2
  exit 2
fi
run_dir="$(realpath -e "$1")"
case "$run_dir" in "$project_dir"/outputs/*) ;; *) echo 'Run must be within outputs/' >&2; exit 2 ;; esac
run_name="${run_dir##*/}"

/usr/bin/python3 grasp/top_plan.py --run-dir "$run_dir" \
  --config grasp/config/boxes.yaml > "$run_dir/top_plan.log"
previous_name="$(python3 - "$run_dir" <<'PY'
import json,math,sys
from pathlib import Path
run=Path(sys.argv[1])
p=json.loads((run/'top_grasp_plan.json').read_text())
if (p.get('status')!='provisional_read_only' or p.get('box_id')!='box_060x025x140' or
        p.get('face_down')!='medium' or p.get('contact_face')!='large' or
        abs(p.get('finger_gap_m',0)-.025)>1e-6):
    raise SystemExit('Only the checked 25 mm top-grasp trial can be adjusted')
files=[run/'top_grasp_result.json', *run.glob('top_grasp_step_*_result.json')]
reached=[]
for path in files:
    if not path.is_file(): continue
    result=json.loads(path.read_text())
    if (result.get('status')=='reached' and result.get('arm')==p['selected_arm'] and
            result.get('source_visual_stamp')==p['source_visual_stamp']):
        reached.append((float(result.get('tcp_after',{}).get('stamp',0)),path,result))
if not reached:
    raise SystemExit('No reached top-grasp trial point is saved in this run')
_,path,previous=max(reached,key=lambda item:item[0])
old=previous['target_tcp_position_base_m'];new=p['grasp_tcp_base']['position_m']
delta=[a-b for a,b in zip(new,old)]
if (len(delta)!=3 or max(abs(delta[0]),abs(delta[1]))>.005 or
        not -.05<=delta[2]<0 or
        math.dist(previous['tcp_after']['position'],old)>.015):
    raise SystemExit('New trial point must be 0–5 cm below the reached point with unchanged X/Y')
print(json.dumps({'selected_arm':p['selected_arm'],'frame':p['frame'],
                  'previous_reached_tcp_base_m':previous['tcp_after']['position'],
                  'previous_target_tcp_base_m':old,
                  'next_target_tcp_base_m':new,'step_offset_base_m':delta,
                  'tcp_quaternion_xyzw':p['grasp_tcp_base']['quaternion_xyzw'],
                  'previous_result':str(path),'arm_type':11},indent=2),file=sys.stderr)
print(path.name)
PY
)"
if [[ $# -eq 1 ]]; then
  echo "Read-only top-grasp adjustment: $run_dir/top_grasp_plan.json"
  exit 0
fi

step_name="top_grasp_step_$(date +%Y%m%d_%H%M%S_%N)_result.json"
docker run --rm --pull never --network host \
  --user "$(id -u):$(id -g)" \
  -e "ROS_MASTER_URI=${ROS_MASTER_URI:-http://192.168.217.1:11311}" \
  -v "$project_dir/outputs:/work/outputs" \
  -v "$project_dir/grasp/top_motion.py:/opt/box_grasp/top_motion.py:ro" \
  -v "$project_dir/grasp/dual_side_pregrasp.py:/opt/box_grasp/dual_side_pregrasp.py:ro" \
  --entrypoint bash "${BOX_GRASP_IMAGE:-box-grasp:amd64}" -lc \
  '. /opt/ros/noetic/setup.bash && . /opt/mpc_ws/setup.bash && exec python3 /opt/box_grasp/top_motion.py "$@"' \
  box-top-grasp-step --plan "/work/outputs/$run_name/top_grasp_plan.json" \
  --stage grasp_step --previous-result "/work/outputs/$run_name/$previous_name" \
  --output "/work/outputs/$run_name/$step_name" --execute
echo "Top-grasp adjustment result: $run_dir/$step_name"
