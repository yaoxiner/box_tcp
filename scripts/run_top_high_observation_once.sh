#!/usr/bin/env bash
set -euo pipefail

# SDK top-grasp orientation observation: nominal pregrasp, base Z +0.10 m.
# Preview captures a fresh image without motion. Only --execute or
# --execute-from-run calls the arm service; neither calls the hand service.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
box_id=box_060x025x140
mode=preview
saved_run=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --execute) mode=execute ;;
    --execute-from-run)
      mode=execute_saved
      saved_run="${2:?--execute-from-run needs outputs/RUN_DIR}"
      shift ;;
    *) echo 'Usage: bash scripts/run_top_high_observation_once.sh [--execute | --execute-from-run outputs/RUN_DIR]' >&2; exit 2 ;;
  esac
  shift
done

if [[ "$mode" == execute_saved ]]; then
  run_dir="$(realpath -e "$saved_run")"
  case "$run_dir" in "$project_dir"/outputs/*) ;; *) echo 'Run must be within outputs/' >&2; exit 2 ;; esac
else
  run_name="top_high_${box_id}_$(date +%Y%m%d_%H%M%S_%N)"
  TOP_INSPECT_RUN_NAME="$run_name" bash scripts/inspect_top_orientation_once.sh "$box_id"
  run_dir="$project_dir/outputs/$run_name"
fi
run_name="${run_dir##*/}"

python3 - "$run_dir/top_grasp_plan.json" "$mode" <<'PY'
import json,math,sys,time
p=json.load(open(sys.argv[1]))
if (p['status']!='provisional_read_only' or p['box_id']!='box_060x025x140' or
        p['face_down']!='medium' or p['contact_face']!='large' or
        abs(p['finger_gap_m']-0.025)>1e-6):
    raise SystemExit('High observation supports only the 60x25x140 mm medium-face-down top grasp')
pre=p['pregrasp_tcp_base']; nominal=p['nominal_pregrasp_tcp_base']; high=p['observation_tcp_base']
delta=[a-b for a,b in zip(high['position_m'],nominal['position_m'])]
pre_delta=[a-b for a,b in zip(pre['position_m'],high['position_m'])]
if (max(abs(a-b) for a,b in zip(delta,p['high_observation_from_nominal_base_m']))>1e-6 or
        high['quaternion_xyzw']!=pre['quaternion_xyzw'] or
        max(abs(a-b) for a,b in zip(pre_delta,p['pregrasp_from_high_observation_base_m']))>1e-6):
    raise SystemExit('High observation and tuned pregrasp geometry disagree with the recorded offsets')
if sys.argv[2]!='preview':
    age=time.time()-float(p['source_visual_stamp'])
    if not -2<=age<=120:
        raise SystemExit(f'Visual frame is stale ({age:.1f} s); capture again')
print(json.dumps({'selected_arm':p['selected_arm'], 'frame':p['frame'],
                  'box_center_base_m':p['box_center_base_m'],
                  'pregrasp_tcp_base':pre, 'high_observation_tcp_base':high,
                  'high_vs_nominal_pregrasp_base_z_m':delta[2],
                  'tuned_pregrasp_from_high_base_m':pre_delta, 'arm_type':11},indent=2))
PY
echo "Orientation image: $run_dir/top_orientation_overlay.png"
echo "Orientation report: $run_dir/top_orientation_inspection.json"
if [[ "$mode" == preview ]]; then
  echo "Read-only high observation plan: $run_dir/top_grasp_plan.json"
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
  box-top-high --plan "/work/outputs/$run_name/top_grasp_plan.json" \
  --stage observation --output "/work/outputs/$run_name/top_observation_result.json" --execute
echo "High observation motion result: $run_dir/top_observation_result.json"
