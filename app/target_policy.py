"""Rank one segmented box for grasp planning and report nearby candidates.

All geometry is an offline estimate. Image proximity cannot prove that an
unobserved side of a box is clear for a robot hand.
"""

import cv2
import numpy as np

from support_plane import fit_table_plane


def support_plane(background_depth, K, roi, support_roi=None):
    """Fit the chosen desk/shelf layer in the empty-scene depth image."""
    if support_roi is not None:
        attempts = [(support_roi, "explicit_support_roi")]
    else:
        x0, y0, x1, y1 = roi
        band_height = min(y1-y0, max(40, round((y1-y0) / 6)))
        centers = np.linspace(y0 + band_height/2, y1 - band_height/2, 7)
        centers = sorted(centers, key=lambda y: abs(y - (y0+y1)/2))
        attempts = [((x0, max(y0, round(y-band_height/2)),
                      x1, min(y1, round(y+band_height/2))), "automatic_center_band")
                    for y in centers]
    for patch, method in attempts:
        try:
            point, up, residual = fit_table_plane(background_depth, K, patch)
        except ValueError:
            continue
        return point, up, {"roi": list(patch), "selection_method": method,
                           "plane_residual_p90_m": residual,
                           "plane_point_camera_m": point.tolist(),
                           "up_camera": up.tolist()}
    raise ValueError("No stable support plane near the center of the work ROI; provide --support-roi")


def measured_candidates(instances, depth, K, foreground, roi, plane_point, up,
                        camera_to_base=None):
    """Extract center, height, distance, and depth support for each candidate mask."""
    up = np.asarray(up, dtype=np.float64)
    camera_forward = np.array([0.0, 0.0, 1.0])
    camera_forward -= (camera_forward @ up) * up
    forward_length = np.linalg.norm(camera_forward)
    if forward_length < 0.05 and camera_to_base is None:
        raise ValueError("Camera optical axis has no usable forward direction on the support plane")
    if forward_length >= 0.05:
        camera_forward /= forward_length
    records = []
    for index, item in enumerate(instances):
        mask = item["mask"]
        ys, xs = np.where(mask & np.isfinite(depth) & (depth > 0.1))
        if len(xs) < 20:
            continue
        z = depth[ys, xs]
        points = np.stack(((xs - K[0, 2]) * z / K[0, 0],
                           (ys - K[1, 2]) * z / K[1, 1], z), axis=1)
        center = np.median(points, axis=0)
        heights = (points - plane_point) @ up
        height_median = float(np.median(heights))
        footprint = center - height_median * up
        x0, y0, x1, y1 = item["bbox"]
        center_x = float(np.median(xs))
        center_y = float(np.median(ys))
        if camera_to_base is None:
            distance = float(np.linalg.norm(center))
            distance_basis = "camera_range_proxy"
            center_base = None
        else:
            center_base = (camera_to_base @ np.r_[center, 1])[:3]
            distance = float(np.linalg.norm(center_base[:2]))
            distance_basis = "robot_base_xy"
        # A lateral move must not look like a move into the next row. In the
        # base frame +X points away from the robot; otherwise use the optical
        # axis projected onto the selected support plane as an approximation.
        front_coordinate = (float((camera_to_base @ np.r_[footprint, 1])[:3][0])
                            if camera_to_base is not None else
                            float((footprint - plane_point) @ camera_forward))
        fraction = float(np.count_nonzero(mask & foreground) / item["area_pixels"])
        records.append({"index": index, "bbox": item["bbox"],
                        "confidence": item["confidence"],
                        "area_pixels": item["area_pixels"],
                        "center_image_px": [center_x, center_y],
                        "center_camera_m": center.tolist(),
                        "center_base_m": None if center_base is None else center_base.tolist(),
                        "distance_m": distance, "distance_basis": distance_basis,
                        "front_distance_m": front_coordinate,
                        "front_distance_basis": ("robot_base_x" if camera_to_base is not None else
                                                 "support_plane_camera_forward"),
                        "height_p10_m": float(np.percentile(heights, 10)),
                        "height_median_m": height_median,
                        "height_p90_m": float(np.percentile(heights, 90)),
                        "foreground_fraction": fraction,
                        "depth_seed_coverage": float(item.get("seed_coverage", 0.0)),
                        "valid_depth_fraction": len(xs) / item["area_pixels"],
                        "inside_roi": roi[0] <= center_x < roi[2] and roi[1] <= center_y < roi[3]})
    return records


def mask_gap_pixels(mask_a, mask_b):
    """Minimum image-space distance between two segmented outlines."""
    distance = cv2.distanceTransform((~mask_a).astype(np.uint8), cv2.DIST_L2, 3)
    return float(distance[mask_b].min())


