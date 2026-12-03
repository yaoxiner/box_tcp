"""Read one taught WA2 arm or hand joint state into a box grasp YAML profile."""

import argparse
import os
import socket
import time
from pathlib import Path
from urllib.parse import urlparse

import yaml

from profile import ARM_FIELDS, HAND_FIELDS, load_profiles


def set_ros_ip():
    if os.environ.get("ROS_IP") or os.environ.get("ROS_HOSTNAME"):
        return
    host = urlparse(os.environ.get("ROS_MASTER_URI", "http://192.168.217.1:11311")).hostname
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
        sock.connect((host, 11311))
        os.environ["ROS_IP"] = sock.getsockname()[0]


def values_from_joint_state(message, ordered_names):
    names = dict(zip(message.name, message.position))
    missing = [name for name in ordered_names if name not in names]
    if missing:
        raise ValueError(f"Joint state lacks {missing}")
    return [float(names[name]) for name in ordered_names]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--config", default="/opt/box_grasp/config/boxes.yaml")
    parser.add_argument("--box-id", required=True)
    parser.add_argument("--face", choices=("small", "medium", "large"), required=True)
    parser.add_argument("--arm", choices=("left", "right"), required=True)
    parser.add_argument("--stage", choices=ARM_FIELDS + HAND_FIELDS, required=True)
    args = parser.parse_args()
    path = Path(args.config)
    data = load_profiles(path)
    robot = data["robot"]
    record = data["boxes"][args.box_id]["faces"][args.face][args.arm]
    if args.stage in ARM_FIELDS:
        topic = robot["arm_joint_state_topic"]
        names = robot["arm_joint_order"][args.arm]
    else:
        topic = robot["hand_joint_state_topic"]
        names = robot["hand_joint_state_names"][args.arm]
    set_ros_ip()
    import rospy
    from sensor_msgs.msg import JointState

    rospy.init_node("box_grasp_record_teach", anonymous=True)
    message = rospy.wait_for_message(topic, JointState, timeout=5)
    if time.time() - message.header.stamp.to_sec() > 2:
        raise ValueError("Joint state is stale")
    values = values_from_joint_state(message, names)
    record[args.stage] = values
    record.setdefault("teach_records", []).append({
        "stage": args.stage,
        "source_topic": topic,
        "stamp": message.header.stamp.to_sec(),
        "q_rad": values,
    })
    # Verify every filled joint vector against the recorded WA2 and hand limits.
    path_tmp = path.with_suffix(".yaml.tmp")
    path_tmp.write_text(yaml.safe_dump(data, sort_keys=False, allow_unicode=True))
    try:
        load_profiles(path_tmp)
        path_tmp.replace(path)
    finally:
        path_tmp.unlink(missing_ok=True)
    print(f"Recorded {args.box_id}/{args.face}/{args.arm}/{args.stage}: {values}")


if __name__ == "__main__":
    main()
