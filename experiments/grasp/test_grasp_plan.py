"""Verify face labels, the CAD-only side-grasp rule, and depth diagnostics."""

import numpy as np

from grasp_plan import automatic_support_height, classify_grasp, face_labels_by_normal_axis


def result_for_axis(dimensions, axis, measured_height=None, pose=None):
    pose = np.eye(4) if pose is None else pose
    up = np.eye(3)[axis]
    height = dimensions[axis] if measured_height is None else measured_height
    return classify_grasp(pose, up, height, dimensions)


old = np.array([0.085, 0.037, 0.062])
new = np.array([0.060, 0.025, 0.140])
assert face_labels_by_normal_axis(old)[0] == ("small", "large", "medium")
assert face_labels_by_normal_axis(new)[0] == ("medium", "large", "small")

for dims, expected in ((old, ("small", "large", "medium")),
                       (new, ("medium", "large", "small"))):
    for axis, face in enumerate(expected):
        result = result_for_axis(dims, axis)
        assert result["face_down_from_pose"] == face
        if dims[axis] < 0.040:
            assert result["status"] == "model_height_below_top_grasp_minimum"
            assert result["grasp_mode_candidate"] == "top"
            continue
        assert result["status"] == "valid"
        assert result["contact_face"] == ("medium" if face == "large" else "large")
        assert result["grasp_mode"] == (
            "side" if face == "small" and dims[axis] >= 0.140 else "top")
        if face == "small":
            assert result["small_face_height_rule"]["model_height_passed"] == (
                dims[axis] >= 0.140)

# The model threshold is inclusive; measured height does not choose the mode.
threshold_box = new
exact = result_for_axis(threshold_box, 2, 0.129)
assert exact["grasp_mode"] == "side"
assert exact["small_face_height_rule"]["selected_mode"] == "side"
assert exact["measured_height_role"] == "diagnostic_only"

short_model = result_for_axis(np.array([0.055, 0.045, 0.030]), 0, 0.013)
assert short_model["grasp_mode"] == "top"
assert short_model["contact_face"] == "large"
assert np.allclose(short_model["approach_candidates_camera"][0], [-1, 0, 0])

shorter_box = np.array([0.060, 0.025, 0.139999])
shorter = result_for_axis(shorter_box, 2, 0.145)
assert shorter["grasp_mode"] == "top"
assert not shorter["small_face_height_rule"]["model_height_passed"]

# Measured height disagreement is diagnostic only after the rule change.
conflict = result_for_axis(new, 2, 0.129)
assert conflict["status"] == "valid"
assert conflict["small_face_height_rule"]["selected_mode"] == "side"
assert conflict["grasp_mode"] == "side"

# A flipped CAD axis still yields the world-up top normal and downward approach.
flipped_pose = np.diag([-1.0, 1.0, -1.0, 1.0])
flipped = result_for_axis(np.array([0.055, 0.045, 0.030]), 0, 0.013, flipped_pose)
assert np.allclose(flipped["top_face_outward_camera"], [1, 0, 0])
assert np.allclose(flipped["approach_candidates_camera"][0], [-1, 0, 0])

# A measured interval crossing 135 mm no longer changes the model-only mode.
uncertain = classify_grasp(np.eye(4), [0, 0, 1], 0.135, new,
                           measured_height_interval=[0.132, 0.138])
assert uncertain["status"] == "valid"
assert uncertain["grasp_mode_candidate"] == "side"
assert uncertain["small_face_height_rule"]["selected_mode"] == "side"

# CAD height below 140 mm selects top when at least 40 mm, regardless of depth.
short_interval = classify_grasp(np.eye(4), [1, 0, 0], 0.013,
                                np.array([0.055, 0.045, 0.030]),
                                measured_height_interval=[0.012, 0.015])
assert short_interval["status"] == "valid"
assert short_interval["grasp_mode"] == "top"

