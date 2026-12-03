"""Get camera-frame gravity from timestamped ROS1 /tf samples."""

import struct

import numpy as np
from scipy.spatial.transform import Rotation


def _string(data, offset):
    length = struct.unpack_from("<I", data, offset)[0]
    offset += 4
    return data[offset:offset + length].decode(), offset + length


def tf_items(data):
    count = struct.unpack_from("<I", data, 0)[0]
    offset = 4
    for _ in range(count):
        _, seconds, nanoseconds = struct.unpack_from("<III", data, offset)
        offset += 12
        parent, offset = _string(data, offset)
        child, offset = _string(data, offset)
        values = struct.unpack_from("<7d", data, offset)
        offset += 56
        yield {"parent": parent.lstrip("/"), "child": child.lstrip("/"),
               "stamp": seconds + nanoseconds * 1e-9,
               "translation": values[:3], "quaternion_xyzw": values[3:]}


def camera_up_from_transforms(items, stamp, head_camera, max_age_s=0.5):
    """Transform base +Z into the camera; reject missing or stale head TF."""
    by_child = {item["child"].lstrip("/"): item for item in items}
    child = "zj_humanoid/HEAD"
    rotation = np.eye(3)
    visited = set()
    while child != "zj_humanoid/BASE":
        if child in visited or child not in by_child:
            raise ValueError("Head TF chain to robot BASE is unavailable")
        visited.add(child)
        item = by_child[child]
        if abs(float(item["stamp"]) - stamp) > max_age_s:
            raise ValueError("Head TF is too far from RGB frame timestamp")
        rotation = Rotation.from_quat(item["quaternion_xyzw"]).as_matrix() @ rotation
        child = item["parent"].lstrip("/")
    base_camera_rotation = rotation @ np.asarray(head_camera)[:3, :3]
    return base_camera_rotation.T @ np.array([0., 0., 1.])
