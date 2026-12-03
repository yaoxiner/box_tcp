#!/usr/bin/env bash
set -euo pipefail

# Two separate hand service calls, ending in the taught second-step pose.
if [[ $# -ne 2 || ! "$1" =~ ^(left|right)$ || ! "$2" =~ ^[A-Za-z0-9_-]+$ ]]; then
  echo 'Usage: bash scripts/set_25mm_pregrasp_hand.sh left|right RUN_NAME' >&2
  exit 2
fi
HAND_TRIAL_RUN_NAME="$2" bash "$(dirname "${BASH_SOURCE[0]}")/apply_25mm_hand.sh" "$1" initial --execute
HAND_TRIAL_RUN_NAME="$2" bash "$(dirname "${BASH_SOURCE[0]}")/apply_25mm_hand.sh" "$1" thumb --execute
