"""Save a checked visual grasp result for one synchronized ROS RGB-D frame."""

import json
from pathlib import Path

import cv2
import numpy as np

from evaluate_pose import crop_pose_overlay, draw_pose_overlay, evaluate, obj_vertices
from grasp_plan import box_from_config, classify_grasp


def write_json(path, data):
    Path(path).write_text(json.dumps(data, indent=2) + "\n")


def analyze_frame(directory, rgb, depth, mask, K, pose, mesh, box_id, boxes_yaml,
                  min_coverage=0.85, max_depth_error_mm=15.0,
                  supporting_box_indices=(), support_up=None):
    """Check CAD/depth agreement, then classify the face and grasp geometry."""
    directory = Path(directory)
    directory.mkdir(parents=True, exist_ok=True)
    pose = np.asarray(pose, dtype=np.float64)
    rgb_bgr = cv2.cvtColor(rgb, cv2.COLOR_RGB2BGR)
    mask = np.asarray(mask, dtype=bool)
    cv2.imwrite(str(directory / "mask.png"), mask.astype(np.uint8) * 255)
    pose_data = {"frame": "camera", "pose_object_to_camera": pose.tolist(),
                 "translation_m": pose[:3, 3].tolist(), "mesh": str(mesh), "box_id": box_id}
    write_json(directory / "pose.json", pose_data)

    vertices = obj_vertices(mesh)
    metrics, _, _ = evaluate(vertices, pose, K, mask, depth)
    accepted = (metrics["observed_mask_coverage"] >= min_coverage and
                metrics.get("depth_median_absolute_error_mm", float("inf"))
                <= max_depth_error_mm)
    ys, xs = np.where(mask)
    bbox = [int(xs.min()), int(ys.min()), int(xs.max() + 1), int(ys.max() + 1)]
    preview = draw_pose_overlay(rgb_bgr, mask, vertices, pose, K, metrics,
                                candidate_index=0, accepted=accepted)
    cv2.imwrite(str(directory / "pose_overlay.png"), preview)
    cv2.imwrite(str(directory / "pose_crop.png"),
                crop_pose_overlay(preview, bbox, pose, metrics))
    quality = {"accepted": accepted, "metrics": metrics,
               "min_mask_coverage": min_coverage,
               "max_depth_error_mm": max_depth_error_mm,
               "calibrated_for_grasp": False}
    write_json(directory / "pose_quality.json", quality)
    if not accepted:
        plan = {"status": "pose_quality_rejected", "box_id": box_id,
                "reason": "CAD silhouette coverage or depth residual failed",
                "pose_quality": quality}
    elif support_up is not None:
        dimensions, policy, hand_status = box_from_config(boxes_yaml, box_id)
        plan = classify_grasp(pose, support_up, dimensions=dimensions,
                              grasp_policy=policy)
        plan.update({"box_id": box_id, "hand_calibration_status": hand_status,
                     "support_normal_source": "selected_visible_support_plane",
                     "height_measurement_role": "not_required_for_grasp_mode",
                     "supporting_box_indices": list(supporting_box_indices)})
    else:
        plan = {"status": "support_plane_unavailable", "box_id": box_id,
                "supporting_box_indices": list(supporting_box_indices),
                "reason": "A measured support-plane normal is required to classify the down face"}
    write_json(directory / "grasp_plan.json", plan)
    summary = {"status": plan["status"], "box_id": box_id,
               "pose_quality": quality,
               "grasp_mode": plan.get("grasp_mode"),
               "face_down": plan.get("face_down_from_pose"),
               "artifacts": {"rgb": "rgb.png", "depth": "depth.png",
                             "mask": "mask.png", "pose": "pose.json",
                             "pose_overlay": "pose_overlay.png", "pose_crop": "pose_crop.png",
                             "pose_quality": "pose_quality.json",
                             "grasp_plan": "grasp_plan.json"}}
    write_json(directory / "summary.json", summary)
    return summary
