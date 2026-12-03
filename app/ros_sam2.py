"""ROS1 RGB-D to SAM2 single-box mask and FoundationPose visual result.

This node never calls robot motion services. Pose publication is opt-in.
"""

import argparse
import json
import os
from pathlib import Path
from queue import Empty, Full, Queue
import threading

import cv2
import numpy as np

from depth_segment import mask_bbox, run_auto_target
from head_up import camera_up_from_transforms, tf_items
from infer import create_estimator, foreground_components
from ros_infer import (COLOR_TOPIC, DEPTH_TOPIC, INFO_TOPIC, camera_matrix,
                       configure_ros_address, depth_from_message, parse_roi,
                       publish_pose, rgb_from_message, save_capture)
from segment import BoxSegmenter, save_results
from support_plane import depth_of_plane, fit_dominant_support_plane


def parse_args():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--color-topic", default=os.getenv("BOX_COLOR_TOPIC", COLOR_TOPIC))
    parser.add_argument("--depth-topic", default=os.getenv("BOX_DEPTH_TOPIC", DEPTH_TOPIC))
    parser.add_argument("--camera-info-topic", default=os.getenv("BOX_CAMERA_INFO_TOPIC", INFO_TOPIC))
    parser.add_argument("--pose-topic", default=os.getenv("BOX_POSE_TOPIC", "/box_tcp/pose"))
    parser.add_argument("--candidate-topic", default=os.getenv("BOX_CANDIDATE_TOPIC", "/box_tcp/candidate_present"))
    parser.add_argument("--background-depth", default=os.getenv("BOX_BACKGROUND_DEPTH"))
    parser.add_argument("--roi", type=parse_roi, default=parse_roi(os.getenv("BOX_FOREGROUND_ROI", "550,380,1100,700")))
    parser.add_argument("--support-roi", type=parse_roi,
                        default=parse_roi(os.environ["BOX_SUPPORT_ROI"])
                        if os.environ.get("BOX_SUPPORT_ROI") else None)
    parser.add_argument("--segment-config", default="/work/models/sam2.json")
    parser.add_argument("--box-id", default=os.getenv("BOX_ID"))
    parser.add_argument("--boxes-yaml", default="/work/grasp_config/boxes.yaml")
    parser.add_argument("--mesh")
    parser.add_argument("--output-dir", default="/work/outputs/live_sam2")
    parser.add_argument("--capture-only", action="store_true")
    parser.add_argument("--capture-dir", default="/work/input/ros_capture")
    parser.add_argument("--segment-only", action="store_true")
    parser.add_argument("--publish-pose", action="store_true",
                        help="Publish checked camera-frame pose; disabled by default")
    parser.add_argument("--max-frames", type=int, default=0)
    parser.add_argument("--depth-scale", type=float)
    parser.add_argument("--sync-slop", type=float, default=0.05)
    parser.add_argument("--min-delta-mm", type=float, default=12.0)
    parser.add_argument("--min-pixels", type=int, default=300)
    parser.add_argument("--max-auto-prompts", type=int, default=10)
    parser.add_argument("--min-foreground-fraction", type=float, default=0.5)
    parser.add_argument("--front-row-tolerance-m", type=float, default=0.020)
    parser.add_argument("--min-pose-coverage", type=float, default=0.85)
    parser.add_argument("--min-silhouette-iou", type=float, default=0.0)
    parser.add_argument("--max-depth-error-mm", type=float, default=15.0)
    parser.add_argument("--max-width", type=int, default=640)
    parser.add_argument("--max-height", type=int, default=480)
    args = parser.parse_args()
    if args.capture_only:
        args.max_frames = 1
        return args
    if not args.box_id:
        parser.error("Set --box-id to the CAD model of the current box")
    if args.segment_only and args.publish_pose:
        parser.error("--segment-only cannot publish a pose")
    if args.box_id:
        import yaml
        boxes = yaml.safe_load(Path(args.boxes_yaml).read_text())["boxes"]
        if args.box_id not in boxes:
            parser.error(f"Unknown box ID: {args.box_id}")
        expected = boxes[args.box_id]["visual_mesh"]
        model_path = Path("/work/models") / args.box_id / expected
        if args.mesh and Path(args.mesh).name != expected:
            parser.error(f"--mesh must match {args.box_id}: {expected}")
        args.mesh = args.mesh or str(model_path)
        if not Path(args.mesh).is_file():
            parser.error(f"CAD mesh is missing: {args.mesh}")
    if (args.max_frames < 0 or args.max_auto_prompts < 1 or args.min_delta_mm <= 0 or
            args.front_row_tolerance_m <= 0 or args.sync_slop <= 0 or
            not 0 <= args.min_pose_coverage <= 1 or
            not 0 <= args.min_silhouette_iou <= 1):
        parser.error("Invalid frame, height, distance, or pose-check limit")
    return args


