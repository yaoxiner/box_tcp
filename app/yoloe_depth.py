"""Find one box with YOLOE masks and depth difference, then run FoundationPose.

This path does not load or call SAM2. The fixed-camera background depth is used
to reject YOLOE masks that do not cover a newly placed foreground object.
"""

import argparse
import json
from pathlib import Path

import cv2
import numpy as np

from depth_segment import read_depth
from evaluate_pose import crop_pose_overlay, draw_pose_overlay, evaluate, obj_vertices
from infer import create_estimator, foreground_components, intrinsics, resize_inputs
from segment import BoxSegmenter, parse_bbox, save_results
from target_policy import (adjacency, rank_candidates, measured_candidates,
                           nearby_changed_depth, support_plane)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rgb", required=True)
    parser.add_argument("--depth", required=True)
    parser.add_argument("--background-depth", required=True,
                        help="Empty scene depth from the same fixed camera")
    parser.add_argument("--intrinsics", required=True)
    parser.add_argument("--roi", type=parse_bbox, required=True)
    parser.add_argument("--support-roi", type=parse_bbox,
                        help="Optional empty-scene patch on the preferred desk/shelf layer; default: fit near ROI center")
    parser.add_argument("--base-head-tf", help="Optional JSON with synchronized T_base_head for robot-base XY distance")
    parser.add_argument("--cam2head", default="/work/config/cam2head.json",
                        help="Camera-to-head calibration used with --base-head-tf")
    parser.add_argument("--max-tf-age-s", type=float, default=0.5,
                        help="Maximum timestamp difference between RGB and supplied head TF")
    parser.add_argument("--segment-config", default="/work/models/segmentation.json")
    parser.add_argument("--no-self-prompt", action="store_true",
                        help="Disable a second YOLOE visual prompt from the first detected box")
    parser.add_argument("--mesh", default="/opt/models/box_085x037x062_meters.obj")
    parser.add_argument("--depth-scale", type=float, default=0.001)
    parser.add_argument("--min-delta-mm", type=float, default=12.0)
    parser.add_argument("--min-foreground-fraction", type=float, default=0.5,
                        help="Required fraction of a YOLOE mask on the new depth foreground")
    parser.add_argument("--min-pose-coverage", type=float, default=0.85,
                        help="Minimum observed mask coverage by projected CAD; provisional")
    parser.add_argument("--max-depth-error-mm", type=float, default=15.0,
                        help="Maximum median CAD/depth absolute error; provisional")
    parser.add_argument("--max-width", type=int, default=640)
    parser.add_argument("--max-height", type=int, default=480)
    parser.add_argument("--output-dir", default="/work/outputs/yoloe_depth_one")
    args = parser.parse_args()
    if args.depth_scale <= 0 or args.min_delta_mm <= 0 or args.max_tf_age_s <= 0:
        parser.error("Depth scale, minimum difference and TF age limit must be positive")
    if not 0 <= args.min_foreground_fraction <= 1:
        parser.error("--min-foreground-fraction must be between zero and one")
    if not 0 <= args.min_pose_coverage <= 1 or args.max_depth_error_mm <= 0:
        parser.error("Pose coverage must be 0..1 and depth error limit must be positive")

    rgb_bgr = cv2.imread(args.rgb, cv2.IMREAD_COLOR)
    if rgb_bgr is None:
        raise ValueError(f"Cannot read RGB: {args.rgb}")
    depth = read_depth(args.depth, args.depth_scale)
    background = read_depth(args.background_depth, args.depth_scale)
    if rgb_bgr.shape[:2] != depth.shape or depth.shape != background.shape:
        raise ValueError("RGB, depth and background depth resolutions must match")
    K = intrinsics(args.intrinsics)
    output_dir = Path(args.output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)

    components = foreground_components(background, depth, args.roi,
                                       min_height=args.min_delta_mm / 1000,
                                       max_height=None)
    if not components:
        raise ValueError("No changed depth foreground inside the ROI")
    foreground = np.logical_or.reduce(components)
    cv2.imwrite(str(output_dir / "foreground.png"), foreground.astype(np.uint8) * 255)
    plane_point, up, plane_info = support_plane(background, K, args.roi, args.support_roi)
    camera_to_base = None
    if args.base_head_tf:
        tf_data = json.loads(Path(args.base_head_tf).read_text())
        metadata_path = Path(args.rgb).parent / "metadata.json"
        if "timestamp" not in tf_data or not metadata_path.is_file():
            raise ValueError("Robot-distance ranking needs timestamped TF and RGB metadata")
        frame_stamp = json.loads(metadata_path.read_text())["color_stamp"]
        if abs(float(tf_data["timestamp"]) - float(frame_stamp)) > args.max_tf_age_s:
            raise ValueError("Head TF is too far from the RGB frame timestamp")
        base_head = np.asarray(tf_data["T_base_head"],
                               dtype=np.float64)
        head_camera = np.asarray(json.loads(Path(args.cam2head).read_text())["T_head_camera"],
                                 dtype=np.float64)
        if base_head.shape != (4, 4) or head_camera.shape != (4, 4):
            raise ValueError("Camera and head transforms must be 4x4")
        camera_to_base = base_head @ head_camera

    # YOLOE's own segmentation masks, without SAM2 refinement.
    segmenter = BoxSegmenter(args.segment_config)
    segmenter.config["roi"] = list(args.roi)
    candidates = segmenter.predict(rgb_bgr, refine_with_sam=False)
    initial_count = len(candidates)
    if candidates and len(candidates) <= 2 and not args.no_self_prompt and segmenter.mode == "visual_prompt":
        seed = max(candidates, key=lambda item: (item["confidence"] or 0) *
                   np.count_nonzero(item["mask"] & foreground) / item["area_pixels"])
        seed_area = seed["area_pixels"]
        for proposed in segmenter.predict_self_prompt(rgb_bgr, seed["bbox"]):
            if not 0.5 * seed_area <= proposed["area_pixels"] <= 1.5 * seed_area:
                continue
            duplicate = next((i for i, old in enumerate(candidates)
                              if np.count_nonzero(old["mask"] & proposed["mask"]) /
                              max(1, np.count_nonzero(old["mask"] | proposed["mask"])) > 0.6), None)
            if duplicate is None:
                candidates.append(proposed)
            elif (proposed["confidence"] or 0) > (candidates[duplicate]["confidence"] or 0):
                candidates[duplicate] = proposed
    records = measured_candidates(candidates, depth, K, foreground, args.roi,
                                  plane_point, up, camera_to_base)
    if not records:
        (output_dir / "candidates.json").write_text(json.dumps(records, indent=2) + "\n")
        raise ValueError("YOLOE found no box with valid aligned depth")
    neighbors, edges = adjacency(records, candidates, up)
    ranked, groups, selection_reason = rank_candidates(
        records, edges, args.roi, neighbors=neighbors,
        min_foreground_fraction=args.min_foreground_fraction)
    rgb = cv2.cvtColor(rgb_bgr, cv2.COLOR_BGR2RGB)
    vertices = obj_vertices(args.mesh)
    estimator = create_estimator(args.mesh)
    checks = []
    chosen = pose = metrics = chosen_preview = None
    for candidate in ranked:
        candidate_mask = candidates[candidate["index"]]["mask"]
        small_rgb, small_depth, small_mask, small_K = resize_inputs(
            rgb, depth, candidate_mask, K, args.max_width, args.max_height)
        candidate_pose = np.asarray(estimator.register(
            K=small_K, rgb=small_rgb, depth=small_depth,
            ob_mask=small_mask, iteration=5))
        candidate_result = {"frame": "camera", "pose_object_to_camera": candidate_pose.tolist(),
                            "translation_m": candidate_pose[:3, 3].tolist(), "mesh": args.mesh}
        pose_name = f"candidate_pose_{candidate['index']:02d}.json"
        (output_dir / pose_name).write_text(json.dumps(candidate_result, indent=2) + "\n")
        try:
            candidate_metrics, _, _ = evaluate(
                vertices, candidate_pose, K, candidate_mask, depth)
            passed = (candidate_metrics["observed_mask_coverage"] >= args.min_pose_coverage
                      and candidate_metrics.get("depth_median_absolute_error_mm", float("inf"))
                      <= args.max_depth_error_mm)
            preview = draw_pose_overlay(rgb_bgr, candidate_mask, vertices,
                                        candidate_pose, K, candidate_metrics,
                                        candidate["index"], passed)
            overlay_name = f"candidate_pose_{candidate['index']:02d}_overlay.png"
            cv2.imwrite(str(output_dir / overlay_name), preview)
            crop_name = f"candidate_pose_{candidate['index']:02d}_crop.png"
            cv2.imwrite(str(output_dir / crop_name), crop_pose_overlay(
                preview, candidate["bbox"], candidate_pose, candidate_metrics))
            checks.append({"index": candidate["index"], "pose": pose_name,
                           "overlay": overlay_name, "crop": crop_name,
                           "accepted": passed,
                           "metrics": candidate_metrics})
        except ValueError as exc:
            passed = False
            checks.append({"index": candidate["index"], "pose": pose_name,
                           "accepted": False, "error": str(exc)})
        if passed:
            chosen, pose, metrics, chosen_preview = (
                candidate, candidate_pose, candidate_metrics, preview)
            break
    if chosen is None:
        (output_dir / "candidate_checks.json").write_text(json.dumps(checks, indent=2) + "\n")
        raise ValueError("All YOLOE candidates failed provisional CAD coverage/depth checks")
    selected_neighbors = neighbors[chosen["index"]]
    directions = {key: [item["index"] for item in selected_neighbors
                        if item["direction"] == key]
                  for key in ("left", "right", "front", "back", "above", "below")}
    mask = candidates[chosen["index"]]["mask"]
    depth_neighbors = nearby_changed_depth(mask, foreground, depth, K, plane_point, up)
    save_results([candidates[chosen["index"]]], rgb_bgr, output_dir)
    pose_result = {"frame": "camera", "pose_object_to_camera": pose.tolist(),
                   "translation_m": pose[:3, 3].tolist(), "mesh": args.mesh}
    (output_dir / "pose.json").write_text(json.dumps(pose_result, indent=2) + "\n")
    cv2.imwrite(str(output_dir / "pose_overlay.png"), chosen_preview)
    cv2.imwrite(str(output_dir / "pose_crop.png"), crop_pose_overlay(
        chosen_preview, chosen["bbox"], pose, metrics))
    summary = {"method": "yoloe_direct_mask_plus_depth_foreground",
               "uses_sam2": False, "initial_candidate_count": initial_count,
               "candidate_count": len(records),
               "ranked_candidate_indices": [item["index"] for item in ranked],
               "pose_acceptance": {"min_mask_coverage": args.min_pose_coverage,
                                   "max_depth_error_mm": args.max_depth_error_mm,
                                   "calibrated_for_grasp": False},
               "candidate_checks": checks,
               "support_plane": plane_info,
               "distance_basis": chosen["distance_basis"],
               "selection_reason": selection_reason,
               "stack_groups": groups,
               "candidates": records, "selected": chosen,
               "selected_adjacency": {
                   "nearby_detected_boxes": selected_neighbors,
                   "directions": directions,
                   "changed_depth_by_image_side": depth_neighbors,
                   "scope": "detected boxes use camera/table axes; changed-depth strips use image sides; absence does not prove robot-hand clearance"},
               "mask": "mask_00.png", "pose": "pose.json",
               "pose_overlay": "pose_overlay.png",
               "pose_crop": "pose_crop.png",
               "pose_object_to_camera": pose.tolist(),
               "translation_m": pose[:3, 3].tolist(),
               "pose_check": metrics}
    (output_dir / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
