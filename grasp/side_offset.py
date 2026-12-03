"""Rotate a demonstrated base-frame side-grasp offset with the box yaw."""

import math


def rotate_offset(reference_offset_base_m, reference_yaw_deg, current_yaw_deg):
    """Positive box yaw means its right end is nearer (base -X)."""
    if len(reference_offset_base_m) != 3:
        raise ValueError("Offset needs XYZ components")
    x, y, z = map(float, reference_offset_base_m)
    reference_yaw_deg = float(reference_yaw_deg)
    current_yaw_deg = float(current_yaw_deg)
    if not all(map(math.isfinite, (x, y, z, reference_yaw_deg, current_yaw_deg))):
        raise ValueError("Offset and yaw must be finite")
    delta = math.radians(current_yaw_deg - reference_yaw_deg)
    c, s = math.cos(delta), math.sin(delta)
    # Box-positive yaw is a clockwise rotation in base XY.
    return [c * x + s * y, -s * x + c * y, z]


def with_dynamic_approach_span(rotated_offset, outward_base, current_span_m,
                               reference_span_m):
    """Keep the tool standoff from the entry edge as the box width changes."""
    if len(rotated_offset) != 3 or len(outward_base) != 3:
        raise ValueError("Side offset and outward direction need XYZ components")
    current_span_m = float(current_span_m)
    reference_span_m = float(reference_span_m)
    outward = [float(x) for x in outward_base]
    length = math.sqrt(sum(x*x for x in outward))
    if (not all(map(math.isfinite, (*rotated_offset, *outward, current_span_m,
                                   reference_span_m))) or length < 1e-6 or
            not 0 < current_span_m <= 1 or not 0 < reference_span_m <= 1):
        raise ValueError("Side approach span or outward direction is invalid")
    half_width_change = (current_span_m - reference_span_m) / 2
    return [float(rotated_offset[i]) + half_width_change * outward[i] / length
            for i in range(3)]


def with_dynamic_face_half_extents(rotated_offset, face_axes_base,
                                   current_dimensions_m, reference_dimensions_m):
    """Use half of pinch gap, entry width, and vertical span in the TCP target."""
    if (len(rotated_offset) != 3 or len(face_axes_base) != 3 or
            len(current_dimensions_m) != 3 or len(reference_dimensions_m) != 3):
        raise ValueError("Side face half-extent inputs need three components")
    axes = []
    for axis in face_axes_base:
        if len(axis) != 3:
            raise ValueError("Side face axes need XYZ components")
        axis = [float(x) for x in axis]
        length = math.sqrt(sum(x*x for x in axis))
        if not all(math.isfinite(x) for x in axis) or length < 1e-6:
            raise ValueError("Side face axis is invalid")
        axes.append([x/length for x in axis])
    current = [float(x) for x in current_dimensions_m]
    reference = [float(x) for x in reference_dimensions_m]
    if (not all(math.isfinite(x) and 0 < x <= 1 for x in (*current,*reference)) or
            not all(math.isfinite(float(x)) for x in rotated_offset)):
        raise ValueError("Side face dimensions or reference offset are invalid")
    def half(dimensions):
        return [sum(axes[j][i]*dimensions[j]/2 for j in range(3))
                for i in range(3)]
    reference_half = half(reference)
    current_half = half(current)
    tool_remainder = [float(rotated_offset[i])-reference_half[i] for i in range(3)]
    return [current_half[i]+tool_remainder[i] for i in range(3)], current_half, tool_remainder
