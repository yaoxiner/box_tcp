#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT_DIR}"

reconfigure=false
case "${1:-}" in
  --reconfigure) reconfigure=true ;;
  -h|--help)
    echo "Usage: $0 [--reconfigure]"
    echo "Detect the host architecture, configure ROS networking, and start the stack."
    exit 0
    ;;
  "") ;;
  *) echo "Unknown option: $1" >&2; exit 2 ;;
esac

case "$(uname -m)" in
  x86_64|amd64) target_arch=amd64 ;;
  aarch64|arm64) target_arch=arm64 ;;
  *) echo "Unsupported host architecture: $(uname -m)" >&2; exit 1 ;;
esac

image="naviai_wa2_1.4.0:${target_arch}"
if ! docker image inspect "${image}" >/dev/null 2>&1; then
  if [[ "${target_arch}" == amd64 ]]; then
    echo "Docker image not found; building ${image} on this networked AMD64 host..."
    docker build \
      --build-arg "ROS_IMAGE=${ROS_IMAGE:-public.ecr.aws/docker/library/ros:noetic-ros-base}" \
      --tag "${image}" \
      .
  else
    echo "Docker image not found: ${image}" >&2
    echo "ARM64 targets must use the offline bundle: ./scripts/deploy_offline.sh" >&2
    exit 1
  fi
fi

if [[ ! -f .env || "${reconfigure}" == true ]]; then
  ros_master_uri="${ROS_MASTER_URI:-http://192.168.217.1:11311}"
  ros_ip="${ROS_IP:-}"
  master_host="${ros_master_uri#*://}"
  master_host="${master_host%%:*}"

  if [[ -z "${ros_ip}" ]]; then
    if [[ "${target_arch}" == arm64 ]]; then
      ros_ip=192.168.217.100
    elif command -v ip >/dev/null 2>&1; then
      ros_ip="$(ip route get "${master_host}" 2>/dev/null | awk '{for(i=1;i<=NF;i++) if($i=="src"){print $(i+1); exit}}')"
    fi
  fi

  if [[ -z "${ros_ip}" ]]; then
    echo "Unable to detect ROS_IP. Run: ROS_IP=<host-ip> $0 --reconfigure" >&2
    exit 1
  fi

  cat > .env <<EOF
NAVIAI_WA2_ARCH=${target_arch}
ROS_MASTER_URI=${ros_master_uri}
ROS_IP=${ros_ip}
EOF
  echo "Generated .env: arch=${target_arch}, ROS_IP=${ros_ip}"
else
  echo "Using existing .env (use --reconfigure to regenerate it)."
fi

export STUDIO_UID="${STUDIO_UID:-$(id -u)}"
export STUDIO_GID="${STUDIO_GID:-$(id -g)}"

docker compose config --quiet
docker compose up -d --wait naviai_wa2_1.4.0

docker compose exec -T naviai_wa2_1.4.0 python3 - <<'PY'
from humanoid_client import AudioClient, HandClient, MPCClient, NavigationClient, SensorClient
from zhewan_tongxin import BendingIO
print("API import check: ready")
PY

docker compose up -d --wait studio-backend
docker compose up -d --wait studio-frontend

echo "naviai_wa2_1.4.0 and Naviai Studio are ready (${target_arch})."
echo "Studio: http://127.0.0.1:8765"
