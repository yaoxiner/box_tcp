"""ROS1 RGB-D subscriber and FoundationPose 6D pose publisher."""

import argparse
import json
import math
import os
from pathlib import Path
from queue import Empty, Full, Queue
import socket
import threading
import time
from urllib.parse import urlsplit

import cv2
import numpy as np

from infer import create_estimator, foreground_mask, get_mask, resize_inputs


COLOR_TOPIC = "/zj_humanoid/sensor/realsense_head/color/image_raw"
DEPTH_TOPIC = "/zj_humanoid/sensor/realsense_head/aligned_depth_to_color/image_raw"
INFO_TOPIC = "/zj_humanoid/sensor/realsense_head/color/camera_info"


def decode_image(msg):
    """Decode the ROS Image encodings used by the head RealSense camera."""
    encoding = msg.encoding.lower()
    formats = {
        "rgb8": (np.dtype("u1"), 3),
        "bgr8": (np.dtype("u1"), 3),
        "rgba8": (np.dtype("u1"), 4),
        "bgra8": (np.dtype("u1"), 4),
        "mono8": (np.dtype("u1"), 1),
        "8uc1": (np.dtype("u1"), 1),
        "16uc1": (np.dtype(">u2" if msg.is_bigendian else "<u2"), 1),
        "32fc1": (np.dtype(">f4" if msg.is_bigendian else "<f4"), 1),
    }
    if encoding not in formats:
        raise ValueError(f"Unsupported ROS Image encoding: {msg.encoding}")
    dtype, channels = formats[encoding]
    width_bytes = msg.width * channels * dtype.itemsize
    if msg.step < width_bytes or msg.step % dtype.itemsize:
        raise ValueError(f"Invalid ROS Image step: {msg.step}")
    raw = np.frombuffer(msg.data, dtype=np.uint8)
    if raw.size < msg.step * msg.height:
        raise ValueError("ROS Image data is shorter than step * height")
    rows = raw[:msg.step * msg.height].reshape(msg.height, msg.step)
    pixels = rows[:, :width_bytes].copy().view(dtype)
    shape = (msg.height, msg.width, channels) if channels > 1 else (msg.height, msg.width)
    return pixels.reshape(shape)


def rgb_from_message(msg):
    image = decode_image(msg)
    encoding = msg.encoding.lower()
    if encoding == "rgb8":
        return image
    if encoding == "bgr8":
        return cv2.cvtColor(image, cv2.COLOR_BGR2RGB)
    if encoding == "rgba8":
        return cv2.cvtColor(image, cv2.COLOR_RGBA2RGB)
    if encoding == "bgra8":
        return cv2.cvtColor(image, cv2.COLOR_BGRA2RGB)
    raise ValueError(f"RGB topic has non-color encoding: {msg.encoding}")


def depth_from_message(msg, override_scale):
    raw = decode_image(msg)
    encoding = msg.encoding.lower()
    if encoding not in ("16uc1", "32fc1"):
        raise ValueError(f"Depth topic has unsupported encoding: {msg.encoding}")
    scale = override_scale if override_scale is not None else (0.001 if encoding == "16uc1" else 1.0)
    return raw, raw.astype(np.float32) * scale, scale


def camera_matrix(info, shape):
    if (info.height, info.width) != shape[:2]:
        raise ValueError("CameraInfo resolution does not match RGB-D images")
    K = np.asarray(info.K, dtype=np.float32).reshape(3, 3)
    if K[0, 0] <= 0 or K[1, 1] <= 0:
        raise ValueError("CameraInfo has invalid focal length")
    return K


def save_capture(directory, rgb, raw_depth, K, scale, color_msg, depth_msg,
                 color_topic, depth_topic):
    directory = Path(directory)
    directory.mkdir(parents=True, exist_ok=True)
    cv2.imwrite(str(directory / "rgb.png"), cv2.cvtColor(rgb, cv2.COLOR_RGB2BGR))
    depth_name = "depth.png" if raw_depth.dtype == np.uint16 else "depth.tiff"
    cv2.imwrite(str(directory / depth_name), raw_depth)
    intrinsics = {"fx": float(K[0, 0]), "fy": float(K[1, 1]),
                  "cx": float(K[0, 2]), "cy": float(K[1, 2])}
    (directory / "K.json").write_text(json.dumps(intrinsics, indent=2) + "\n")
    metadata = {"color_topic": color_topic, "depth_topic": depth_topic,
                "color_encoding": color_msg.encoding, "depth_encoding": depth_msg.encoding,
                "depth_scale": scale, "depth_file": depth_name,
                "camera_frame": color_msg.header.frame_id,
                "color_stamp": color_msg.header.stamp.to_sec(),
                "depth_stamp": depth_msg.header.stamp.to_sec()}
    (directory / "metadata.json").write_text(json.dumps(metadata, indent=2) + "\n")
    return directory


