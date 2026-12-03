#!/usr/bin/env bash
set -euo pipefail

# Fresh RGB-D + TF capture; record the selected valid pose's horizontal angle only.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
box_id="${1:-box_060x025x140}"
BOX_CHECK_FRAMES="${BOX_CHECK_FRAMES:-2}" \
  bash scripts/run_side_pregrasp_sam2_once.sh "$box_id" --angle-only
