#!/usr/bin/env bash
set -euo pipefail

# RTX 5060 development-host fallback when NVIDIA Container Toolkit is unavailable.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
image="${BOX_IMAGE:-box-foundationpose:cuda128}"

driver_library() {
  local soname="$1"
  local path
  path="$(ldconfig -p | awk -v name="$soname" '$1 == name {print $NF; exit}')"
  if [[ -z "$path" ]]; then
    echo "Missing NVIDIA driver library: $soname" >&2
    exit 1
  fi
  readlink -f "$path"
}

cuda_library="$(driver_library libcuda.so.1)"
ptx_library="$(driver_library libnvidia-ptxjitcompiler.so.1)"
for device in /dev/nvidia0 /dev/nvidiactl /dev/nvidia-uvm; do
  if [[ ! -e "$device" ]]; then
    echo "Missing GPU device: $device" >&2
    exit 1
  fi
done

mkdir -p "$project_dir/input" "$project_dir/outputs"
extra_env=()
for name in ROS_IP ROS_HOSTNAME BOX_YOLO_MODEL BOX_SEGMENT_CONFIG BOX_STAMPED_BBOX_TOPIC BOX_BBOX_TOPIC BOX_MASK_TOPIC BOX_POSE_TOPIC BOX_MESH BOX_BACKGROUND_DEPTH BOX_FOREGROUND_ROI BOX_SUPPORT_ROI BOX_CANDIDATE_TOPIC BOX_ID; do
  if [[ -v $name ]]; then
    extra_env+=(--env "$name")
  fi
done

entrypoint_args=()
program_args=()
if [[ -n "${BOX_APP:-}" ]]; then
  entrypoint_args=(--entrypoint python)
  program_args=("$BOX_APP")
fi

exec docker run --rm --network host --ipc host \
  --user "$(id -u):$(id -g)" \
  --device /dev/nvidia0 --device /dev/nvidiactl --device /dev/nvidia-uvm \
  --mount "type=bind,src=$cuda_library,dst=/usr/lib/x86_64-linux-gnu/libcuda.so.1,readonly" \
  --mount "type=bind,src=$ptx_library,dst=/usr/lib/x86_64-linux-gnu/libnvidia-ptxjitcompiler.so.1,readonly" \
  --volume "$project_dir/weights:/opt/foundationpose/weights:ro" \
  --volume "$project_dir/models:/work/models:ro" \
  --volume "$project_dir/app:/work/app:ro" \
  --volume "$project_dir/grasp/config:/work/grasp_config:ro" \
  --volume "$project_dir/experiments:/work/experiments:ro" \
  --volume "$project_dir/config:/work/config:ro" \
  --volume "$project_dir/input:/work/input" \
  --volume "$project_dir/outputs:/work/outputs" \
  --env "ROS_MASTER_URI=${ROS_MASTER_URI:-http://192.168.217.1:11311}" \
  "${extra_env[@]}" \
  "${entrypoint_args[@]}" \
  "$image" "${program_args[@]}" "$@"
