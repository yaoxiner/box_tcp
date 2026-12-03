ARG ROS_IMAGE=ros:noetic-ros-base

# Build the local catkin message packages in a separate stage so the final
# image does not contain compilers or the workspace source tree.
FROM ${ROS_IMAGE} AS mpc_builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential \
        ros-noetic-actionlib-msgs \
        ros-noetic-geometry-msgs \
        ros-noetic-message-generation \
        ros-noetic-std-msgs \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace/mpc_ws
COPY packages/mpc_ws/src/ src/

RUN source /opt/ros/noetic/setup.bash \
    && catkin_make install \
        -DCMAKE_BUILD_TYPE=Release \
        -DCMAKE_INSTALL_PREFIX=/opt/mpc_ws


FROM ${ROS_IMAGE} AS runtime

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

# The makeself installer contains architecture-independent Debian packages.
# Extract it instead of executing install.sh because that script expects sudo,
# while Docker build commands already run as root.
COPY packages/*.run /tmp/installers/

RUN set -eux; \
    mkdir -p /tmp/vendor-debs; \
    installer_index=0; \
    for installer in /tmp/installers/*.run; do \
        extract_dir="/tmp/installer-${installer_index}"; \
        sh "${installer}" --noexec --target "${extract_dir}"; \
        cp "${extract_dir}"/*.deb /tmp/vendor-debs/; \
        installer_index=$((installer_index + 1)); \
    done; \
    for package in /tmp/vendor-debs/*.deb; do \
        test "$(dpkg-deb --field "${package}" Architecture)" = "all"; \
    done; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        libx11-6 \
        python3-numpy \
        /tmp/vendor-debs/*.deb; \
    rm -rf /var/lib/apt/lists/* /tmp/installers /tmp/installer-* /tmp/vendor-debs

COPY --from=mpc_builder /opt/mpc_ws/ /opt/mpc_ws/
COPY docker/ros_entrypoint.sh /ros_entrypoint.sh

RUN chmod +x /ros_entrypoint.sh \
    && printf '\n# ROS Noetic and local message workspaces\nsource /opt/ros/noetic/setup.bash\nsource /opt/mpc_ws/setup.bash\nif [ -f "${CATKIN_WS:-/workspace/catkin_ws}/devel/setup.bash" ]; then source "${CATKIN_WS:-/workspace/catkin_ws}/devel/setup.bash"; fi\n' \
        >> /root/.bashrc

# Keep the original ROS networking configuration unchanged.
ENV ROS_MASTER_URI=http://192.168.217.1:11311 \
    ROS_IP=192.168.217.100 \
    CATKIN_WS=/workspace/catkin_ws

ENTRYPOINT ["/ros_entrypoint.sh"]
CMD ["bash"]
