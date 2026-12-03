"""Fit a local support plane from aligned depth and camera intrinsics."""

import numpy as np


def depth_points(depth, K, region, stride=1):
    height, width = depth.shape
    x0, y0, x1, y1 = region
    if not (0 <= x0 < x1 <= width and 0 <= y0 < y1 <= height):
        raise ValueError("ROI is outside the depth image")
    ys, xs = np.mgrid[y0:y1:stride, x0:x1:stride]
    z = depth[ys, xs]
    valid = np.isfinite(z) & (z > 0.1)
    return np.stack(((xs[valid] - K[0, 2]) * z[valid] / K[0, 0],
                     (ys[valid] - K[1, 2]) * z[valid] / K[1, 1],
                     z[valid]), axis=-1)


def fit_table_plane(depth, K, roi):
    points = depth_points(depth, K, roi, stride=3)
    if len(points) < 200:
        raise ValueError("Too few valid tabletop depth pixels")
    inliers = points
    for _ in range(3):
        point = inliers.mean(axis=0)
        _, _, vectors = np.linalg.svd(inliers - point, full_matrices=False)
        normal = vectors[-1]
        residual = np.abs((points - point) @ normal)
        inliers = points[residual < 0.015]
        if len(inliers) < 200:
            raise ValueError("No stable tabletop plane in ROI")
    point = inliers.mean(axis=0)
    _, _, vectors = np.linalg.svd(inliers - point, full_matrices=False)
    up = vectors[-1]
    if up @ (-point) < 0:
        up = -up
    residual_p90 = float(np.percentile(np.abs((inliers - point) @ up), 90))
    if residual_p90 > 0.012:
        raise ValueError(f"Tabletop ROI is not planar: p90 residual {residual_p90:.3f} m")
    return point, up, residual_p90


def fit_dominant_support_plane(depth, K, roi, threshold_m=0.006, iterations=160,
                               expected_up=None, max_normal_angle_deg=15):
    """Find a broad visible table/shelf plane despite boxes covering part of it."""
    height, width = depth.shape
    x0, y0, x1, y1 = roi
    if not (0 <= x0 < x1 <= width and 0 <= y0 < y1 <= height):
        raise ValueError("Support ROI is outside the depth image")
    ys, xs = np.mgrid[y0:y1:4, x0:x1:4]
    z = depth[ys, xs]
    valid = np.isfinite(z) & (z > 0.1)
    xs, ys, z = xs[valid], ys[valid], z[valid]
    if len(z) < 400:
        raise ValueError("Too few valid pixels for a current-frame support plane")
    points = np.stack(((xs - K[0, 2]) * z / K[0, 0],
                       (ys - K[1, 2]) * z / K[1, 1], z), axis=1)
    if expected_up is not None:
        expected_up = np.asarray(expected_up, dtype=np.float64)
        expected_up /= np.linalg.norm(expected_up)
        min_alignment = float(np.cos(np.deg2rad(max_normal_angle_deg)))
    rng = np.random.default_rng(0)
    best = None
    best_count = 0
    for _ in range(iterations):
        a, b, c = points[rng.choice(len(points), size=3, replace=False)]
        normal = np.cross(b-a, c-a)
        length = np.linalg.norm(normal)
        if length < 1e-7:
            continue
        normal /= length
        # Use the current head TF to distinguish the tabletop from a broad
        # box face, even when the torso changes the camera's viewing angle.
        if normal @ (-a) < 0:
            normal = -normal
        if expected_up is not None and normal @ expected_up < min_alignment:
            continue
        inliers = np.abs((points-a) @ normal) <= threshold_m
        count = int(inliers.sum())
        if count <= best_count:
            continue
        # A box face can be planar too. A support plane must span much of the
        # selected working area in both image dimensions.
        if (np.ptp(xs[inliers]) < 0.35*(x1-x0) or
                np.ptp(ys[inliers]) < 0.15*(y1-y0)):
            continue
        best, best_count = inliers, count
    if best is None or best_count < max(300, 0.20*len(points)):
        raise ValueError("No broad support plane visible in the current RGB-D frame")
    inlier_points = points[best]
    point = inlier_points.mean(axis=0)
    _, _, vectors = np.linalg.svd(inlier_points - point, full_matrices=False)
    up = vectors[-1]
    if up @ (-point) < 0:
        up = -up
    if expected_up is not None and up @ expected_up < min_alignment:
        raise ValueError("Current-frame support normal disagrees with head TF")
    residual = np.abs((inlier_points-point) @ up)
    residual_p90 = float(np.percentile(residual, 90))
    if residual_p90 > 0.008:
        raise ValueError("Current-frame support plane residual exceeds 8 mm")
    return point, up, {"roi": list(roi), "inlier_fraction": best_count/len(points),
                       "residual_p90_m": residual_p90,
                       "plane_point_camera_m": point.tolist(), "up_camera": up.tolist()}


def depth_of_plane(shape, K, point, normal):
    """Render an empty support-depth image from a measured 3-D plane."""
    ys, xs = np.indices(shape, dtype=np.float64)
    rays_dot_normal = ((xs-K[0, 2])*normal[0]/K[0, 0] +
                       (ys-K[1, 2])*normal[1]/K[1, 1] + normal[2])
    with np.errstate(divide="ignore", invalid="ignore"):
        depth = float(np.asarray(point) @ normal) / rays_dot_normal
    depth[~np.isfinite(depth) | (depth <= 0.1) | (depth >= 5)] = 0
    return depth.astype(np.float32)


