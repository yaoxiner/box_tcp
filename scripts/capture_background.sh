#!/usr/bin/env bash
set -euo pipefail

# Run with no target boxes on the chosen fixed table/shelf layer.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
mkdir -p input/background
BOX_APP=/work/app/ros_sam2.py bash scripts/run_demo.sh \
  --capture-only --capture-dir /work/input/background
echo "Saved empty-scene RGB-D under $project_dir/input/background"