def save_segment_preview(directory, rgb, mask, header):
    """Overwrite the latest segmentation artifacts without publishing a pose."""
    directory = Path(directory)
    directory.mkdir(parents=True, exist_ok=True)
    bgr = cv2.cvtColor(rgb, cv2.COLOR_RGB2BGR)
    preview = bgr.copy()
    preview[mask] = (preview[mask] * 0.5 + np.array([80, 210, 80]) * 0.5).astype(np.uint8)
    ys, xs = np.where(mask)
    bbox = [int(xs.min()), int(ys.min()), int(xs.max() + 1), int(ys.max() + 1)]
    cv2.rectangle(preview, (bbox[0], bbox[1]), (bbox[2], bbox[3]), (80, 210, 80), 2)
    cv2.imwrite(str(directory / "latest_rgb.png"), bgr)
    cv2.imwrite(str(directory / "latest_mask.png"), mask.astype(np.uint8) * 255)
    cv2.imwrite(str(directory / "latest_preview.png"), preview)
    metadata = {"frame_id": header.frame_id, "stamp": header.stamp.to_sec(),
                "bbox": bbox, "area_pixels": int(mask.sum())}
    (directory / "latest.json").write_text(json.dumps(metadata, indent=2) + "\n")
    return metadata


def publish_pose(publisher, pose, header):
    from geometry_msgs.msg import PoseStamped
    from scipy.spatial.transform import Rotation

    quaternion = Rotation.from_matrix(pose[:3, :3]).as_quat()
    message = PoseStamped()
    message.header = header
    message.pose.position.x, message.pose.position.y, message.pose.position.z = map(float, pose[:3, 3])
    message.pose.orientation.x, message.pose.orientation.y = map(float, quaternion[:2])
    message.pose.orientation.z, message.pose.orientation.w = map(float, quaternion[2:])
    publisher.publish(message)


def configure_ros_address():
    """Advertise the host-network address used to reach the ROS master."""
    if os.environ.get("ROS_IP") or os.environ.get("ROS_HOSTNAME"):
        return
    master = urlsplit(os.environ.get("ROS_MASTER_URI", "http://192.168.217.1:11311"))
    if not master.hostname:
        raise ValueError("ROS_MASTER_URI does not contain a hostname")
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as connection:
        connection.connect((master.hostname, master.port or 11311))
        os.environ["ROS_IP"] = connection.getsockname()[0]


def parse_roi(value):
    try:
        roi = tuple(int(piece) for piece in value.split(","))
    except ValueError as exc:
        raise argparse.ArgumentTypeError("ROI must be x0,y0,x1,y1") from exc
    if len(roi) != 4:
        raise argparse.ArgumentTypeError("ROI must be x0,y0,x1,y1")
    return roi


def bbox_from_stamped_polygon(message, color_msg):
    """Convert a stamped four-corner image rectangle into an in-frame xyxy box."""
    if message.header.frame_id != color_msg.header.frame_id:
        raise ValueError("Target box frame_id does not match the RGB camera frame")
    points = message.polygon.points
    if len(points) != 4:
        raise ValueError("Target box PolygonStamped must have four image corner points")
    xs = [float(point.x) for point in points]
    ys = [float(point.y) for point in points]
    if not all(math.isfinite(value) for value in xs + ys):
        raise ValueError("Target box contains non-finite pixel coordinates")
    x0, y0 = math.floor(min(xs)), math.floor(min(ys))
    x1, y1 = math.ceil(max(xs)), math.ceil(max(ys))
    if not (0 <= x0 < x1 <= color_msg.width and 0 <= y0 < y1 <= color_msg.height):
        raise ValueError("Target box lies outside the RGB image")
    return x0, y0, x1, y1


