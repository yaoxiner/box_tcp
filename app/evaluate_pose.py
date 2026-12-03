"""Compare a cuboid FoundationPose result with an observed RGB-D mask."""

import argparse
import itertools
import json
from pathlib import Path

import cv2
import numpy as np

from infer import intrinsics


def obj_vertices(path):
    vertices = []
    for line in Path(path).read_text().splitlines():
        if line.startswith("v "):
            vertices.append([float(value) for value in line.split()[1:4]])
    if not vertices:
        raise ValueError(f"OBJ contains no vertices: {path}")
    return np.asarray(vertices, dtype=np.float64)


def evaluate(vertices, pose, K, observed_mask, depth_m):
    height, width = observed_mask.shape
    rotated = vertices @ pose[:3, :3].T + pose[:3, 3]
    if np.any(rotated[:, 2] <= 0):
        raise ValueError("At least one model vertex is behind the camera")
    projected = rotated[:, :2] / rotated[:, 2:3]
    projected[:, 0] = projected[:, 0] * K[0, 0] + K[0, 2]
    projected[:, 1] = projected[:, 1] * K[1, 1] + K[1, 2]
    silhouette = np.zeros((height, width), dtype=np.uint8)
    hull = cv2.convexHull(np.rint(projected).astype(np.int32))
    cv2.fillConvexPoly(silhouette, hull, 1)
    predicted = silhouette.astype(bool)
    intersection = predicted & observed_mask
    union = predicted | observed_mask
    result = {
        "silhouette_iou": float(intersection.sum() / union.sum()),
        "observed_mask_coverage": float(intersection.sum() / observed_mask.sum()),
        "silhouette_pixels": int(predicted.sum()),
        "observed_pixels": int(observed_mask.sum()),
    }

    # Intersect each observed pixel ray with the oriented cuboid. Ray parameter
    # is camera Z because its camera-frame Z component is one.
    ys, xs = np.where(intersection & np.isfinite(depth_m) & (depth_m > 0))
    directions = np.stack(((xs - K[0, 2]) / K[0, 0],
                           (ys - K[1, 2]) / K[1, 1], np.ones_like(xs)), axis=1)
    directions_local = directions @ pose[:3, :3]
    origin_local = -pose[:3, :3].T @ pose[:3, 3]
    minimum, maximum = vertices.min(axis=0), vertices.max(axis=0)
    with np.errstate(divide="ignore", invalid="ignore"):
        first = (minimum - origin_local) / directions_local
        second = (maximum - origin_local) / directions_local
    near = np.max(np.minimum(first, second), axis=1)
    far = np.min(np.maximum(first, second), axis=1)
    valid = (near > 0) & (far >= near) & np.isfinite(near)
    if valid.any():
        residual_mm = (depth_m[ys[valid], xs[valid]] - near[valid]) * 1000
        result["depth_median_absolute_error_mm"] = float(np.median(np.abs(residual_mm)))
        result["depth_median_signed_error_mm"] = float(np.median(residual_mm))
        result["depth_compared_pixels"] = int(valid.sum())
    return result, predicted, projected


def draw_pose_overlay(rgb_bgr, mask, vertices, pose, K, metrics=None,
                      candidate_index=None, accepted=None):
    """Draw the projected cuboid and object axes on the original RGB image."""
    preview = rgb_bgr.copy()
    preview[mask] = (0.72 * preview[mask] +
                     0.28 * np.array([0, 210, 0])).astype(np.uint8)
    low, high = vertices.min(axis=0), vertices.max(axis=0)
    corners = np.asarray(list(itertools.product(*zip(low, high))), dtype=np.float64)
    camera = corners @ pose[:3, :3].T + pose[:3, 3]
    if np.any(camera[:, 2] <= 0):
        raise ValueError("Model corner behind camera")
    pixels = camera[:, :2] / camera[:, 2:3]
    pixels[:, 0] = pixels[:, 0] * K[0, 0] + K[0, 2]
    pixels[:, 1] = pixels[:, 1] * K[1, 1] + K[1, 2]
    pixels = np.rint(pixels).astype(np.int32)
    for i, j in itertools.combinations(range(8), 2):
        if sum(a != b for a, b in zip(corners[i], corners[j])) == 1:
            cv2.line(preview, tuple(pixels[i]), tuple(pixels[j]), (0, 180, 255), 2)
    axis_length = float(min(high - low) * 0.8)
    axis_points = np.vstack((np.zeros(3), np.eye(3) * axis_length))
    axis_camera = axis_points @ pose[:3, :3].T + pose[:3, 3]
    uv = axis_camera[:, :2] / axis_camera[:, 2:3]
    uv[:, 0] = uv[:, 0] * K[0, 0] + K[0, 2]
    uv[:, 1] = uv[:, 1] * K[1, 1] + K[1, 2]
    uv = np.rint(uv).astype(np.int32)
    origin = tuple(uv[0])
    for index, (label, color) in enumerate((('X', (0, 0, 255)),
                                            ('Y', (0, 255, 0)),
                                            ('Z', (255, 0, 0))), start=1):
        endpoint = tuple(uv[index])
        cv2.arrowedLine(preview, origin, endpoint, color, 3, tipLength=0.22)
        cv2.putText(preview, label, endpoint, cv2.FONT_HERSHEY_SIMPLEX, 0.6, color, 2)
    status = "CHECK" if accepted is None else "PASS" if accepted else "REJECT"
    lines = [f"FoundationPose  candidate={candidate_index}  {status}",
             f"camera xyz m: {pose[0,3]:.3f}  {pose[1,3]:.3f}  {pose[2,3]:.3f}"]
    if metrics:
        lines.append(f"mask coverage: {metrics.get('observed_mask_coverage', 0):.3f}"
                     f"  depth error: {metrics.get('depth_median_absolute_error_mm', float('nan')):.1f} mm")
    cv2.rectangle(preview, (8, 8), (min(preview.shape[1]-8, 680), 28+29*len(lines)),
                  (20, 20, 20), -1)
    for row, line in enumerate(lines):
        cv2.putText(preview, line, (18, 34 + 28*row), cv2.FONT_HERSHEY_SIMPLEX,
                    0.62, (255, 255, 255), 2)
    return preview


