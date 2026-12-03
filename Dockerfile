FROM python:3.11-slim-bookworm AS build
ENV DEBIAN_FRONTEND=noninteractive PIP_NO_CACHE_DIR=1 PIP_INDEX_URL=https://mirrors.ustc.edu.cn/pypi/simple CUDA_HOME=/usr/local/cuda-12.8 TORCH_CUDA_ARCH_LIST=12.0 FORCE_CUDA=1 MAX_JOBS=4
ENV PATH=/usr/local/cuda-12.8/bin:${PATH}
RUN sed -i 's@deb.debian.org@mirrors.ustc.edu.cn@g' /etc/apt/sources.list.d/debian.sources \
 && apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates wget git build-essential cmake ninja-build \
    libboost-system-dev libboost-program-options-dev libeigen3-dev pybind11-dev \
    libgl1 libglib2.0-0 libgomp1 \
 && rm -rf /var/lib/apt/lists/*
RUN wget -q -O /tmp/cuda-keyring.deb https://developer.download.nvidia.cn/compute/cuda/repos/debian12/x86_64/cuda-keyring_1.1-1_all.deb \
 && dpkg -i /tmp/cuda-keyring.deb \
 && sed -i 's@developer.download.nvidia.com@developer.download.nvidia.cn@' /etc/apt/sources.list.d/cuda-debian12-x86_64.list \
 && apt-get update \
 && apt-get install -y --no-install-recommends cuda-nvcc-12-8 cuda-cudart-dev-12-8 cuda-cccl-12-8 \
 && rm -rf /var/lib/apt/lists/* /tmp/cuda-keyring.deb
RUN python -m pip install \
    'https://mirrors.nju.edu.cn/pytorch/whl/cu128/torch-2.7.1%2Bcu128-cp311-cp311-manylinux_2_28_x86_64.whl' \
    'https://mirrors.nju.edu.cn/pytorch/whl/cu128/torchvision-0.22.1%2Bcu128-cp311-cp311-manylinux_2_28_x86_64.whl'
COPY requirements-inference.txt /tmp/requirements-inference.txt
RUN python -m pip install -r /tmp/requirements-inference.txt
RUN apt-get update && apt-get install -y --no-install-recommends \
    libcublas-dev-12-8 libcusparse-dev-12-8 libcusolver-dev-12-8 libcurand-dev-12-8 \
 && rm -rf /var/lib/apt/lists/*
COPY third_party/pytorch3d/ /tmp/pytorch3d/
COPY third_party/nvdiffrast/ /tmp/nvdiffrast/
RUN python -m pip install --no-build-isolation /tmp/pytorch3d \
 && python -m pip install --no-build-isolation /tmp/nvdiffrast
COPY third_party/FoundationPose/ /opt/foundationpose/
RUN cmake -S /opt/foundationpose/mycpp -B /opt/foundationpose/mycpp/build -DCMAKE_BUILD_TYPE=Release \
 && cmake --build /opt/foundationpose/mycpp/build -j 4

FROM python:3.11-slim-bookworm
ENV DEBIAN_FRONTEND=noninteractive PYTHONUNBUFFERED=1 PYTHONPATH=/opt/foundationpose:/opt/foundationpose/mycpp/build OPENCV_IO_ENABLE_OPENEXR=1 HOME=/tmp XDG_CACHE_HOME=/tmp/.cache
ENV LD_LIBRARY_PATH=/usr/local/lib/python3.11/site-packages/nvidia/cuda_runtime/lib:/usr/local/lib/python3.11/site-packages/nvidia/cuda_nvrtc/lib:/usr/local/lib/python3.11/site-packages/torch/lib
RUN sed -i 's@deb.debian.org@mirrors.ustc.edu.cn@g' /etc/apt/sources.list.d/debian.sources \
 && apt-get update && apt-get install -y --no-install-recommends \
    libgl1 libegl1 libusb-1.0-0 libglib2.0-0 libgomp1 libboost-system1.74.0 libboost-program-options1.74.0 \
    libsm6 libxext6 libxrender1 \
 && rm -rf /var/lib/apt/lists/*
COPY --from=build /usr/local/lib/python3.11/site-packages/ /usr/local/lib/python3.11/site-packages/
ENV PYTHONPATH=/opt/app:/opt/ros/noetic/lib/python3/dist-packages:/opt/foundationpose:/opt/foundationpose/mycpp/build
ENV ROS_DISTRO=noetic ROS_VERSION=1 ROS_ROOT=/opt/ros/noetic/share/ros ROS_PACKAGE_PATH=/opt/ros/noetic/share ROS_HOME=/tmp/.ros ROS_MASTER_URI=http://192.168.217.1:11311
COPY third_party/ros1_noetic/python/ /opt/ros/noetic/lib/python3/dist-packages/
COPY third_party/ros1_noetic/share/ /opt/ros/noetic/share/
RUN python -m pip install --no-cache-dir -i https://mirrors.ustc.edu.cn/pypi/simple rospkg catkin_pkg
COPY --from=build /opt/foundationpose/ /opt/foundationpose/
COPY app/ /opt/app/
COPY experiments/grasp/grasp_plan.py experiments/grasp/local_support.py /opt/app/
COPY models/box_085x037x062/box_085x037x062_meters.obj /opt/models/box_085x037x062_meters.obj
WORKDIR /work
ENTRYPOINT ["python", "/opt/app/ros_sam2.py"]
