#!/usr/bin/env bash
set -euo pipefail

# Operator-triggered: use the saved base-frame box pose, with no camera capture.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"

bash scripts/move_saved_side_target.sh --pregrasp --execute
bash scripts/move_saved_side_target.sh --grasp --execute
