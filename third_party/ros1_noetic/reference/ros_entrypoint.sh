#!/bin/bash
set -e

source "/opt/ros/${ROS_DISTRO}/setup.bash"
source /opt/mpc_ws/setup.bash

catkin_ws="${CATKIN_WS:-/workspace/catkin_ws}"

if [[ "${CATKIN_AUTO_BUILD:-0}" == "1" && -d "${catkin_ws}/src" ]]; then
    cd "${catkin_ws}"
    catkin_make
fi

if [[ -f "${catkin_ws}/devel/setup.bash" ]]; then
    source "${catkin_ws}/devel/setup.bash"
fi

exec "$@"
