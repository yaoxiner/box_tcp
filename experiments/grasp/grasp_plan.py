"""Classify a box's support face and suggest jaw and approach axes in camera frame."""

import argparse
import json
from pathlib import Path

import cv2
import numpy as np
import yaml

from support_plane import fit_table_plane
from local_support import support_rois_near_mask


BOX_DIMENSIONS_M = np.array([0.085, 0.037, 0.062], dtype=np.float64)
DEFAULT_GRASP_POLICY = {
    "top_min_model_height_m": 0.040,
    "small": {"mode": "model_height_threshold", "contact_face": "large",
              "min_model_height_m": 0.140,
              "short_mode": "top", "tall_mode": "side"},
    "medium": {"mode": "top", "contact_face": "large"},
    "large": {"mode": "top", "contact_face": "medium"},
}


def face_labels_by_normal_axis(dimensions):
    """Classify the three opposed face pairs by their physical areas."""
    dimensions = np.asarray(dimensions, dtype=np.float64)
    if dimensions.shape != (3,) or not np.isfinite(dimensions).all() or np.any(dimensions <= 0):
        raise ValueError("Box dimensions must be three positive finite XYZ lengths")
    areas = np.array([np.prod(np.delete(dimensions, axis)) for axis in range(3)])
    if np.min(np.diff(np.sort(areas))) < 1e-9:
        raise ValueError("Face areas are too similar to label small, medium and large")
    labels = [None] * 3
    for axis, label in zip(np.argsort(areas), ("small", "medium", "large")):
        labels[int(axis)] = label
    return tuple(labels), areas


def box_from_config(path, box_id):
    data = yaml.safe_load(Path(path).read_text())
    if data.get("dimensions_order") != ["length", "width", "height"]:
        raise ValueError("Box config must use length, width, height order")
    box = data["boxes"][box_id]
    dimensions = np.asarray(box["dimensions_m"], dtype=np.float64)
    return dimensions, data["grasp_geometry"], box.get("hand_calibration_status", "unverified")


def read_depth(path):
    raw = cv2.imread(str(path), cv2.IMREAD_UNCHANGED)
    if raw is None or raw.ndim != 2:
        raise ValueError(f"Cannot read single-channel depth: {path}")
    scale = 0.001 if raw.dtype == np.uint16 else 1.0
    return raw.astype(np.float64) * scale


def read_intrinsics(path):
    values = json.loads(Path(path).read_text())
    return np.array([[values["fx"], 0, values["cx"]],
                     [0, values["fy"], values["cy"]], [0, 0, 1]], dtype=np.float64)


def parse_roi(text):
    values = tuple(int(value) for value in text.split(","))
    if len(values) != 4:
        raise ValueError("ROI must be x0,y0,x1,y1")
    return values


def box_height(depth, mask, K, plane_point, table_up):
    if mask.shape != depth.shape:
        raise ValueError("Mask and depth resolutions do not match")
    ys, xs = np.where(mask & np.isfinite(depth) & (depth > 0.1))
    if len(xs) < 100:
        raise ValueError("Too few valid box depth pixels")
    z = depth[ys, xs]
    points = np.stack(((xs - K[0, 2]) * z / K[0, 0],
                       (ys - K[1, 2]) * z / K[1, 1], z), axis=-1)
    heights = (points - plane_point) @ table_up
    return float(np.percentile(heights, 99))