def auto_args(args, frame_dir):
    """Expose the shared saved-frame selector's options to the ROS path."""
    return argparse.Namespace(
        rgb=str(frame_dir / "rgb.png"), intrinsics=str(frame_dir / "K.json"),
        mesh=args.mesh, roi=args.roi, support_roi=args.support_roi,
        base_head_tf=None, cam2head=None, max_tf_age_s=0.5,
        max_auto_prompts=args.max_auto_prompts, segment_config=args.segment_config,
        min_foreground_fraction=args.min_foreground_fraction,
        front_row_tolerance_m=args.front_row_tolerance_m,
        estimate_pose=not args.segment_only,
        max_width=args.max_width, max_height=args.max_height,
        min_pose_coverage=args.min_pose_coverage,
        min_silhouette_iou=args.min_silhouette_iou,
        max_depth_error_mm=args.max_depth_error_mm)


def process_frame(args, frame_dir, rgb, depth, background, K, segmenter,
                  estimator, stamp, prior=None, expected_up_camera=None):
    """Save one synchronized frame and its complete visual decision."""
    rgb_bgr = cv2.cvtColor(rgb, cv2.COLOR_RGB2BGR)
    plane_fit = None
    if background is None:
        point, up, plane_fit = fit_dominant_support_plane(
            depth, K, args.support_roi or args.roi,
            expected_up=expected_up_camera)
        background = depth_of_plane(depth.shape, K, point, up)
        cv2.imwrite(str(frame_dir / "generated_support_depth.tiff"), background)
    components = foreground_components(background, depth, args.roi,
                                       min_height=args.min_delta_mm / 1000,
                                       max_height=None, min_pixels=args.min_pixels)
    component_items = [{"mask": mask, "bbox": mask_bbox(mask),
                        "confidence": None, "area_pixels": int(mask.sum())}
                       for mask in components]
    save_results(component_items, rgb_bgr, frame_dir / "foreground_components")
    foreground = (np.logical_or.reduce(components) if components else
                  np.zeros(depth.shape, dtype=bool))
    cv2.imwrite(str(frame_dir / "foreground.png"), foreground.astype(np.uint8)*255)
    summary = {"rgb": str(frame_dir / "rgb.png"),
               "depth": str(frame_dir / "depth.png"),
               "background_depth": args.background_depth or "generated_support_depth.tiff",
               "support_plane_fit": plane_fit,
               "roi": args.roi, "component_count": len(components),
               "color_stamp": stamp}
    if not components:
        summary["status"] = "no_depth_foreground"
        return summary, None
    result = run_auto_target(auto_args(args, frame_dir), rgb_bgr, depth, background,
                             components, foreground, frame_dir, summary,
                             K=K, segmenter=segmenter, estimator=estimator,
                             prior_pose=None if prior is None else prior["pose"],
                             prior_center_camera_m=None if prior is None else
                             prior["candidate_center_camera_m"])
    if args.segment_only:
        result["status"] = "segmented"
        return result, None
    pose = np.asarray(result["selected"]["pose_object_to_camera"], dtype=np.float64)
    selected_raw = cv2.imread(str(frame_dir / result["selected"]["mask"]),
                              cv2.IMREAD_GRAYSCALE)
    if selected_raw is None:
        raise ValueError("Selected SAM2 mask was not saved")
    selected_mask = selected_raw > 0
    supporting_boxes = [neighbor["index"] for neighbor in
                        result["selected"]["nearby_detected_boxes"]
                        if neighbor["direction"] == "below" and
                        neighbor["stack_relation"]]
    from visual_grasp_analysis import analyze_frame
    analysis = analyze_frame(frame_dir / "grasp", rgb, depth, selected_mask, K,
                             pose, args.mesh, args.box_id, args.boxes_yaml,
                             args.min_pose_coverage, args.max_depth_error_mm,
                             supporting_box_indices=supporting_boxes,
                             support_up=result["selection"]["support_plane"]["up_camera"])
    plan = json.loads((frame_dir / "grasp/grasp_plan.json").read_text())
    result["grasp_analysis"] = {"status": analysis["status"],
                                "summary": "grasp/summary.json",
                                "plan": "grasp/grasp_plan.json"}
    result["status"] = "visual_pose_valid"
    result["grasp_decision_status"] = plan["status"]
    result["grasp_geometry_valid"] = plan["status"] == "valid"
    result["pose_publishable"] = True
    result["grasp_ready"] = False
    result["grasp_ready_reason"] = (plan["status"] if plan["status"] != "valid" else
                                    "hand_contact_and_neighbor_clearance_unverified")
    return result, pose


