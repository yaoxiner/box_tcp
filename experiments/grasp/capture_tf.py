"""Read a base-to-head TF sample for an offline grasp orientation check."""

import argparse
import json
import struct
import time
from pathlib import Path

import rospy


def unpack_string(data, offset):
    length = struct.unpack_from("<I", data, offset)[0]
    offset += 4
    return data[offset:offset + length].decode(), offset + length


def transforms(data):
    count = struct.unpack_from("<I", data, 0)[0]
    offset = 4
    for _ in range(count):
        seq, secs, nsecs = struct.unpack_from("<III", data, offset)
        offset += 12
        parent, offset = unpack_string(data, offset)
        child, offset = unpack_string(data, offset)
        values = struct.unpack_from("<7d", data, offset)
        offset += 56
        yield {"parent": parent, "child": child, "stamp": secs + nsecs * 1e-9,
               "translation": values[:3], "quaternion_xyzw": values[3:]}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", required=True)
    parser.add_argument("--seconds", type=float, default=8)
    parser.add_argument("--target-metadata", help="RGB-D metadata JSON; select each TF closest to its color stamp")
    parser.add_argument("--after-target-seconds", type=float,
                        help="Stop this many seconds after the target metadata appears")
    args = parser.parse_args()
    if args.seconds <= 0 or (args.after_target_seconds is not None and
                             (not args.target_metadata or args.after_target_seconds <= 0)):
        parser.error("Capture duration must be positive and early stop needs target metadata")
    rospy.init_node("box_tcp_tf_sample", anonymous=True)
    samples = {}

    def on_tf(message):
        for item in transforms(message._buff):
            key = (item["parent"], item["child"])
            if args.target_metadata:
                samples.setdefault(key, []).append(item)
            else:
                samples[key] = item

    rospy.Subscriber("/tf", rospy.AnyMsg, on_tf, queue_size=10)
    rospy.Subscriber("/tf_static", rospy.AnyMsg, on_tf, queue_size=10)
    deadline = time.monotonic() + args.seconds
    target_seen_at = None
    while time.monotonic() < deadline and not rospy.is_shutdown():
        if args.target_metadata and args.after_target_seconds is not None and Path(args.target_metadata).is_file():
            target_seen_at = time.monotonic() if target_seen_at is None else target_seen_at
            if time.monotonic() - target_seen_at >= args.after_target_seconds:
                break
        time.sleep(0.1)
    target_stamp = None
    if args.target_metadata:
        target_stamp = float(json.loads(Path(args.target_metadata).read_text())["color_stamp"])
        selected = [min(items, key=lambda item: abs(item["stamp"] - target_stamp))
                    for items in samples.values()]
    else:
        selected = list(samples.values())
    result = {"capture_time": time.time(), "target_stamp": target_stamp,
              "transforms": selected}
    Path(args.output).write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({"capture_time": result["capture_time"], "target_stamp": target_stamp,
                      "transform_count": len(selected)}, indent=2))


if __name__ == "__main__":
    main()