def stamped_polygon_from_bbox(header, bbox):
    """Create a PolygonStamped rectangle with the source RGB image header."""
    from geometry_msgs.msg import Point32, PolygonStamped

    x0, y0, x1, y1 = map(float, bbox)
    message = PolygonStamped()
    message.header = header
    message.polygon.points = [Point32(x0, y0, 0), Point32(x1, y0, 0),
                              Point32(x1, y1, 0), Point32(x0, y1, 0)]
    return message


def parse_args():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--color-topic", default=os.environ.get("BOX_COLOR_TOPIC", COLOR_TOPIC))
    parser.add_argument("--depth-topic", default=os.environ.get("BOX_DEPTH_TOPIC", DEPTH_TOPIC))
    parser.add_argument("--camera-info-topic", default=os.environ.get("BOX_CAMERA_INFO_TOPIC", INFO_TOPIC))
    parser.add_argument("--pose-topic", default=os.environ.get("BOX_POSE_TOPIC", "/box_tcp/pose"))
    parser.add_argument("--candidate-topic", default=os.environ.get("BOX_CANDIDATE_TOPIC", "/box_tcp/candidate_present"))
    parser.add_argument("--mesh", default=os.environ.get("BOX_MESH"))
    parser.add_argument("--box-id", help="Configured CAD model ID for visual grasp analysis")
    parser.add_argument("--boxes-yaml", default="/work/grasp_config/boxes.yaml")
    parser.add_argument("--analyze-grasp", action="store_true",
                        help="Save pose quality and CAD-based grasp geometry")
    parser.add_argument("--analysis-only", action="store_true",
                        help="Save analysis without publishing a ROS pose")
    parser.add_argument("--analysis-dir", default="/work/outputs/live_visual_grasp")
    parser.add_argument("--min-pose-coverage", type=float, default=0.85)
    parser.add_argument("--max-depth-error-mm", type=float, default=15.0)
    parser.add_argument("--depth-scale", type=float, help="Override encoding-based depth scale")
    parser.add_argument("--sync-slop", type=float, default=0.05, help="Maximum RGB-depth timestamp difference in seconds")
    parser.add_argument("--iterations", type=int, default=5)
    parser.add_argument("--max-width", type=int, default=640, help="Maximum inference width; default 640 for 8 GB GPUs")
    parser.add_argument("--max-height", type=int, default=480, help="Maximum inference height; default 480")
    parser.add_argument("--max-frames", type=int, default=0, help="Stop after this many frames; 0 means continuous")
    parser.add_argument("--capture-only", action="store_true", help="Save one synchronized RGB-D frame and intrinsics without GPU")
    parser.add_argument("--capture-dir", default="/work/input/ros_capture")
    parser.add_argument("--segment-only", action="store_true",
                        help="Save latest mask and preview without FoundationPose or ROS pose output")
    parser.add_argument("--segmentation-dir", default="/work/outputs/live_segmentation")
    source = parser.add_mutually_exclusive_group()
    source.add_argument("--mask-topic", help="ROS sensor_msgs/Image binary instance mask")
    source.add_argument("--mask", help="Static binary mask file for a fixed scene")
    source.add_argument("--yolo-model", help="Trained YOLO instance segmentation checkpoint")
    source.add_argument("--segment-config", help="YOLOE segmentation JSON (prompt-free by default)")
    parser.add_argument("--sam-refine", action="store_true",
                        help="Optionally refine automatic YOLOE masks with SAM2; default uses YOLOE masks directly")
    source.add_argument("--bbox-topic", help="Selected target box as sensor_msgs/RegionOfInterest")
    source.add_argument("--stamped-bbox-topic",
                        help="Selected target box as geometry_msgs/PolygonStamped, synchronized with RGB-D")
    source.add_argument("--background-depth",
                        help="No-object depth image for fixed-camera tabletop demo")
    parser.add_argument("--foreground-roi", type=parse_roi,
                        default=parse_roi(os.environ["BOX_FOREGROUND_ROI"]) if os.environ.get("BOX_FOREGROUND_ROI") else None,
                        help="Tabletop region x0,y0,x1,y1 in full-resolution pixels")
    parser.add_argument("--target-index", type=int, default=0)
    parser.add_argument("--target-x", type=int)
    parser.add_argument("--target-y", type=int)
    parser.add_argument("--bbox-max-age", type=float, default=0.5,
                        help="Maximum seconds since the latest target box; default 0.5")
    args = parser.parse_args()
    if args.analysis_only and not args.analyze_grasp:
        parser.error("--analysis-only requires --analyze-grasp")
    if args.analyze_grasp and (args.capture_only or args.segment_only or not args.box_id):
        parser.error("--analyze-grasp requires --box-id and full pose inference")
    if args.box_id:
        import yaml
        box = yaml.safe_load(Path(args.boxes_yaml).read_text())["boxes"][args.box_id]
        expected_mesh = box["visual_mesh"]
        if args.mesh is None:
            args.mesh = str(Path("/work/models") / args.box_id / expected_mesh)
        elif Path(args.mesh).name != expected_mesh:
            parser.error(f"--mesh does not match {args.box_id}: expected {expected_mesh}")
    if args.mesh is None:
        args.mesh = "/opt/models/box_085x037x062_meters.obj"
    if args.analyze_grasp and not (0 <= args.min_pose_coverage <= 1 and
                                   args.max_depth_error_mm > 0):
        parser.error("Pose coverage must be in [0,1] and depth error limit positive")
    if args.capture_only and args.segment_only:
        parser.error("--capture-only and --segment-only cannot be combined")
    if args.bbox_topic or args.stamped_bbox_topic:
        args.segment_config = os.environ.get("BOX_SEGMENT_CONFIG", "/work/models/segmentation.json")
    if not args.capture_only and not (args.mask_topic or args.mask or args.yolo_model or args.segment_config or args.background_depth):
        background_path = os.environ.get("BOX_BACKGROUND_DEPTH")
        stamped_bbox_topic = os.environ.get("BOX_STAMPED_BBOX_TOPIC")
        bbox_topic = os.environ.get("BOX_BBOX_TOPIC")
        yolo_path = os.environ.get("BOX_YOLO_MODEL", "/work/models/boxes-seg.pt")
        segment_path = os.environ.get("BOX_SEGMENT_CONFIG", "/work/models/segmentation.json")
        if background_path:
            args.background_depth = background_path
        elif stamped_bbox_topic:
            args.stamped_bbox_topic = stamped_bbox_topic
            args.segment_config = segment_path
        elif bbox_topic:
            args.bbox_topic = bbox_topic
            args.segment_config = segment_path
        elif Path(segment_path).is_file():
            args.segment_config = segment_path
        elif Path(yolo_path).is_file():
            args.yolo_model = yolo_path
        else:
            args.mask_topic = os.environ.get("BOX_MASK_TOPIC", "/box_tcp/target_mask")
    if args.sync_slop <= 0 or args.iterations < 1 or args.max_frames < 0 or args.max_width < 1 or args.max_height < 1 or args.bbox_max_age <= 0:
        parser.error("sync-slop, iterations and bbox-max-age must be positive; max-frames must be nonnegative")
    if (args.target_x is None) != (args.target_y is None):
        parser.error("--target-x and --target-y must be used together")
    return args


