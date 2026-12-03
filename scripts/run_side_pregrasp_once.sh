#!/usr/bin/env bash
set -euo pipefail

# Fresh visual scan, then preview or explicitly execute one side-pregrasp MoveJ.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
if [[ $# -lt 1 ]]; then
  echo "Usage: bash scripts/run_side_pregrasp_once.sh box_060x025x140 [--execute] [offset options]" >&2
  exit 2
fi
box_id="$1"
shift
run_name="side_pregrasp_${box_id}_$(date +%Y%m%d_%H%M%S)"
bash scripts/run_visual_grasp_once.sh "$box_id" "$run_name"
bash scripts/side_pregrasp.sh "outputs/$run_name" "$@"