def crop_pose_overlay(preview, bbox, pose, metrics=None, margin_pixels=85):
    """Make a larger, easy-to-inspect image around the selected box."""
    x0, y0, x1, y1 = bbox
    height, width = preview.shape[:2]
    left, top = max(0, x0-margin_pixels), max(0, y0-margin_pixels)
    right, bottom = min(width, x1+margin_pixels), min(height, y1+margin_pixels)
    crop = preview[top:bottom, left:right]
    scale = min(3.0, 900 / max(crop.shape[0], crop.shape[1]))
    crop = cv2.resize(crop, None, fx=scale, fy=scale, interpolation=cv2.INTER_LINEAR)
    crop = cv2.copyMakeBorder(crop, 92, 0, 0, 0, cv2.BORDER_CONSTANT,
                              value=(20, 20, 20))
    cv2.putText(crop, "FoundationPose - camera frame", (12, 29),
                cv2.FONT_HERSHEY_SIMPLEX, 0.65, (255, 255, 255), 2)
    cv2.putText(crop, f"xyz m: {pose[0,3]:.3f}, {pose[1,3]:.3f}, {pose[2,3]:.3f}",
                (12, 56), cv2.FONT_HERSHEY_SIMPLEX, 0.63, (255, 255, 255), 2)
    if metrics:
        cv2.putText(crop, f"depth error: {metrics.get('depth_median_absolute_error_mm', float('nan')):.1f} mm"
                    f"   coverage: {metrics.get('observed_mask_coverage', 0):.3f}",
                    (12, 82), cv2.FONT_HERSHEY_SIMPLEX, 0.57, (255, 255, 255), 2)
    return crop


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rgb", required=True)
    parser.add_argument("--depth", required=True)
    parser.add_argument("--intrinsics", required=True)
    parser.add_argument("--mask", required=True)
    parser.add_argument("--mesh", required=True)
    parser.add_argument("--pose", action="append", required=True,
                        help="FoundationPose JSON result; repeat to compare results")
    parser.add_argument("--output-dir", required=True)
    parser.add_argument("--depth-scale", type=float, default=0.001)
    args = parser.parse_args()
    rgb = cv2.imread(args.rgb)
    depth = cv2.imread(args.depth, cv2.IMREAD_UNCHANGED)
    mask = cv2.imread(args.mask, cv2.IMREAD_GRAYSCALE)
    if rgb is None or depth is None or mask is None:
        raise ValueError("Could not read RGB, depth or mask")
    if rgb.shape[:2] != depth.shape or depth.shape != mask.shape:
        raise ValueError("RGB, depth and mask resolutions differ")
    observed_mask = mask > 0
    if not observed_mask.any():
        raise ValueError("Observed mask is empty")
    vertices = obj_vertices(args.mesh)
    K = intrinsics(args.intrinsics).astype(np.float64)
    depth_m = depth.astype(np.float64) * args.depth_scale
    output_dir = Path(args.output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)
    results = {}
    for pose_file in args.pose:
        pose_data = json.loads(Path(pose_file).read_text())
        pose = np.asarray(pose_data["pose_object_to_camera"], dtype=np.float64)
        if pose.shape != (4, 4):
            raise ValueError(f"Pose is not 4x4: {pose_file}")
        metrics, silhouette, projected = evaluate(vertices, pose, K, observed_mask, depth_m)
        name = Path(pose_file).stem
        results[name] = metrics
        preview = rgb.copy()
        preview[observed_mask] = (0.6 * preview[observed_mask] +
                                  0.4 * np.array([0, 255, 0])).astype(np.uint8)
        outline = cv2.convexHull(np.rint(projected).astype(np.int32))
        cv2.polylines(preview, [outline], True, (0, 0, 255), 2)
        cv2.imwrite(str(output_dir / f"{name}_overlay.png"), preview)
    (output_dir / "metrics.json").write_text(json.dumps(results, indent=2) + "\n")
    print(json.dumps(results, indent=2))


if __name__ == "__main__":
    main()
