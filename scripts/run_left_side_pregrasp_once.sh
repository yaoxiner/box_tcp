#!/usr/bin/env bash
set -euo pipefail

# Fresh visual left-side trial. Preview by default; operator adds --execute for motion.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
pregrasp_args=()
for arg in "$@"; do
  case "$arg" in
    --flat-compare) pregrasp_args+=(--left-flat-compare) ;;
    --execute) pregrasp_args+=(--execute) ;;
    *) echo "Usage: bash scripts/run_left_side_pregrasp_once.sh [--flat-compare] [--execute]" >&2; exit 2 ;;
  esac
done
SIDE_TIE_ARM=left bash scripts/run_side_pregrasp_sam2_once.sh \
  box_060x025x140 --left-mirror-trial "${pregrasp_args[@]}"