# All top-grasp poses require at least 40 mm of CAD height; exactly 40 mm passes.
thin_box = np.array([0.039999, 0.030, 0.020])
for axis in range(3):
    rejected = result_for_axis(thin_box, axis, 0.050)
    assert rejected["status"] == "model_height_below_top_grasp_minimum"
    assert rejected["grasp_mode_candidate"] == "top"
    assert "grasp_mode" not in rejected
    assert rejected["top_model_height_rule"]["model_height_passed"] is False
assert result_for_axis(np.array([0.040, 0.030, 0.020]), 0)["grasp_mode"] == "top"
assert result_for_axis(np.array([0.050, 0.040, 0.020]), 1)["grasp_mode"] == "top"
assert result_for_axis(np.array([0.060, 0.050, 0.040]), 2)["grasp_mode"] == "top"

# An invalid depth patch below the box is skipped; the remaining local
# tabletop patches still recover the 30 mm object height.
synthetic_depth = np.ones((240, 320), dtype=np.float64)
synthetic_mask = np.zeros_like(synthetic_depth, dtype=bool)
synthetic_mask[80:140, 130:170] = True
synthetic_depth[synthetic_mask] = 0.97
synthetic_depth[146:201, 176:231] = 0.0
synthetic_K = np.array([[200.0, 0, 160.0], [0, 200.0, 120.0], [0, 0, 1]])
_, _, _, synthetic_height, support = automatic_support_height(
    synthetic_depth, synthetic_depth, synthetic_mask, synthetic_K)
assert abs(synthetic_height - 0.030) < 1e-6
assert support["consistent"]
assert len([item for item in support["candidates"] if item["accepted"]]) >= 2
assert any(item.get("rejected_reason") == "too_few_valid_depth_pixels"
           for item in support["candidates"])

# When there is less than one patch height below the object, use side patches.
edge_depth = np.ones((240, 320), dtype=np.float64)
edge_mask = np.zeros_like(edge_depth, dtype=bool)
edge_mask[160:235, 130:170] = True
edge_depth[edge_mask] = 0.97
_, _, _, edge_height, edge_support = automatic_support_height(
    edge_depth, edge_depth, edge_mask, synthetic_K)
assert abs(edge_height - 0.030) < 1e-6
assert {item["name"] for item in edge_support["candidates"]} == {"side_left", "side_right"}

# RealSense can return sparse depth on one side of a box near the image edge.
# Keep a distributed 45% of the right patch: enough points and a matching
# plane should still allow a height estimate.
sparse_depth = np.ones((720, 1280), dtype=np.float64)
sparse_mask = np.zeros_like(sparse_depth, dtype=bool)
sparse_mask[560:690, 633:706] = True
sparse_depth[sparse_mask] = 0.86
ys, xs = np.indices(sparse_depth.shape)
sparse_depth[603:683, 713:808] = np.where(
    ((ys[603:683, 713:808] + xs[603:683, 713:808]) % 20) < 11, 0.0, 1.0)
sparse_K = np.array([[600.0, 0, 640.0], [0, 600.0, 360.0], [0, 0, 1]])
_, _, _, sparse_height, sparse_support = automatic_support_height(
    sparse_depth, sparse_depth, sparse_mask, sparse_K)
assert abs(sparse_height - 0.14) < 1e-6
assert sparse_support["consistent"]
assert {item["name"] for item in sparse_support["candidates"] if item["accepted"]} == {
    "side_left", "side_right"}

# With 46 pixels still visible below the box, shrink the margin and prefer
# three lower tabletop patches to side patches.
bottom_depth = np.ones((720, 1280), dtype=np.float64)
bottom_mask = np.zeros_like(bottom_depth, dtype=bool)
bottom_mask[544:674, 633:706] = True
bottom_depth[bottom_mask] = 0.86
_, _, _, bottom_height, bottom_support = automatic_support_height(
    bottom_depth, bottom_depth, bottom_mask, sparse_K)
assert abs(bottom_height - 0.14) < 1e-6
assert {item["name"] for item in bottom_support["candidates"] if item["accepted"]} == {
    "below_left", "below_center", "below_right"}

print("face ranking and CAD height threshold OK")