def automatic_support_height(support_depth, object_depth, mask, K):
    """Estimate height from several nearby visible support patches."""
    proposals = support_rois_near_mask(mask)
    records = []
    accepted = []
    for group in ([item for item in proposals if item[0].startswith("below")],
                  [item for item in proposals if item[0].startswith("side")]):
        for name, roi in group:
            x0, y0, x1, y1 = roi
            patch = support_depth[y0:y1, x0:x1]
            valid_fraction = float(np.mean(np.isfinite(patch) & (patch > 0.1)))
            record = {"name": name, "roi_pixels": list(roi),
                      "valid_depth_fraction": valid_fraction, "accepted": False}
            records.append(record)
            # A sparse patch can still contain enough distributed points for a
            # stable plane. fit_table_plane also requires 200 inliers after
            # striding; residual and cross-patch agreement are checked below.
            if valid_fraction < 0.40:
                record["rejected_reason"] = "too_few_valid_depth_pixels"
                continue
            try:
                point, up, residual = fit_table_plane(support_depth, K, roi)
            except ValueError as exc:
                record["rejected_reason"] = str(exc)
                continue
            record["plane_residual_p90_m"] = residual
            if residual > 0.006:
                record["rejected_reason"] = "plane_residual_above_6mm"
                continue
            measured = box_height(object_depth, mask, K, point, up)
            record["height_m"] = measured
            record["accepted"] = True
            accepted.append((record, point, up, residual))
        if len(accepted) >= 2:
            break
    if len(accepted) < 2:
        raise ValueError("Fewer than two usable support patches near the box; "
                         "show more tabletop or provide --table-roi")
    heights = np.array([item[0]["height_m"] for item in accepted])
    median = float(np.median(heights))
    chosen = accepted[int(np.argmin(np.abs(heights - median)))]
    angles = [float(np.degrees(np.arccos(np.clip(up @ chosen[2], -1.0, 1.0))))
              for _, _, up, _ in accepted]
    spread = float(np.ptp(heights))
    # The spread of independent patch height estimates captures uncertainty
    # in the fitted support height. A plane's per-point p90 residual is not an
    # uncertainty on the fitted plane mean and would overstate this interval.
    interval = [float(heights.min()), float(heights.max())]
    details = {
        "mode": "automatic_local",
        "height_aggregation": "median_of_accepted_patches",
        "height_interval_method": "range_of_accepted_patch_heights",
        "candidates": records,
        "selected_roi_pixels": chosen[0]["roi_pixels"],
        "height_spread_m": spread,
        "height_interval_m": interval,
        "max_normal_difference_deg": max(angles),
        "consistent": spread <= 0.008 and max(angles) <= 15.0,
    }
    return chosen[1], chosen[2], chosen[3], median, details