def main():
    args = parse_args()
    configure_ros_address()
    source = ("capture" if args.capture_only else
              f"SAM2 stamped bbox topic {args.stamped_bbox_topic}" if args.stamped_bbox_topic else
              f"SAM2 bbox topic {args.bbox_topic}" if args.bbox_topic else
              f"YOLO {args.yolo_model}" if args.yolo_model else
              f"YOLOE {'+ SAM2' if args.sam_refine else 'direct masks'} {args.segment_config}" if args.segment_config else
              f"background depth {args.background_depth}" if args.background_depth else
              f"mask file {args.mask}" if args.mask else
              f"mask topic {args.mask_topic}")
    print(f"ROS1 start: master={os.environ.get('ROS_MASTER_URI')} "
          f"ip={os.environ.get('ROS_IP', os.environ.get('ROS_HOSTNAME'))} "
          f"source={source}", flush=True)
    log_dir = Path(os.environ.get("ROS_LOG_DIR", "/tmp/box_ros_logs"))
    log_dir.mkdir(parents=True, exist_ok=True)
    os.environ.setdefault("ROS_LOG_DIR", str(log_dir))
    import rospy
    import message_filters
    from sensor_msgs.msg import Image, CameraInfo, RegionOfInterest
    from geometry_msgs.msg import PoseStamped, PolygonStamped
    from std_msgs.msg import Bool

    if not args.capture_only:
        import torch
        if not torch.cuda.is_available():
            raise SystemExit("CUDA is unavailable; configure NVIDIA Container Toolkit before pose inference")
        estimator = None if args.segment_only else create_estimator(args.mesh)
        yolo = None
        segmenter = None
        if args.yolo_model:
            from ultralytics import YOLO
            yolo = YOLO(args.yolo_model)
        if args.segment_config:
            from segment import BoxSegmenter
            segmenter = BoxSegmenter(args.segment_config)
        background_depth = None
        if args.background_depth:
            raw_background = cv2.imread(args.background_depth, cv2.IMREAD_UNCHANGED)
            if raw_background is None or raw_background.ndim != 2:
                raise ValueError("Cannot read single-channel background depth image")
            background_scale = (args.depth_scale if args.depth_scale is not None else
                                0.001 if raw_background.dtype == np.uint16 else 1.0)
            background_depth = raw_background.astype(np.float32) * background_scale
    else:
        estimator = yolo = segmenter = background_depth = None
        if args.max_frames == 0:
            args.max_frames = 1

    rospy.init_node("box_foundationpose", anonymous=True, disable_signals=True)
    info = rospy.wait_for_message(args.camera_info_topic, CameraInfo, timeout=15)
    info_lock = threading.Lock()
    latest_info = [info]

    def on_info(message):
        with info_lock:
            latest_info[0] = message

    info_sub = rospy.Subscriber(args.camera_info_topic, CameraInfo, on_info, queue_size=1)
    bbox_lock = threading.Lock()
    latest_bbox = [None, 0.0]

    def on_bbox(message):
        if message.width < 1 or message.height < 1:
            return
        box = (int(message.x_offset), int(message.y_offset),
               int(message.x_offset + message.width), int(message.y_offset + message.height))
        with bbox_lock:
            latest_bbox[:] = [box, time.monotonic()]

    bbox_sub = (rospy.Subscriber(args.bbox_topic, RegionOfInterest, on_bbox, queue_size=1)
                if args.bbox_topic and not args.capture_only else None)
    color_sub = message_filters.Subscriber(args.color_topic, Image, queue_size=2, buff_size=2 ** 24)
    depth_sub = message_filters.Subscriber(args.depth_topic, Image, queue_size=2, buff_size=2 ** 24)
    inputs = [color_sub, depth_sub]
    if args.mask_topic:
        mask_sub = message_filters.Subscriber(args.mask_topic, Image, queue_size=2, buff_size=2 ** 24)
        inputs.append(mask_sub)
    if args.stamped_bbox_topic:
        stamped_bbox_sub = message_filters.Subscriber(args.stamped_bbox_topic, PolygonStamped,
                                                     queue_size=2)
        inputs.append(stamped_bbox_sub)
    frames = Queue(maxsize=1)

    def on_frame(*messages):
        try:
            frames.put_nowait(messages)
        except Full:
            try:
                frames.get_nowait()
            except Empty:
                pass
            frames.put_nowait(messages)

    synchronizer = message_filters.ApproximateTimeSynchronizer(inputs, queue_size=10,
                                                               slop=args.sync_slop)
    synchronizer.registerCallback(on_frame)
    publisher = (None if args.capture_only or args.segment_only or args.analysis_only else
                 rospy.Publisher(args.pose_topic, PoseStamped, queue_size=1))
    candidate_publisher = (rospy.Publisher(args.candidate_topic, Bool, queue_size=1)
                           if args.background_depth and not (args.capture_only or args.segment_only) else None)
    print(f"ROS1 connected: {args.color_topic} + {args.depth_topic}; K={list(info.K)}", flush=True)
    processed = 0
    while not rospy.is_shutdown():
        try:
            messages = frames.get(timeout=1)
        except Empty:
            continue
        color_msg, depth_msg = messages[:2]
        try:
            rgb = rgb_from_message(color_msg)
            raw_depth, depth, scale = depth_from_message(depth_msg, args.depth_scale)
            if rgb.shape[:2] != depth.shape:
                raise ValueError("Aligned depth size does not match RGB size")
            with info_lock:
                K = camera_matrix(latest_info[0], rgb.shape)
            if args.capture_only:
                directory = save_capture(args.capture_dir, rgb, raw_depth, K, scale,
                                         color_msg, depth_msg, args.color_topic,
                                         args.depth_topic)
                print(f"Saved synchronized RGB-D frame to {directory}", flush=True)
            else:
                if args.background_depth:
                    mask = foreground_mask(background_depth, depth, args.foreground_roi)
                    if mask is None:
                        candidate_publisher.publish(Bool(data=False))
                        print("No foreground box candidate in ROI", flush=True)
                        processed += 1
                        if args.max_frames and processed >= args.max_frames:
                            break
                        continue
                elif args.mask_topic:
                    mask = decode_image(messages[2]) > 0
                else:
                    rgb_bgr = cv2.cvtColor(rgb, cv2.COLOR_RGB2BGR)
                    if args.stamped_bbox_topic:
                        args.bbox = bbox_from_stamped_polygon(messages[2], color_msg)
                    elif args.bbox_topic:
                        with bbox_lock:
                            bbox, received_at = latest_bbox
                        if bbox is None or time.monotonic() - received_at > args.bbox_max_age:
                            continue
                        args.bbox = bbox
                    mask = get_mask(args, rgb_bgr, yolo=yolo, segmenter=segmenter)
                if mask.shape != depth.shape or np.count_nonzero(mask & np.isfinite(depth) & (depth > 0)) < 4:
                    raise ValueError("Target mask has too few valid aligned depth pixels")
                if args.segment_only:
                    metadata = save_segment_preview(args.segmentation_dir, rgb, mask, color_msg.header)
                    print(json.dumps({"segmentation_dir": args.segmentation_dir, **metadata}), flush=True)
                    processed += 1
                    if args.max_frames and processed >= args.max_frames:
                        break
                    continue
                if args.analyze_grasp:
                    save_capture(args.analysis_dir, rgb, raw_depth, K, scale,
                                 color_msg, depth_msg, args.color_topic,
                                 args.depth_topic)
                    full_rgb, full_depth, full_mask, full_K = rgb, depth, mask, K
                rgb, depth, mask, K = resize_inputs(rgb, depth, mask, K, args.max_width, args.max_height)
                if np.count_nonzero(mask & np.isfinite(depth) & (depth > 0)) < 4:
                    raise ValueError("Resized target mask has too few valid aligned depth pixels")
                pose = np.asarray(estimator.register(K=K, rgb=rgb, depth=depth,
                                                     ob_mask=mask, iteration=args.iterations))
                analysis = None
                if args.analyze_grasp:
                    from visual_grasp_analysis import analyze_frame
                    from support_plane import fit_dominant_support_plane
                    height, width = full_depth.shape
                    support_roi = (args.foreground_roi or
                                   (0, height // 2, width, height))
                    try:
                        _, support_up, _ = fit_dominant_support_plane(
                            full_depth, full_K, support_roi)
                    except ValueError:
                        support_up = None
                    analysis = analyze_frame(
                        args.analysis_dir, full_rgb, full_depth, full_mask, full_K,
                        pose, args.mesh, args.box_id, args.boxes_yaml,
                        args.min_pose_coverage, args.max_depth_error_mm,
                        support_up=support_up)
                    print(json.dumps({"analysis_dir": args.analysis_dir, **analysis}), flush=True)
                if publisher is not None and (analysis is None or analysis["status"] == "valid"):
                    publish_pose(publisher, pose, color_msg.header)
                if candidate_publisher is not None:
                    candidate_publisher.publish(Bool(data=analysis is None or analysis["status"] == "valid"))
                print(json.dumps({"topic": args.pose_topic if publisher is not None else None,
                                  "published_pose": publisher is not None and
                                  (analysis is None or analysis["status"] == "valid"),
                                  "frame": color_msg.header.frame_id,
                                  "stamp": color_msg.header.stamp.to_sec(),
                                  "pose_object_to_camera": pose.tolist()}), flush=True)
            processed += 1
            if args.max_frames and processed >= args.max_frames:
                break
        except Exception as exc:
            if candidate_publisher is not None:
                candidate_publisher.publish(Bool(data=False))
            rospy.logerr(f"Frame processing failed: {exc}")
            processed += 1
            if args.max_frames and processed >= args.max_frames:
                break
    info_sub.unregister()
    if bbox_sub is not None:
        bbox_sub.unregister()
    color_sub.unregister()
    depth_sub.unregister()
    if args.mask_topic:
        mask_sub.unregister()
    if args.stamped_bbox_topic:
        stamped_bbox_sub.unregister()


if __name__ == "__main__":
    main()