def main():
    args = parse_args()
    configure_ros_address()
    os.environ.setdefault("ROS_LOG_DIR", "/tmp/box_sam2_ros_logs")
    Path(os.environ["ROS_LOG_DIR"]).mkdir(parents=True, exist_ok=True)
    import message_filters
    import rospy
    from sensor_msgs.msg import CameraInfo, Image
    from geometry_msgs.msg import PoseStamped
    from std_msgs.msg import Bool

    if args.capture_only:
        background = segmenter = estimator = None
    else:
        if args.background_depth:
            raw = cv2.imread(args.background_depth, cv2.IMREAD_UNCHANGED)
            if raw is None or raw.ndim != 2:
                raise ValueError(f"Cannot read background depth: {args.background_depth}")
            background = raw.astype(np.float32) * (
                args.depth_scale if args.depth_scale is not None else
                0.001 if raw.dtype == np.uint16 else 1.0)
        else:
            background = None
        segmenter = BoxSegmenter(args.segment_config)
        estimator = None if args.segment_only else create_estimator(args.mesh)

    rospy.init_node("box_sam2_foundationpose", anonymous=True, disable_signals=True)
    tf_lock = threading.Lock()
    latest_tf = {}
    head_camera = np.asarray(json.loads(Path("/work/config/cam2head.json").read_text())
                             ["T_head_camera"], dtype=np.float64)

    def on_tf(message):
        with tf_lock:
            for item in tf_items(message._buff):
                latest_tf[item["child"]] = item

    tf_sub = rospy.Subscriber("/tf", rospy.AnyMsg, on_tf, queue_size=10)
    info = rospy.wait_for_message(args.camera_info_topic, CameraInfo, timeout=15)
    info_lock = threading.Lock()
    latest_info = [info]

    def on_info(message):
        with info_lock:
            latest_info[0] = message

    info_sub = rospy.Subscriber(args.camera_info_topic, CameraInfo, on_info, queue_size=1)
    color_sub = message_filters.Subscriber(args.color_topic, Image, queue_size=2, buff_size=2**24)
    depth_sub = message_filters.Subscriber(args.depth_topic, Image, queue_size=2, buff_size=2**24)
    frames = Queue(maxsize=1)

    def on_frame(color, depth):
        try:
            frames.put_nowait((color, depth))
        except Full:
            try:
                frames.get_nowait()
            except Empty:
                pass
            frames.put_nowait((color, depth))

    sync = message_filters.ApproximateTimeSynchronizer(
        [color_sub, depth_sub], queue_size=10, slop=args.sync_slop)
    sync.registerCallback(on_frame)
    publisher = (rospy.Publisher(args.pose_topic, PoseStamped, queue_size=1)
                 if args.publish_pose else None)
    candidate_publisher = (rospy.Publisher(args.candidate_topic, Bool, queue_size=1)
                           if args.publish_pose else None)
    print(f"SAM2 visual node ready: ROI={args.roi} background={args.background_depth} "
          f"box={args.box_id} publish_pose={args.publish_pose}", flush=True)
    processed = 0
    last_visual = None
    while not rospy.is_shutdown():
        try:
            color_msg, depth_msg = frames.get(timeout=1)
        except Empty:
            continue
        stamp = color_msg.header.stamp.to_sec()
        directory = None
        try:
            rgb = rgb_from_message(color_msg)
            raw_depth, depth, scale = depth_from_message(depth_msg, args.depth_scale)
            if depth.shape != rgb.shape[:2] or (background is not None and background.shape != depth.shape):
                raise ValueError("RGB, depth, and saved background dimensions differ")
            with info_lock:
                K = camera_matrix(latest_info[0], rgb.shape)
            if args.capture_only:
                directory = Path(args.capture_dir)
            else:
                directory = Path(args.output_dir) / f"frame_{stamp:.6f}".replace(".", "_")
            save_capture(directory, rgb, raw_depth, K, scale, color_msg,
                         depth_msg, args.color_topic, args.depth_topic)
            if args.capture_only:
                print(f"Saved RGB-D capture: {directory}", flush=True)
            else:
                prior = (last_visual if last_visual is not None and
                         0 < stamp-last_visual["stamp"] <= 15.0 else None)
                with tf_lock:
                    head_transforms = list(latest_tf.values())
                expected_up = camera_up_from_transforms(
                    head_transforms, stamp, head_camera)
                result, pose = process_frame(args, directory, rgb, depth, background,
                                             K, segmenter, estimator, stamp,
                                             prior=prior,
                                             expected_up_camera=expected_up)
                if result.get("pose_publishable"):
                    selected_index = result["selected"]["candidate_index"]
                    candidate = next(item for item in result["selection"]["candidates"]
                                     if item["index"] == selected_index)
                    last_visual = {"pose": pose.tolist(),
                                   "candidate_center_camera_m": candidate["center_camera_m"],
                                   "stamp": stamp}
                elif result["status"] == "no_depth_foreground":
                    last_visual = None
                result["published_pose"] = bool(publisher and result.get("pose_publishable"))
                (directory / "summary.json").write_text(json.dumps(result, indent=2) + "\n")
                if candidate_publisher:
                    candidate_publisher.publish(Bool(data=result.get("pose_publishable", False)))
                if result["published_pose"]:
                    publish_pose(publisher, pose, color_msg.header)
                print(json.dumps({"status": result["status"],
                                  "grasp_decision_status": result.get("grasp_decision_status"),
                                  "output_dir": str(directory),
                                  "selected": result.get("selected", {}).get("candidate_index"),
                                  "published_pose": result["published_pose"]}), flush=True)
        except Exception as exc:
            if candidate_publisher:
                candidate_publisher.publish(Bool(data=False))
            rospy.logerr(f"SAM2 frame failed: {exc}")
            if not args.capture_only and directory is not None:
                error = {"status": "failed", "error": str(exc), "color_stamp": stamp}
                (directory / "error.json").write_text(json.dumps(error, indent=2) + "\n")
                summary_path = directory / "summary.json"
                summary = json.loads(summary_path.read_text()) if summary_path.exists() else {}
                summary.setdefault("status", "failed")
                summary["error"] = str(exc)
                summary_path.write_text(json.dumps(summary, indent=2) + "\n")
        processed += 1
        if args.max_frames and processed >= args.max_frames:
            break
    info_sub.unregister()
    color_sub.unregister()
    depth_sub.unregister()


if __name__ == "__main__":
    main()