def stack_relation(a, b):
    """A possible vertical stack has aligned image columns and distinct heights."""
    ax0, ay0, ax1, ay1 = a["bbox"]
    bx0, by0, bx1, by1 = b["bbox"]
    x_overlap = max(0, min(ax1, bx1) - max(ax0, bx0))
    x_ratio = x_overlap / max(1, min(ax1 - ax0, bx1 - bx0))
    y_separation = abs(a["center_image_px"][1] - b["center_image_px"][1])
    min_height_px = min(ay1 - ay0, by1 - by0)
    physical_height_gap = abs(a["height_median_m"] - b["height_median_m"])
    return x_ratio >= 0.3 and y_separation >= 0.25 * min_height_px and physical_height_gap >= 0.045


def adjacency(records, instances, up, max_image_gap_px=12, max_center_gap_m=0.20):
    """Report nearby detected boxes in image and camera/table geometry."""
    neighbors = {record["index"]: [] for record in records}
    edges = []
    up = np.asarray(up, dtype=np.float64)
    front = np.array([0., 0., -1.])
    front -= (front @ up) * up
    front /= np.linalg.norm(front)
    right = np.cross(up, front)
    right /= np.linalg.norm(right)
    for i, a in enumerate(records):
        for b in records[i + 1:]:
            ax0, ay0, ax1, ay1 = a["bbox"]
            bx0, by0, bx1, by1 = b["bbox"]
            if max(ax0 - bx1, bx0 - ax1, ay0 - by1, by0 - ay1) > max_image_gap_px:
                continue
            vector = np.asarray(b["center_camera_m"]) - np.asarray(a["center_camera_m"])
            if np.linalg.norm(vector) > max_center_gap_m:
                continue
            gap = mask_gap_pixels(instances[a["index"]]["mask"],
                                  instances[b["index"]]["mask"])
            if gap > max_image_gap_px:
                continue
            vertical = float(vector @ up)
            lateral = float(vector @ right)
            forward = float(vector @ front)
            if abs(vertical) > 0.045 and abs(vertical) > max(abs(lateral), abs(forward)):
                direction = "above" if vertical > 0 else "below"
            elif abs(lateral) >= abs(forward):
                direction = "right" if lateral > 0 else "left"
            else:
                direction = "front" if forward > 0 else "back"
            reverse = {"above": "below", "below": "above", "left": "right",
                       "right": "left", "front": "back", "back": "front"}[direction]
            stacked = stack_relation(a, b)
            neighbors[a["index"]].append({"index": b["index"], "direction": direction,
                                           "mask_gap_px": gap, "stack_relation": stacked})
            neighbors[b["index"]].append({"index": a["index"], "direction": reverse,
                                           "mask_gap_px": gap, "stack_relation": stacked})
            edges.append((a["index"], b["index"], stacked))
    return neighbors, edges


def rank_candidates(records, edges, roi, neighbors=None, min_foreground_fraction=0.5,
                    distance_tie_m=0.03, closer_margin_m=0.02,
                    require_anchor=True, front_rows_first=False,
                    front_row_tolerance_m=0.020):
    """Rank supported boxes, collapsing each connected vertical pile to its top."""
    valid = [r for r in records if r["inside_roi"]
             and (r["foreground_fraction"] >= min_foreground_fraction or
                  r.get("depth_seed_coverage", 0.0) >= 0.5)
             and r["valid_depth_fraction"] >= 0.5]
    if not valid:
        raise ValueError("No candidate has enough valid changed depth")
    if front_rows_first:
        return rank_front_rows(valid, edges, roi, neighbors, require_anchor,
                               front_row_tolerance_m)
    by_id = {r["index"]: r for r in valid}
    parent = {index: index for index in by_id}

    def find(index):
        while parent[index] != index:
            index = parent[index]
        return index

    for a, b, _ in edges:
        if a in parent and b in parent:
            parent[find(b)] = find(a)
    groups = {}
    for index in parent:
        groups.setdefault(find(index), []).append(index)
    anchored_groups = []
    for members in groups.values():
        # At least one visible lower box must touch the chosen support plane.
        anchored = any(-0.04 <= by_id[i]["height_p10_m"] <= 0.06 for i in members)
        if require_anchor and not anchored:
            continue
        stacked = any(stacked and a in members and b in members for a, b, stacked in edges)
        if stacked:
            top = max(members, key=lambda i: by_id[i]["height_median_m"])
            available = [top]
        else:
            available = members
        anchored_groups.append({"members": members, "stacked": stacked,
                                "available": available})
    if not anchored_groups:
        raise ValueError("No box group touches the selected desk/shelf plane")
    available = [by_id[i] for group in anchored_groups for i in group["available"]]
    stack_ids = {i for group in anchored_groups if group["stacked"] for i in group["available"]}
    independent = [r for r in available if r["index"] not in stack_ids]
    stacks = [r for r in available if r["index"] in stack_ids]
    center_x = (roi[0] + roi[2]) / 2

    def prefer_graspable(pool):
        remaining = list(pool)
        ordered = []
        while remaining:
            closest = min(r["distance_m"] for r in remaining)
            near = [r for r in remaining if r["distance_m"] <= closest + distance_tie_m]
            chosen = min(near, key=lambda r: (
                len((neighbors or {}).get(r["index"], [])), r["distance_m"],
                abs(r["center_image_px"][0] - center_x)))
            ordered.append(chosen)
            remaining.remove(chosen)
        return ordered

    if stacks and independent and min(r["distance_m"] for r in independent) + closer_margin_m < min(r["distance_m"] for r in stacks):
        ordered = prefer_graspable(independent) + prefer_graspable(stacks)
        reason = "independent_box_closer_than_stack"
    else:
        ordered = prefer_graspable(available)
        reason = "nearest_then_fewer_neighbors_then_horizontal_center"
    return ordered, anchored_groups, reason


