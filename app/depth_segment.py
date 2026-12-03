"""Training-free box foreground from aligned depth background subtraction."""

import argparse
import json
from pathlib import Path
import shutil

import cv2
import numpy as np

from infer import create_estimator, foreground_components, intrinsics, resize_inputs
from evaluate_pose import crop_pose_overlay, draw_pose_overlay, evaluate, obj_vertices
from segment import BoxSegmenter, parse_bbox, save_results
from target_policy import (adjacency, measured_candidates, nearby_changed_depth,
                           rank_candidates, support_plane)


def read_depth(path, scale):
    depth = cv2.imread(str(path), cv2.IMREAD_UNCHANGED)
    if depth is None or depth.ndim != 2:
        raise ValueError(f"Cannot read a single-channel depth image: {path}")
    return depth.astype(np.float32) * scale


def mask_bbox(mask):
    ys, xs = np.where(mask)
    return [int(xs.min()), int(ys.min()), int(xs.max() + 1), int(ys.max() + 1)]


def interior_points(components, max_points=10, min_radius=7.0, separation_pixels=32):
    """Spread point prompts across depth components, including merged box groups."""
    batches = []
    for component in components:
        distance = cv2.distanceTransform(component.astype(np.uint8), cv2.DIST_L2, 5)
        points = []
        while len(points) < max_points:
            _, radius, _, (x, y) = cv2.minMaxLoc(distance)
            if radius < min_radius:
                break
            points.append((int(x), int(y), float(radius)))
            cv2.circle(distance, (x, y), separation_pixels, 0, -1)
        batches.append(points)
    interleaved = []
    for offset in range(max((len(batch) for batch in batches), default=0)):
        interleaved.extend(batch[offset] for batch in batches if offset < len(batch))
        if len(interleaved) >= max_points:
            break
    return interleaved[:max_points]


def height_layer_points(foreground, depth, K, plane_point, up, mesh_vertices,
                        max_points=6):
    """Seed exposed upper boxes before wide lower foreground regions."""
    ys, xs = np.where(foreground & np.isfinite(depth) & (depth > 0.1))
    if len(xs) < 100:
        return []
    z = depth[ys, xs]
    points = np.stack(((xs - K[0, 2]) * z / K[0, 0],
                       (ys - K[1, 2]) * z / K[1, 1], z), axis=1)
    heights = (points - plane_point) @ up
    box_size = float(np.max(np.ptp(mesh_vertices, axis=0)))
    if np.percentile(heights, 99) < 1.35 * box_size:
        return []
    result = []
    for multiplier in (2.5, 1.5, 0.75):
        layer = np.zeros(foreground.shape, dtype=np.uint8)
        high = heights > multiplier * box_size
        layer[ys[high], xs[high]] = 1
        layer = cv2.morphologyEx(layer, cv2.MORPH_OPEN, np.ones((3, 3), np.uint8))
        count, labels, stats, _ = cv2.connectedComponentsWithStats(layer, 8)
        regions = [labels == i for i in range(1, count)
                   if stats[i, cv2.CC_STAT_AREA] >= 100]
        for point in interior_points(regions, max_points=2, min_radius=5,
                                     separation_pixels=28):
            if all(np.hypot(point[0]-old[0], point[1]-old[1]) >= 25
                   for old in result):
                result.append(point)
            if len(result) >= max_points:
                return result
    return result


