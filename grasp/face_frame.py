"""Geometry of an opposed face pair and its box-attached TCP offsets."""

import math


def dot(a, b):
    return sum(float(x) * float(y) for x, y in zip(a, b))


def cross(a, b):
    return [a[1]*b[2]-a[2]*b[1], a[2]*b[0]-a[0]*b[2], a[0]*b[1]-a[1]*b[0]]


def unit(a):
    a = [float(x) for x in a]
    if len(a) != 3 or not all(math.isfinite(x) for x in a):
        raise ValueError("Face axis must have three finite coordinates")
    length = math.sqrt(dot(a, a))
    if length < 1e-6:
        raise ValueError("Face axis is zero length")
    return [x / length for x in a]


def face_axes(top_normal, pinch_axis):
    """Return pinch, tangent, and top axes; tangent completes a right-hand frame."""
    up = unit(top_normal)
    raw_pinch = unit(pinch_axis)
    pinch = unit([x - dot(raw_pinch, up)*y for x, y in zip(raw_pinch, up)])
    tangent = unit(cross(up, pinch))
    return pinch, tangent, up


def from_local(anchor, axes, offset):
    if len(anchor) != 3 or len(offset) != 3:
        raise ValueError("Face anchor and offset need three coordinates")
    offset = [float(x) for x in offset]
    if not all(math.isfinite(x) and abs(x) <= 0.5 for x in offset):
        raise ValueError("Face-frame offset must be finite and within 0.5 m")
    return [float(anchor[i]) + sum(offset[j] * axes[j][i] for j in range(3))
            for i in range(3)]


def offset_from_half_extents(reference_offset, reference_dimensions, current_dimensions, signs):
    """Separate a taught offset into signed CAD half extents plus tool remainder."""
    if any(len(values) != 3 for values in (reference_offset, reference_dimensions,
                                            current_dimensions, signs)):
        raise ValueError("Face dimensions, signs and TCP offset need three components")
    reference_offset = [float(x) for x in reference_offset]
    reference_dimensions = [float(x) for x in reference_dimensions]
    current_dimensions = [float(x) for x in current_dimensions]
    signs = [float(x) for x in signs]
    if (not all(math.isfinite(x) for x in (*reference_offset, *reference_dimensions,
                                          *current_dimensions, *signs)) or
            any(not 0 < x <= 1 for x in (*reference_dimensions, *current_dimensions)) or
            any(x not in (-1.0, 1.0) for x in signs)):
        raise ValueError("Face half-extent calibration is invalid")
    half = [s*d/2 for s,d in zip(signs,current_dimensions)]
    tool = [o-s*d/2 for o,s,d in zip(reference_offset,signs,reference_dimensions)]
    return [a+b for a,b in zip(half,tool)], half, tool


def upper_face_pair_anchor(center, top_normal, height):
    """Midpoint of the upper edges of the two opposing contact faces."""
    center = [float(x) for x in center]
    height = float(height)
    if len(center) != 3 or not all(math.isfinite(x) for x in center) or not 0 < height <= 1:
        raise ValueError("Face-pair center or height is invalid")
    up = unit(top_normal)
    return [center[i] + up[i] * height / 2 for i in range(3)]


def quaternion_from_axes(axes):
    """xyzw quaternion whose columns are the given orthonormal frame axes."""
    a, b, c = axes
    m = [[a[0], b[0], c[0]], [a[1], b[1], c[1]], [a[2], b[2], c[2]]]
    trace = m[0][0] + m[1][1] + m[2][2]
    if trace > 0:
        s = math.sqrt(trace + 1.0) * 2
        q = [(m[2][1]-m[1][2])/s, (m[0][2]-m[2][0])/s,
             (m[1][0]-m[0][1])/s, s/4]
    else:
        i = max(range(3), key=lambda k: m[k][k])
        if i == 0:
            s = math.sqrt(1 + m[0][0] - m[1][1] - m[2][2]) * 2
            q = [s/4, (m[0][1]+m[1][0])/s, (m[0][2]+m[2][0])/s,
                 (m[2][1]-m[1][2])/s]
        elif i == 1:
            s = math.sqrt(1 + m[1][1] - m[0][0] - m[2][2]) * 2
            q = [(m[0][1]+m[1][0])/s, s/4, (m[1][2]+m[2][1])/s,
                 (m[0][2]-m[2][0])/s]
        else:
            s = math.sqrt(1 + m[2][2] - m[0][0] - m[1][1]) * 2
            q = [(m[0][2]+m[2][0])/s, (m[1][2]+m[2][1])/s, s/4,
                 (m[1][0]-m[0][1])/s]
    length = math.sqrt(sum(x*x for x in q))
    return [x / length for x in q]


def axis_angle(axis, angle_degrees):
    from left_trial_orientation import unit as unit_quaternion
    axis = unit(axis)
    half = math.radians(float(angle_degrees)) / 2
    return unit_quaternion([x*math.sin(half) for x in axis] + [math.cos(half)])


def rotate_calibrated_quaternion(reference_axes, current_axes, reference_tcp_quaternion):
    """Carry the demonstrated TCP orientation with the contact-face frame."""
    from left_trial_orientation import multiply, unit as unit_quaternion
    reference_frame = quaternion_from_axes(reference_axes)
    current_frame = quaternion_from_axes(current_axes)
    inverse_reference = [-reference_frame[0], -reference_frame[1],
                         -reference_frame[2], reference_frame[3]]
    return unit_quaternion(multiply(multiply(current_frame, inverse_reference),
                                    unit_quaternion(reference_tcp_quaternion)))
