#!/usr/bin/env bash
set -euo pipefail

# Preview by default. Only an operator-supplied --execute sends MoveJByPose.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if [[ $# -lt 1 ]]; then
  echo "Usage: bash scripts/side_pregrasp.sh outputs/RUN_DIR [--execute] [offset options]" >&2
  exit 2
fi
scan_arg="$1"
shift
if [[ -d "$scan_arg" ]]; then
  scan_arg="$scan_arg/scan.json"
fi
scan_host="$(realpath -e "$scan_arg")"
case "$scan_host" in
  "$project_dir"/outputs/*/scan.json) ;;
  *) echo "Scan must be outputs/RUN_DIR/scan.json" >&2; exit 2 ;;
esac
scan_relative="${scan_host#"$project_dir/outputs/"}"
scan_dir="${scan_relative%/scan.json}"
container_scan="/work/outputs/$scan_relative"
result_name="side_pregrasp_preview.json"
execute=false
prepare_args=()
for arg in "$@"; do
  if [[ "$arg" == --execute ]]; then execute=true; else prepare_args+=("$arg"); fi
done
run_pregrasp() {
docker run --rm --pull never --network host \
  --user "$(id -u):$(id -g)" \
  -e "ROS_MASTER_URI=${ROS_MASTER_URI:-http://192.168.217.1:11311}" \
  -v "$project_dir/outputs:/work/outputs" \
  -v "$project_dir/grasp/config:/opt/box_grasp/config:ro" \
  -v "$project_dir/grasp/profile.py:/opt/box_grasp/profile.py:ro" \
  -v "$project_dir/grasp/prepare_side_pregrasp.py:/opt/box_grasp/prepare_side_pregrasp.py:ro" \
  -v "$project_dir/grasp/side_offset.py:/opt/box_grasp/side_offset.py:ro" \
  "${BOX_GRASP_IMAGE:-box-grasp:amd64}" bash -lc \
  '. /opt/ros/noetic/setup.bash && . /opt/mpc_ws/setup.bash && exec python3 /opt/box_grasp/prepare_side_pregrasp.py "$@"' \
  box-pregrasp --scan "$container_scan" --config /opt/box_grasp/config/boxes.yaml \
  --output "/work/outputs/$scan_dir/$result_name" "$@"
}
run_pregrasp "${prepare_args[@]}"
if [[ "$execute" == false ]]; then exit 0; fi
arm="$(python3 - "$project_dir/outputs/$scan_dir/$result_name" <<'PY'
import json,sys
p=json.load(open(sys.argv[1]))
if p.get('status')!='prepared_read_only' or p.get('arm') not in ('left','right'):
    raise SystemExit('Side pregrasp preview is not ready for hand motion')
print(p['arm'])
PY
)"
bash "$project_dir/scripts/set_25mm_pregrasp_hand.sh" "$arm" "$scan_dir"
run_pregrasp "${prepare_args[@]}" --execute
python3 - "$project_dir/outputs/$scan_dir/$result_name" <<'PY'
import json,sys
p=json.load(open(sys.argv[1]))
if p.get('status')!='service_succeeded':
    raise SystemExit('Side pregrasp arm service did not succeed')
PY