def run_auto_target(args, rgb_bgr, depth, background, components, foreground,
                    output_dir, summary, K=None, segmenter=None, estimator=None,
                    prior_pose=None, prior_center_camera_m=None):
    """Select a SAM2 box front row first, then highest within that row."""
    if not components:
        raise ValueError("No depth foreground candidate found")
    if K is None:
        intrinsics_path = args.intrinsics or str(Path(args.rgb).parent / "K.json")
        K = intrinsics(intrinsics_path)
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
        base_head = np.asarray(tf_data["T_base_head"], dtype=np.float64)
        head_camera = np.asarray(json.loads(Path(args.cam2head).read_text())["T_head_camera"],
                                 dtype=np.float64)
        if base_head.shape != (4, 4) or head_camera.shape != (4, 4):
            raise ValueError("Camera and head transforms must be 4x4")
        camera_to_base = base_head @ head_camera

    mesh_vertices = obj_vertices(args.mesh)
    top_points = height_layer_points(foreground, depth, K, plane_point, up,
                                     mesh_vertices, max_points=max(2, args.max_auto_prompts//2))
    base_points = interior_points(components, max_points=args.max_auto_prompts)
    points = list(top_points)
    for point in base_points:
        if all(np.hypot(point[0]-old[0], point[1]-old[1]) >= 25 for old in points):
            points.append(point)
        if len(points) >= args.max_auto_prompts:
            break
    if segmenter is None:
        segmenter = BoxSegmenter(args.segment_config)
    candidates, candidate_points, prompt_attempts = [], [], []
    for x, y, radius in points:
        item = segmenter.segment_point(rgb_bgr, x, y)
        if item is None:
            prompt_attempts.append({"point": [x, y], "status": "no_sam_mask"})
            continue
        overlap = float(np.count_nonzero(item["mask"] & foreground) / item["area_pixels"])
        attempt = {"point": [x, y], "radius_pixels": radius,
                   "bbox": item["bbox"], "area_pixels": item["area_pixels"],
                   "depth_foreground_overlap": overlap}
        if overlap < args.min_foreground_fraction:
            attempt["status"] = "low_depth_overlap"
            prompt_attempts.append(attempt)
            continue
        duplicate = next((i for i, old in enumerate(candidates)
                          if np.count_nonzero(old["mask"] & item["mask"]) /
                          max(1, np.count_nonzero(old["mask"] | item["mask"])) > 0.8), None)
        prompt = {"point": [x, y], "radius_pixels": radius,
                  "depth_foreground_overlap": overlap}
        if duplicate is None:
            candidates.append(item)
            candidate_points.append(prompt)
            attempt["status"] = "new_candidate"
        elif (overlap > candidate_points[duplicate]["depth_foreground_overlap"] + 0.02 and
              item["area_pixels"] < 1.15 * candidates[duplicate]["area_pixels"]):
            candidates[duplicate] = item
            candidate_points[duplicate] = prompt
            attempt["status"] = f"replaced_candidate_{duplicate}"
        else:
            attempt["status"] = f"duplicate_candidate_{duplicate}"
        prompt_attempts.append(attempt)
    # Depth on glossy or pale packaging may leave only a few fragments. For
    # top-grasp CAD checking, expand those fragments to a CAD-scale image box
    # and let SAM2 recover the full visible object. The seed must still lie in
    # the mask; the later CAD silhouette check decides whether it is a box.
    if getattr(args, "min_silhouette_iou", 0.0) > 0:
        for component in components[:max(1, args.max_auto_prompts//2)]:
            if any(np.count_nonzero(old["mask"] & component) /
                   max(1, np.count_nonzero(component)) > 0.6
                   for old in candidates):
                continue
            x0, y0, x1, y1 = mask_bbox(component)
            if y1 >= args.roi[3]:
                continue  # incomplete foreground at the lower search boundary
            component_depth = depth[component & np.isfinite(depth) & (depth > 0.1)]
            if not len(component_depth):
                continue
            span_px = (max(K[0, 0], K[1, 1]) *
                       float(np.max(np.ptp(mesh_vertices, axis=0))) /
                       float(np.median(component_depth)))
            long_px = float(np.clip(1.2 * span_px, 60, 240))
            short_px = float(np.clip(0.65 * long_px, 50, 170))
            horizontal = x1-x0 >= y1-y0
            width, height = ((long_px, short_px) if horizontal else
                             (short_px, long_px))
            cx, cy = (x0+x1)/2, (y0+y1)/2
            shifts = ((0.25*width, 0.15*height),
                      (-0.25*width, 0.15*height)) if horizontal else (
                      (0.15*width, 0.25*height),
                      (0.15*width, -0.25*height))
            for dx, dy in shifts:
                bx, by = cx+dx, cy+dy
                bbox = [max(0, round(bx-width/2)), max(0, round(by-height/2)),
                        min(rgb_bgr.shape[1], round(bx+width/2)),
                        min(rgb_bgr.shape[0], round(by+height/2))]
                if bbox[2]-bbox[0] < 20 or bbox[3]-bbox[1] < 20:
                    continue
                for item in segmenter.segment_bboxes(rgb_bgr, [bbox]):
                    seed_coverage = float(np.count_nonzero(item["mask"] & component) /
                                          max(1, np.count_nonzero(component)))
                    overlap = float(np.count_nonzero(item["mask"] & foreground) /
                                    max(1, item["area_pixels"]))
                    attempt = {"cad_scale_bbox_prompt": bbox,
                               "seed_coverage": seed_coverage,
                               "depth_foreground_overlap": overlap}
                    if seed_coverage < 0.5:
                        attempt["status"] = "missed_depth_seed"
                    elif any(np.count_nonzero(old["mask"] & item["mask"]) /
                             max(1, np.count_nonzero(old["mask"] | item["mask"])) > 0.8
                             for old in candidates):
                        attempt["status"] = "duplicate_candidate"
                    else:
                        item["seed_coverage"] = seed_coverage
                        candidates.append(item)
                        candidate_points.append({"point": [round(cx), round(cy)],
                                                 "radius_pixels": 0,
                                                 "depth_foreground_overlap": overlap,
                                                 "source": "cad_scale_bbox_sam2"})
                        attempt["status"] = "new_candidate"
                    prompt_attempts.append(attempt)
    # A pale box against a pale table can make SAM2's point prompt expand to
    # the table. Re-prompt each uncovered depth component with its tight box.
    for component in components:
        if any(np.count_nonzero(old["mask"] & component) / max(1, np.count_nonzero(component))
               > 0.6 for old in candidates):
            continue
        x0, y0, x1, y1 = mask_bbox(component)
        pad = 6
        bbox = [max(0, x0-pad), max(0, y0-pad),
                min(rgb_bgr.shape[1], x1+pad), min(rgb_bgr.shape[0], y1+pad)]
        proposals = segmenter.segment_bboxes(rgb_bgr, [bbox])
        for item in proposals:
            overlap = float(np.count_nonzero(item["mask"] & foreground) /
                            max(1, item["area_pixels"]))
            attempt = {"bbox_prompt": bbox, "bbox": item["bbox"],
                       "area_pixels": item["area_pixels"],
                       "depth_foreground_overlap": overlap}
            if overlap < args.min_foreground_fraction:
                attempt["status"] = "low_depth_overlap"
            elif any(np.count_nonzero(old["mask"] & item["mask"]) /
                     max(1, np.count_nonzero(old["mask"] | item["mask"])) > 0.8
                     for old in candidates):
                attempt["status"] = "duplicate_candidate"
            else:
                candidates.append(item)
                candidate_points.append({"point": [(x0+x1)//2, (y0+y1)//2],
                                         "radius_pixels": 0,
                                         "depth_foreground_overlap": overlap,
                                         "source": "depth_bbox_sam2"})
                attempt["status"] = "new_candidate"
            prompt_attempts.append(attempt)
    if not candidates:
        raise ValueError("SAM2 found no distinct box candidate in the depth foreground")
    save_results(candidates, rgb_bgr, output_dir / "candidates")
    records = measured_candidates(candidates, depth, K, foreground, args.roi,
                                  plane_point, up, camera_to_base)
    neighbors, edges = adjacency(records, candidates, up)
    ranked, groups, selection_reason = rank_candidates(
        records, edges, args.roi, neighbors=neighbors,
        min_foreground_fraction=args.min_foreground_fraction,
        front_rows_first=True,
        front_row_tolerance_m=args.front_row_tolerance_m)
    summary["selection"] = {"method": "multi_depth_points_sam2_shared_grasp_policy",
                            "support_plane": plane_info,
                            "height_layer_seed_count": len(top_points),
                            "candidate_count": len(records),
                            "candidate_points": candidate_points,
                            "prompt_attempts": prompt_attempts,
                            "candidates": records,
                            "stack_groups": groups,
                            "ranked_candidate_indices": [item["index"] for item in ranked],
                            "reason": selection_reason,
                            "front_row_tolerance_m": args.front_row_tolerance_m,
                            "front_distance_basis": ranked[0]["front_distance_basis"],
                            "distance_basis": ranked[0]["distance_basis"]}

    rgb = cv2.cvtColor(rgb_bgr, cv2.COLOR_BGR2RGB)
    vertices = obj_vertices(args.mesh) if args.estimate_pose else None
    if args.estimate_pose and estimator is None:
        estimator = create_estimator(args.mesh)
    checks = []
    chosen = pose = metrics = preview = pose_source = None
    for candidate in ranked:
        mask = candidates[candidate["index"]]["mask"]
        if not args.estimate_pose:
            chosen = candidate
            break
        hypotheses = []
        if prior_pose is not None and prior_center_camera_m is not None:
            drift = np.linalg.norm(np.asarray(candidate["center_camera_m"]) -
                                   np.asarray(prior_center_camera_m))
            if drift <= 0.006:
                hypotheses.append(("validated_previous_pose", np.asarray(prior_pose)))
        hypotheses.append(("foundationpose_register", None))
        for source, supplied_pose in hypotheses:
            if supplied_pose is None:
                small_rgb, small_depth, small_mask, small_K = resize_inputs(
                    rgb, depth, mask, K, args.max_width, args.max_height)
                candidate_pose = np.asarray(estimator.register(
                    K=small_K, rgb=small_rgb, depth=small_depth,
                    ob_mask=small_mask, iteration=5))
            else:
                candidate_pose = supplied_pose
            stem = f"candidate_pose_{candidate['index']:02d}_{source}"
            pose_name = f"{stem}.json"
            pose_result = {"frame": "camera", "pose_object_to_camera": candidate_pose.tolist(),
                           "translation_m": candidate_pose[:3, 3].tolist(),
                           "mesh": args.mesh, "pose_source": source}
            (output_dir / pose_name).write_text(json.dumps(pose_result, indent=2) + "\n")
            try:
                candidate_metrics, predicted, _ = evaluate(vertices, candidate_pose, K, mask, depth)
                passed = (candidate_metrics["observed_mask_coverage"] >= args.min_pose_coverage
                          and candidate_metrics.get("depth_median_absolute_error_mm", float("inf"))
                          <= args.max_depth_error_mm
                          and candidate_metrics.get("silhouette_iou", 0.0)
                          >= getattr(args, "min_silhouette_iou", 0.0))
                candidate_preview = draw_pose_overlay(
                    rgb_bgr, mask, vertices, candidate_pose, K,
                    candidate_metrics, candidate["index"], passed)
                overlay_name = f"{stem}_overlay.png"
                crop_name = f"{stem}_crop.png"
                cv2.imwrite(str(output_dir / overlay_name), candidate_preview)
                cv2.imwrite(str(output_dir / crop_name), crop_pose_overlay(
                    candidate_preview, candidate["bbox"], candidate_pose, candidate_metrics))
                checks.append({"index": candidate["index"], "source": source,
                               "accepted": passed, "pose": pose_name,
                               "overlay": overlay_name, "crop": crop_name,
                               "metrics": candidate_metrics})
                # If SAM included the tabletop below a box, the CAD projection
                # gives a tighter prompt. Keep the normal pose gates for the
                # refined result; a projected silhouette alone is never a mask.
                if (not passed and source == "foundationpose_register" and
                        getattr(args, "min_silhouette_iou", 0.0) > 0 and
                        candidate_metrics["observed_mask_coverage"] < args.min_pose_coverage and
                        candidate_metrics["silhouette_iou"] >= 0.60 and
                        candidate_metrics.get("depth_median_absolute_error_mm", float("inf"))
                        <= args.max_depth_error_mm):
                    x0, y0, x1, y1 = mask_bbox(predicted)
                    pad = 5
                    prompt_box = [max(0, x0-pad), max(0, y0-pad),
                                  min(mask.shape[1], x1+pad),
                                  min(mask.shape[0], y1+pad)]
                    for refined in segmenter.segment_bboxes(rgb_bgr, [prompt_box]):
                        refined_mask = refined["mask"]
                        old_overlap = (np.count_nonzero(refined_mask & mask) /
                                       max(1, np.count_nonzero(refined_mask)))
                        if old_overlap < 0.75:
                            continue
                        small_rgb, small_depth, small_mask, small_K = resize_inputs(
                            rgb, depth, refined_mask, K, args.max_width, args.max_height)
                        refined_pose = np.asarray(estimator.register(
                            K=small_K, rgb=small_rgb, depth=small_depth,
                            ob_mask=small_mask, iteration=5))
                        refined_metrics, _, _ = evaluate(
                            vertices, refined_pose, K, refined_mask, depth)
                        refined_passed = (
                            refined_metrics["observed_mask_coverage"] >= args.min_pose_coverage
                            and refined_metrics.get("depth_median_absolute_error_mm", float("inf"))
                            <= args.max_depth_error_mm
                            and refined_metrics["silhouette_iou"]
                            >= getattr(args, "min_silhouette_iou", 0.0))
                        refined_stem = f"candidate_pose_{candidate['index']:02d}_cad_prompt"
                        refined_pose_name = f"{refined_stem}.json"
                        (output_dir / refined_pose_name).write_text(json.dumps({
                            "frame": "camera", "pose_object_to_camera": refined_pose.tolist(),
                            "translation_m": refined_pose[:3, 3].tolist(),
                            "mesh": args.mesh, "pose_source": "cad_prompt"}, indent=2) + "\n")
                        refined_preview = draw_pose_overlay(
                            rgb_bgr, refined_mask, vertices, refined_pose, K,
                            refined_metrics, candidate["index"], refined_passed)
                        refined_overlay = f"{refined_stem}_overlay.png"
                        refined_crop = f"{refined_stem}_crop.png"
                        cv2.imwrite(str(output_dir / refined_overlay), refined_preview)
                        cv2.imwrite(str(output_dir / refined_crop), crop_pose_overlay(
                            refined_preview, refined["bbox"], refined_pose, refined_metrics))
                        checks.append({"index": candidate["index"], "source": "cad_prompt",
                                       "prompt_bbox": prompt_box, "accepted": refined_passed,
                                       "pose": refined_pose_name, "overlay": refined_overlay,
                                       "crop": refined_crop, "metrics": refined_metrics})
                        if refined_passed:
                            candidates[candidate["index"]] = refined
                            candidate["bbox"] = refined["bbox"]
                            chosen, pose, metrics, preview, pose_source = (
                                candidate, refined_pose, refined_metrics,
                                refined_preview, "cad_prompt")
                            break
                    if chosen is not None:
                        break
            except ValueError as exc:
                passed = False
                checks.append({"index": candidate["index"], "source": source,
                               "accepted": False, "pose": pose_name,
                               "error": str(exc)})
            if passed:
                chosen, pose, metrics, preview, pose_source = (
                    candidate, candidate_pose, candidate_metrics,
                    candidate_preview, source)
                break
        if chosen is not None:
            break
    summary["selection"]["candidate_checks"] = checks
    if chosen is None:
        summary["status"] = "pose_unavailable"
        with_metrics = [item for item in checks if "metrics" in item]
        with_depth = [item for item in with_metrics
                      if item["metrics"].get("depth_median_absolute_error_mm", float("inf"))
                      <= args.max_depth_error_mm]
        pool = with_depth or with_metrics
        if pool:
            best = max(pool, key=lambda item: item["metrics"]["observed_mask_coverage"])
            for key, name in (("pose", "diagnostic_pose.json"),
                              ("overlay", "diagnostic_pose_overlay.png"),
                              ("crop", "diagnostic_pose_crop.png")):
                shutil.copyfile(output_dir / best[key], output_dir / name)
            summary["diagnostic_pose"] = {
                "status": "rejected_do_not_use_for_grasp",
                "candidate_index": best["index"], "pose_source": best["source"],
                "pose": "diagnostic_pose.json",
                "overlay": "diagnostic_pose_overlay.png",
                "crop": "diagnostic_pose_crop.png",
                "metrics": best["metrics"]}
        (output_dir / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
        raise ValueError("No SAM2 candidate passed CAD checks")
    selected = candidates[chosen["index"]]
    save_results([selected], rgb_bgr, output_dir / "selected")
    selected_neighbors = neighbors[chosen["index"]]
    directions = {key: [item["index"] for item in selected_neighbors
                        if item["direction"] == key]
                  for key in ("left", "right", "front", "back", "above", "below")}
    summary["selected"] = {"candidate_index": chosen["index"],
                           "pose_source": pose_source,
                           "point": candidate_points[chosen["index"]]["point"],
                           "bbox": chosen["bbox"], "mask": "selected/mask_00.png",
                           "distance_basis": chosen["distance_basis"],
                           "nearby_detected_boxes": selected_neighbors,
                           "neighbor_directions": directions,
                           "changed_depth_by_image_side": nearby_changed_depth(
                               selected["mask"], foreground, depth, K, plane_point, up)}
    if args.estimate_pose:
        pose_result = {"frame": "camera", "pose_object_to_camera": pose.tolist(),
                       "translation_m": pose[:3, 3].tolist(), "mesh": args.mesh,
                       "pose_source": pose_source}
        (output_dir / "pose.json").write_text(json.dumps(pose_result, indent=2) + "\n")
        cv2.imwrite(str(output_dir / "pose_overlay.png"), preview)
        cv2.imwrite(str(output_dir / "pose_crop.png"), crop_pose_overlay(
            preview, chosen["bbox"], pose, metrics))
        summary["selected"].update({"pose": "pose.json", "pose_overlay": "pose_overlay.png",
                                    "pose_crop": "pose_crop.png", "pose_object_to_camera": pose.tolist(),
                                    "pose_check": metrics})
    return summary


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rgb", required=True)
    parser.add_argument("--depth", required=True)
    parser.add_argument("--background-depth", required=True,
                        help="Empty table/shelf depth from the same fixed camera pose")
    parser.add_argument("--roi", type=parse_bbox, required=True,
                        help="Work area x0,y0,x1,y1 in original image pixels")
    parser.add_argument("--depth-scale", type=float, default=0.001,
                        help="Raw depth to metres; default 0.001 for RealSense millimetres")
    parser.add_argument("--min-delta-mm", type=float, default=12.0)
    parser.add_argument("--max-delta-mm", type=float,
                        help="Optional upper depth difference limit; unset for shelves/deep objects")
    parser.add_argument("--min-pixels", type=int, default=300)
    parser.add_argument("--target-x", type=int, help="Optional point on one box inside a merged region")
    parser.add_argument("--target-y", type=int)
    parser.add_argument("--auto-target", action="store_true",
                        help="Generate several depth-interior SAM2 candidates and select one by the shared grasp policy")
    parser.add_argument("--max-auto-prompts", type=int, default=10)
    parser.add_argument("--segment-config", default="/work/models/segmentation.json")
    parser.add_argument("--support-roi", type=parse_bbox,
                        help="Optional empty-scene patch on preferred desk/shelf layer; default: work ROI center")
    parser.add_argument("--base-head-tf", help="Optional timestamped T_base_head JSON for robot-base XY distance")
    parser.add_argument("--cam2head", default="/work/config/cam2head.json")
    parser.add_argument("--max-tf-age-s", type=float, default=0.5)
    parser.add_argument("--min-foreground-fraction", type=float, default=0.5)
    parser.add_argument("--front-row-tolerance-m", type=float, default=0.020,
                        help="Difference along the support-plane forward axis for one row (metres)")
    parser.add_argument("--min-pose-coverage", type=float, default=0.85)
    parser.add_argument("--min-silhouette-iou", type=float, default=0.0)
    parser.add_argument("--max-depth-error-mm", type=float, default=15.0)
    parser.add_argument("--estimate-pose", action="store_true",
                        help="Run FoundationPose on the selected single-box mask")
    parser.add_argument("--intrinsics", help="Camera intrinsics, required with --estimate-pose")
    parser.add_argument("--mesh", default="/opt/models/box_085x037x062_meters.obj")
    parser.add_argument("--max-width", type=int, default=640)
    parser.add_argument("--max-height", type=int, default=480)
    parser.add_argument("--output-dir", default="/work/outputs/depth_segmentation")
    args = parser.parse_args()
    if (args.target_x is None) != (args.target_y is None):
        parser.error("--target-x and --target-y must be provided together")
    if args.auto_target and args.target_x is not None:
        parser.error("Choose either --auto-target or --target-x/--target-y")
    if args.estimate_pose and (not args.intrinsics or not (args.auto_target or args.target_x is not None)):
        parser.error("--estimate-pose requires --intrinsics and a selected target")
    if args.depth_scale <= 0 or args.min_delta_mm <= 0 or args.min_pixels < 1:
        parser.error("Depth scale, min-delta-mm and min-pixels must be positive")
    if (args.max_auto_prompts < 1 or args.max_tf_age_s <= 0 or
            args.max_depth_error_mm <= 0 or args.front_row_tolerance_m <= 0):
        parser.error("Prompt count, TF age limit and depth error limit must be positive")
    if not 0 <= args.min_foreground_fraction <= 1 or not 0 <= args.min_pose_coverage <= 1:
        parser.error("Foreground fraction and pose coverage must be between zero and one")
    if args.max_delta_mm is not None and args.max_delta_mm <= args.min_delta_mm:
        parser.error("max-delta-mm must exceed min-delta-mm")

    rgb_bgr = cv2.imread(args.rgb, cv2.IMREAD_COLOR)
    if rgb_bgr is None:
        raise ValueError(f"Cannot read RGB image: {args.rgb}")
    depth = read_depth(args.depth, args.depth_scale)
    background = read_depth(args.background_depth, args.depth_scale)
    if rgb_bgr.shape[:2] != depth.shape or background.shape != depth.shape:
        raise ValueError("RGB, depth and background depth must have the same pixel dimensions")

    components = foreground_components(background, depth, args.roi,
                                       min_height=args.min_delta_mm / 1000,
                                       max_height=(None if args.max_delta_mm is None else
                                                   args.max_delta_mm / 1000),
                                       min_pixels=args.min_pixels)
    instances = [{"mask": mask, "bbox": mask_bbox(mask), "confidence": None,
                  "area_pixels": int(mask.sum())} for mask in components]
    output_dir = Path(args.output_dir)
    records = save_results(instances, rgb_bgr, output_dir)
    union = np.logical_or.reduce(components) if components else np.zeros(depth.shape, dtype=bool)
    cv2.imwrite(str(output_dir / "foreground.png"), union.astype(np.uint8) * 255)
    summary = {"rgb": args.rgb, "depth": args.depth,
               "background_depth": args.background_depth, "roi": args.roi,
               "min_delta_mm": args.min_delta_mm, "max_delta_mm": args.max_delta_mm,
               "component_count": len(records), "components": records}

    if args.auto_target:
        summary = run_auto_target(args, rgb_bgr, depth, background, components,
                                  union, output_dir, summary)
        (output_dir / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
        print(json.dumps({"component_count": len(records),
                          "selection": summary["selection"],
                          "selected": summary["selected"],
                          "output_dir": str(output_dir)}, indent=2))
        return

    if args.target_x is not None:
        point = (args.target_x, args.target_y)
        summary["selection"] = {"method": "manual_point"}
        if not (0 <= point[0] < depth.shape[1] and 0 <= point[1] < depth.shape[0]):
            raise ValueError("Target point lies outside the image")
        if not cv2.dilate(union.astype(np.uint8), np.ones((7, 7), np.uint8))[point[1], point[0]]:
            raise ValueError("Target point is not on the depth foreground")
        selected = BoxSegmenter(args.segment_config).segment_point(rgb_bgr, *point)
        if selected is None:
            raise ValueError("SAM2 returned no target mask for the selected point")
        overlap = float(np.count_nonzero(selected["mask"] & union) / selected["area_pixels"])
        save_results([selected], rgb_bgr, output_dir / "selected")
        summary["selected"] = {"point": point, "bbox": selected["bbox"],
                               "mask": "selected/mask_00.png", "depth_foreground_overlap": overlap}
        if args.estimate_pose:
            K = intrinsics(args.intrinsics)
            rgb = cv2.cvtColor(rgb_bgr, cv2.COLOR_BGR2RGB)
            mask = selected["mask"]
            small_rgb, small_depth, small_mask, small_K = resize_inputs(
                rgb, depth, mask, K, args.max_width, args.max_height)
            estimator = create_estimator(args.mesh)
            pose = np.asarray(estimator.register(K=small_K, rgb=small_rgb,
                                                 depth=small_depth, ob_mask=small_mask,
                                                 iteration=5))
            pose_result = {"frame": "camera", "pose_object_to_camera": pose.tolist(),
                           "translation_m": pose[:3, 3].tolist(), "mesh": args.mesh}
            (output_dir / "pose.json").write_text(json.dumps(pose_result, indent=2) + "\n")
            vertices = obj_vertices(args.mesh)
            metrics, _, _ = evaluate(vertices, pose, K, mask, depth)
            overlay = draw_pose_overlay(rgb_bgr, mask, vertices, pose, K, metrics, 0)
            cv2.imwrite(str(output_dir / "pose_overlay.png"), overlay)
            cv2.imwrite(str(output_dir / "pose_crop.png"), crop_pose_overlay(
                overlay, selected["bbox"], pose, metrics))
            summary["selected"]["pose"] = "pose.json"
            summary["selected"]["pose_overlay"] = "pose_overlay.png"
            summary["selected"]["pose_crop"] = "pose_crop.png"
            summary["selected"]["pose_object_to_camera"] = pose.tolist()
            summary["selected"]["pose_check"] = metrics
    (output_dir / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(json.dumps({"component_count": len(records),
                      "component_bboxes": [item["bbox"] for item in records],
                      "selection": summary.get("selection"),
                      "selected": summary.get("selected"), "output_dir": str(output_dir)}, indent=2))


if __name__ == "__main__":
    main()