def rank_front_rows(valid, edges, roi, neighbors=None, require_anchor=False,
                    row_tolerance_m=0.020):
    """Exhaust nearer rows first; a vertical pile contributes only its top box."""
    if row_tolerance_m <= 0:
        raise ValueError("Front-row distance tolerance must be positive")
    by_id = {r["index"]: r for r in valid}
    parent = {i: i for i in by_id}

    def find(i):
        while parent[i] != i:
            i = parent[i]
        return i

    for a, b, is_stack in edges:
        if is_stack and a in parent and b in parent:
            parent[find(b)] = find(a)
    components = {}
    for i in parent:
        components.setdefault(find(i), []).append(i)

    groups = []
    available = []
    for members in components.values():
        if require_anchor and not any(-0.04 <= by_id[i]["height_p10_m"] <= 0.06
                                      for i in members):
            continue
        top = max(members, key=lambda i: by_id[i]["height_median_m"])
        # An imperfect pile can have its upper box behind its lower box. The
        # pile occupies the nearest row reached by any of its members.
        front = min(by_id[i].get("front_distance_m", by_id[i]["distance_m"])
                    for i in members)
        groups.append({"members": members, "stacked": len(members) > 1,
                       "available": [top], "front_distance_m": front})
        available.append((top, front))
    if not available:
        raise ValueError("No box group touches the selected support plane")

    center_x = (roi[0] + roi[2]) / 2
    ordered = []
    pending = list(available)
    row_order = 0
    while pending:
        front = min(distance for _, distance in pending)
        same_front = [(i, distance) for i, distance in pending
                      if distance <= front + row_tolerance_m]
        pending = [item for item in pending if item not in same_front]
        candidates = [by_id[i] for i, _ in same_front]
        candidates.sort(key=lambda r: (-r["height_median_m"],
                                       len((neighbors or {}).get(r["index"], [])),
                                       abs(r["center_image_px"][0] - center_x)))
        ordered.extend({**record, "front_row_order": row_order}
                       for record in candidates)
        row_order += 1
    return ordered, groups, "front_row_then_highest_in_row"


def nearby_changed_depth(mask, foreground, depth, K, plane_point, up,
                         band_pixels=16, inner_pixels=3):
    """Flag changed, raised depth near four image sides, including YOLOE misses."""
    height, width = mask.shape
    ys, xs = np.where(mask)
    x0, y0, x1, y1 = int(xs.min()), int(ys.min()), int(xs.max()) + 1, int(ys.max()) + 1
    strips = {
        "image_left": (x0 - band_pixels, y0, x0 - inner_pixels, y1),
        "image_right": (x1 + inner_pixels, y0, x1 + band_pixels, y1),
        "image_above": (x0, y0 - band_pixels, x1, y0 - inner_pixels),
        "image_below": (x0, y1 + inner_pixels, x1, y1 + band_pixels),
    }
    results = {}
    for direction, (left, top, right, bottom) in strips.items():
        left, right = max(0, left), min(width, right)
        top, bottom = max(0, top), min(height, bottom)
        if left >= right or top >= bottom:
            results[direction] = {"raised_foreground_pixels": 0, "status": "outside_image"}
            continue
        patch = foreground[top:bottom, left:right] & np.isfinite(depth[top:bottom, left:right]) & (depth[top:bottom, left:right] > 0.1)
        py, px = np.where(patch)
        if len(px):
            px, py = px + left, py + top
            z = depth[py, px]
            points = np.stack(((px - K[0, 2]) * z / K[0, 0],
                               (py - K[1, 2]) * z / K[1, 1], z), axis=1)
            raised = int(np.count_nonzero((points - plane_point) @ up > 0.015))
        else:
            raised = 0
        area = (right - left) * (bottom - top)
        results[direction] = {"raised_foreground_pixels": raised,
                              "fraction_of_strip": raised / area,
                              "status": "possible_neighbor_or_unsegmented_object" if
                              raised >= max(25, 0.15 * area) else "no_raised_foreground_detected"}
    return results
