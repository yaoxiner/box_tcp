#!/usr/bin/env bash
set -euo pipefail

# Lift 20 cm in BASE Z from a reached top-grasp trial after the 25 mm hand close.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
if [[ $# -lt 1 || $# -gt 2 || ( $# -eq 2 && "$2" != --execute ) ]]; then
  echo 'Usage: bash scripts/run_top_lift_from_grasp.sh outputs/RUN_DIR [--execute]' >&2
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
    raise SystemExit('Only the checked 25 mm top-grasp trial can be lifted')
hand_path=run/f"{p['selected_arm']}_hand_contact.json"
if not hand_path.is_file():
    raise SystemExit('Final 25 mm hand close has not been called')
hand=json.loads(hand_path.read_text())
if (hand.get('status')!='service_succeeded' or hand.get('arm')!=p['selected_arm'] or
        hand.get('stage')!='contact' or abs(hand.get('thickness_m',0)-.025)>1e-6 or
        hand.get('q_rad')!=[.32,1.2,.47,.50,.50,.46]):
    raise SystemExit('The saved contact hand service is not the taught 25 mm gesture')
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
grasp=p['grasp_tcp_base'];lift=p['lift_tcp_base']
delta=[a-b for a,b in zip(lift['position_m'],grasp['position_m'])]
if (math.dist(previous.get('target_tcp_position_base_m',[]),grasp['position_m'])>.005 or
        math.dist(previous.get('tcp_after',{}).get('position',[]),grasp['position_m'])>.015 or
        previous.get('target_tcp_quaternion_xyzw')!=grasp['quaternion_xyzw'] or
        max(abs(a-b) for a,b in zip(delta,[0,0,.20]))>1e-6 or
        lift['quaternion_xyzw']!=grasp['quaternion_xyzw']):
    raise SystemExit('Reached grasp point and 20 cm BASE-Z lift plan disagree')
print(json.dumps({'selected_arm':p['selected_arm'],'frame':p['frame'],
                  'reached_grasp_tcp_base_m':previous['tcp_after']['position'],
                  'planned_grasp_tcp_base_m':grasp['position_m'],
                  'lift_tcp_base_m':lift['position_m'],
                  'lift_offset_base_m':delta,
                  'tcp_quaternion_xyzw':lift['quaternion_xyzw'],
                  'hand_q_rad':hand['q_rad'],'previous_result':str(path),
                  'arm_type':11},indent=2),file=sys.stderr)
print(path.name)
PY
)"
if [[ $# -eq 1 ]]; then
  echo "Read-only top lift: $run_dir/top_grasp_plan.json"
  exit 0
fi

docker run --rm --pull never --network host \
  --user "$(id -u):$(id -g)" \
  -e "ROS_MASTER_URI=${ROS_MASTER_URI:-http://192.168.217.1:11311}" \
  -v "$project_dir/outputs:/work/outputs" \
  -v "$project_dir/grasp/top_motion.py:/opt/box_grasp/top_motion.py:ro" \
  -v "$project_dir/grasp/dual_side_pregrasp.py:/opt/box_grasp/dual_side_pregrasp.py:ro" \
  --entrypoint bash "${BOX_GRASP_IMAGE:-box-grasp:amd64}" -lc \
  '. /opt/ros/noetic/setup.bash && . /opt/mpc_ws/setup.bash && exec python3 /opt/box_grasp/top_motion.py "$@"' \
  box-top-lift --plan "/work/outputs/$run_name/top_grasp_plan.json" \
  --stage lift --previous-result "/work/outputs/$run_name/$previous_name" \
  --output "/work/outputs/$run_name/top_lift_result.json" --execute
echo "Top lift result: $run_dir/top_lift_result.json"
