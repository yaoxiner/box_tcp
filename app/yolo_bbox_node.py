"""Publish the selected YOLO detection as a camera-stamped ROS1 image rectangle."""

import argparse
import json
import os
from pathlib import Path

import cv2
import numpy as np

from ros_infer import (COLOR_TOPIC, configure_ros_address, rgb_from_message,
                       stamped_polygon_from_bbox)


def choose_detection(boxes, scores, classes, class_id=None, target_point=None):
    """Return one xyxy detection; a point disambiguates multiple matching boxes."""
    boxes = np.asarray(boxes, dtype=np.float32).reshape(-1, 4)
    scores = np.asarray(scores, dtype=np.float32)
    classes = np.asarray(classes, dtype=np.int32)
    if len(boxes) != len(scores) or len(boxes) != len(classes):
        raise ValueError("YOLO boxes, scores and class IDs have different lengths")
    candidates = [i for i in range(len(boxes)) if class_id is None or classes[i] == class_id]
    if target_point is not None:
        x, y = target_point
        candidates = [i for i in candidates
                      if boxes[i, 0] <= x <= boxes[i, 2]
                      and boxes[i, 1] <= y <= boxes[i, 3]]
    if not candidates:
        return None
    i = max(candidates, key=lambda index: float(scores[index]))
    return {"bbox": boxes[i].tolist(), "score": float(scores[i]), "class_id": int(classes[i])}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--model", default=os.environ.get("BOX_DETECTOR_MODEL", "/work/models/boxes-detect.pt"),
                        help="Trained YOLO detection checkpoint")
    parser.add_argument("--color-topic", default=os.environ.get("BOX_COLOR_TOPIC", COLOR_TOPIC))
    parser.add_argument("--bbox-topic", default="/box_tcp/target_bbox_stamped")
    target_class = parser.add_mutually_exclusive_group()
    target_class.add_argument("--class-id", type=int)
    target_class.add_argument("--class-name")
    parser.add_argument("--target-x", type=int)
    parser.add_argument("--target-y", type=int)
    parser.add_argument("--confidence", type=float, default=0.35)
    parser.add_argument("--imgsz", type=int, default=1280)
    parser.add_argument("--max-frames", type=int, default=0)
    args = parser.parse_args()
    if not Path(args.model).is_file():
        parser.error(f"YOLO checkpoint missing: {args.model}")
    if (args.target_x is None) != (args.target_y is None):
        parser.error("--target-x and --target-y must be used together")
    if not 0 < args.confidence < 1 or args.imgsz < 32 or args.max_frames < 0:
        parser.error("confidence must be in (0,1), imgsz >= 32, max-frames >= 0")

    configure_ros_address()
    import rospy
    from geometry_msgs.msg import PolygonStamped
    from sensor_msgs.msg import Image
    from ultralytics import YOLO

    model = YOLO(args.model)
    class_id = args.class_id
    if args.class_name is not None:
        matches = [int(i) for i, name in model.names.items()
                   if str(name).lower() == args.class_name.lower()]
        if len(matches) != 1:
            parser.error(f"Class {args.class_name!r} not found in YOLO checkpoint: {model.names}")
        class_id = matches[0]
    target_point = ((args.target_x, args.target_y) if args.target_x is not None else None)
    rospy.init_node("box_yolo_bbox", anonymous=True, disable_signals=True)
    publisher = rospy.Publisher(args.bbox_topic, PolygonStamped, queue_size=1)
    processed = 0

    def on_color(message):
        nonlocal processed
        try:
            rgb_bgr = cv2.cvtColor(rgb_from_message(message), cv2.COLOR_RGB2BGR)
            result = model.predict(rgb_bgr, conf=args.confidence, imgsz=args.imgsz,
                                   device=0, verbose=False)[0]
            selected = choose_detection(result.boxes.xyxy.cpu().numpy(),
                                        result.boxes.conf.cpu().numpy(),
                                        result.boxes.cls.cpu().numpy(), class_id, target_point)
            if selected is not None:
                publisher.publish(stamped_polygon_from_bbox(message.header, selected["bbox"]))
                print(json.dumps({"stamp": message.header.stamp.to_sec(), **selected}), flush=True)
        except Exception as exc:
            rospy.logerr(f"YOLO target detection failed: {exc}")
        processed += 1
        if args.max_frames and processed >= args.max_frames:
            rospy.signal_shutdown("max-frames reached")

    subscriber = rospy.Subscriber(args.color_topic, Image, on_color,
                                  queue_size=1, buff_size=2 ** 24)
    print(f"YOLO bbox node: {args.color_topic} -> {args.bbox_topic}; "
          f"class_id={class_id} target_point={target_point}", flush=True)
    rospy.spin()
    subscriber.unregister()


if __name__ == "__main__":
    main()
