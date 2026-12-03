"""Choose visible support-plane patches next to a segmented box."""

import numpy as np


def support_rois_near_mask(mask):
    """Propose patches below the object, with side patches as fallback."""
    mask = np.asarray(mask, dtype=bool)
    if mask.ndim != 2 or not mask.any():
        raise ValueError("A nonempty 2-D object mask is required")
    height, width = mask.shape
    ys, xs = np.where(mask)
    x0, x1 = int(xs.min()), int(xs.max()) + 1
    y0, y1 = int(ys.min()), int(ys.max()) + 1
    box_width = x1 - x0
    patch_width = max(55, min(100, round(box_width * 1.3)))
    patch_height = max(45, min(80, round(box_width * 1.1)))
    gap = max(6, round(box_width * 0.1))
    proposals = []

    def add_patch(name, cx, top, bottom):
        left = max(0, round(cx - patch_width / 2))
        right = min(width, round(cx + patch_width / 2))
        top, bottom = max(0, top), min(height, bottom)
        if right - left >= 45 and bottom - top >= 45:
            proposals.append((name, (left, top, right, bottom)))

    # Near the image bottom, reduce only the empty margin so a full-height
    # tabletop patch can still fit below the object without overlapping it.
    below_gap = min(gap, max(0, height - y1 - 45))
    below_top = y1 + below_gap
    below_bottom = below_top + patch_height
    add_patch("below_left", x0 - gap - patch_width / 2, below_top, below_bottom)
    add_patch("below_center", (x0 + x1) / 2, below_top, below_bottom)
    add_patch("below_right", x1 + gap + patch_width / 2, below_top, below_bottom)
    side_bottom = y1 - gap
    side_top = side_bottom - patch_height
    add_patch("side_left", x0 - gap - patch_width / 2, side_top, side_bottom)
    add_patch("side_right", x1 + gap + patch_width / 2, side_top, side_bottom)
    return proposals