def classify_grasp(pose, table_up, measured_height=None, dimensions=BOX_DIMENSIONS_M,
                   grasp_policy=DEFAULT_GRASP_POLICY, measured_height_interval=None,
                   support_plane_consistent=True):
    """Classify the support face and apply shared geometric grasp rules."""
    rotation = np.asarray(pose, dtype=np.float64)[:3, :3]
    center = np.asarray(pose, dtype=np.float64)[:3, 3]
    dimensions = np.asarray(dimensions, dtype=np.float64)
    face_labels, face_areas = face_labels_by_normal_axis(dimensions)
    table_up = np.asarray(table_up, dtype=np.float64)
    table_up = table_up / np.linalg.norm(table_up)
    alignment = np.abs(rotation.T @ table_up)
    pose_axis = int(np.argmax(alignment))
    result = {
        "status": "valid",
        "face_down_from_pose": face_labels[pose_axis],
        "face_label_by_normal_axis": list(face_labels),
        "face_area_by_normal_axis_m2": face_areas.tolist(),
        "dimensions_xyz_m": dimensions.tolist(),
        "expected_height_m": float(dimensions[pose_axis]),
        "pose_axis_alignment": float(alignment[pose_axis]),
        "box_center_camera_m": center.tolist(),
        "table_up_camera": table_up.tolist(),
    }
    rule = grasp_policy[result["face_down_from_pose"]]
    mode = rule["mode"]
    if measured_height is not None:
        result["measured_height_m"] = float(measured_height)
        result["measured_height_interval_m"] = (None if measured_height_interval is None
                                                 else list(map(float, measured_height_interval)))
        result["measured_height_role"] = "diagnostic_only"
    if mode == "model_height_threshold":
        model_ok = bool(dimensions[pose_axis] >= float(rule["min_model_height_m"]))
        mode = rule["tall_mode"] if model_ok else rule["short_mode"]
        result["small_face_height_rule"] = {
            "model_height_m": float(dimensions[pose_axis]),
            "min_model_height_m": float(rule["min_model_height_m"]),
            "model_height_passed": model_ok,
            "selected_mode": mode,
        }
    result["grasp_mode_candidate"] = mode
    if not support_plane_consistent:
        result["support_plane_consistent"] = False
    if alignment[pose_axis] < 0.9:
        result["status"] = "orientation_uncertain"
    if result["status"] != "valid":
        return result

    if mode == "top":
        minimum = float(grasp_policy["top_min_model_height_m"])
        passed = bool(dimensions[pose_axis] >= minimum)
        result["top_model_height_rule"] = {
            "model_height_m": float(dimensions[pose_axis]),
            "min_model_height_m": minimum,
            "model_height_passed": passed,
        }
        if not passed:
            result["status"] = "model_height_below_top_grasp_minimum"
            result["grasp_rejection_reason"] = (
                f"CAD pose height below {minimum * 1000:g} mm; skip the current top-grasp "
                "controller and keep the 6D visual pose for a separate low-profile strategy")
            return result

    contact_face = rule["contact_face"]
    if contact_face == result["face_down_from_pose"]:
        raise ValueError("Contact faces must differ from the supporting face")
    closing_axis = face_labels.index(contact_face)
    closing = rotation[:, closing_axis].copy()
    closing -= (closing @ table_up) * table_up
    closing /= np.linalg.norm(closing)
    result["contact_face"] = contact_face
    result["opposed_face_distance_m"] = float(dimensions[closing_axis])
    result["finger_opposition_axis_camera"] = closing.tolist()
    result["grasp_mode"] = mode
    if mode == "side":
        result["grasp_mode"] = "side"
        side_axis = next(axis for axis in range(3) if axis not in (pose_axis, closing_axis))
        result["side_span_m"] = float(dimensions[side_axis])
        side = rotation[:, side_axis].copy()
        side -= (side @ table_up) * table_up
        side /= np.linalg.norm(side)
        result["approach_candidates_camera"] = [side.tolist(), (-side).tolist()]
    elif mode == "top":
        result["grasp_mode"] = "top"
        top_normal = rotation[:, pose_axis].copy()
        if top_normal @ table_up < 0:
            top_normal = -top_normal
        result["top_face_outward_camera"] = top_normal.tolist()
        result["approach_candidates_camera"] = [(-top_normal).tolist()]
        result["tcp_orientation_offset_status"] = "pending_hand_calibration"
    else:
        raise ValueError(f"Unknown grasp mode: {mode}")
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--pose", required=True, help="Pose JSON from infer.py")
    parser.add_argument("--background-depth",
                        help="Optional depth frame for the support plane; default uses current depth")
    parser.add_argument("--depth", required=True)
    parser.add_argument("--mask", required=True)
    parser.add_argument("--intrinsics", required=True)
    parser.add_argument("--table-roi", type=parse_roi,
                        help="Override automatic local support patches with x0,y0,x1,y1")
    parser.add_argument("--box-id", help="Use dimensions and grasp policy from boxes.yaml")
    parser.add_argument("--boxes-yaml", default="/work/grasp_config/boxes.yaml")
    parser.add_argument("--dimensions-mm", nargs=3, type=float,
                        help="XYZ length/width/height in mm; face classification only")
    parser.add_argument("--output", required=True)
    args = parser.parse_args()
    if args.box_id and args.dimensions_mm:
        parser.error("Use either --box-id or --dimensions-mm")
    if args.box_id:
        dimensions, policy, hand_status = box_from_config(args.boxes_yaml, args.box_id)
    elif args.dimensions_mm:
        dimensions = np.asarray(args.dimensions_mm, dtype=np.float64) / 1000
        policy, hand_status = DEFAULT_GRASP_POLICY, "pending"
    else:
        dimensions, policy, hand_status = BOX_DIMENSIONS_M, DEFAULT_GRASP_POLICY, "unverified"
    K = read_intrinsics(args.intrinsics)
    mask = cv2.imread(args.mask, cv2.IMREAD_GRAYSCALE)
    if mask is None:
        raise ValueError(f"Cannot read mask: {args.mask}")
    depth = read_depth(args.depth)
    if mask.shape != depth.shape:
        raise ValueError("Mask and depth resolutions do not match")
    support_depth = read_depth(args.background_depth) if args.background_depth else depth
    if support_depth.shape != depth.shape:
        raise ValueError("Support and current depth resolutions do not match")
    if args.table_roi:
        plane_point, table_up, residual = fit_table_plane(support_depth, K, args.table_roi)
        height = box_height(depth, mask > 0, K, plane_point, table_up)
        interval = [height - residual, height + residual]
        support = {"mode": "manual", "height_aggregation": "single_roi",
                   "height_interval_method": "height_plus_minus_plane_p90_residual",
                   "selected_roi_pixels": list(args.table_roi),
                   "height_interval_m": interval, "consistent": True}
    else:
        plane_point, table_up, residual, height, support = automatic_support_height(
            support_depth, depth, mask > 0, K)
        interval = support["height_interval_m"]
    pose = json.loads(Path(args.pose).read_text())["pose_object_to_camera"]
    result = classify_grasp(pose, table_up, height, dimensions, policy,
                            measured_height_interval=interval,
                            support_plane_consistent=support["consistent"])
    result["box_id"] = args.box_id or (None if args.dimensions_mm else "box_085x037x062")
    result["hand_calibration_status"] = hand_status
    result["support_plane"] = support
    result["support_depth_source"] = args.background_depth or args.depth
    result["table_roi_pixels"] = support["selected_roi_pixels"]
    result["table_plane_residual_p90_m"] = residual
    Path(args.output).parent.mkdir(parents=True, exist_ok=True)
    Path(args.output).write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
