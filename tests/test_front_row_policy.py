"""Ordering rules shared by the depth/SAM2 automatic target path."""

import unittest

import numpy as np

from target_policy import measured_candidates, rank_candidates


def candidate(index, front, height):
    return {"index": index, "inside_roi": True, "foreground_fraction": 1.0,
            "valid_depth_fraction": 1.0, "height_p10_m": 0.0,
            "height_median_m": height, "front_distance_m": front,
            "distance_m": front, "center_image_px": [650 + index * 20, 600]}


class FrontRowPolicyTest(unittest.TestCase):
    def test_front_box_precedes_higher_rear_box(self):
        records = [candidate(0, 0.80, 0.05), candidate(1, 0.84, 0.16)]
        ranked, groups, reason = rank_candidates(
            records, [], (500, 380, 1100, 720),
            front_rows_first=True)
        self.assertEqual([r["index"] for r in ranked], [0, 1])
        self.assertEqual([r["front_row_order"] for r in ranked], [0, 1])
        self.assertEqual(reason, "front_row_then_highest_in_row")

    def test_same_row_tries_higher_box_first(self):
        records = [candidate(0, 0.80, 0.04), candidate(1, 0.815, 0.12)]
        ranked, _, _ = rank_candidates(
            records, [], (500, 380, 1100, 720), front_rows_first=True)
        self.assertEqual([r["index"] for r in ranked], [1, 0])
        self.assertEqual([r["front_row_order"] for r in ranked], [0, 0])

    def test_old_policy_remains_opt_in(self):
        records = [candidate(0, 0.80, 0.04), candidate(1, 0.84, 0.12)]
        ranked, _, _ = rank_candidates(
            records, [(0, 1, True)], (500, 380, 1100, 720))
        self.assertEqual([r["index"] for r in ranked], [1])

    def test_imperfect_stack_keeps_only_top_in_front_row(self):
        records = [candidate(0, 0.80, 0.04), candidate(1, 0.845, 0.13),
                   candidate(2, 0.90, 0.18)]
        ranked, groups, _ = rank_candidates(
            records, [(0, 1, True)], (500, 380, 1100, 720),
            front_rows_first=True)
        self.assertEqual([r["index"] for r in ranked], [1, 2])
        self.assertEqual([r["front_row_order"] for r in ranked], [0, 1])
        self.assertEqual(groups[0]["members"], [0, 1])

    def test_adjacent_nonstack_boxes_remain_independent(self):
        records = [candidate(0, 0.80, 0.05), candidate(1, 0.803, 0.13)]
        ranked, _, _ = rank_candidates(
            records, [(0, 1, False)], (500, 380, 1100, 720),
            front_rows_first=True)
        self.assertEqual([r["index"] for r in ranked], [1, 0])

    def test_lateral_position_does_not_change_camera_forward_row(self):
        depth = np.ones((100, 100), dtype=np.float32)
        left = np.zeros_like(depth, dtype=bool)
        right = np.zeros_like(depth, dtype=bool)
        left[50:60, 10:20] = True
        right[50:60, 70:80] = True
        instances = [{"mask": mask, "bbox": [0, 0, 100, 100],
                      "confidence": None, "area_pixels": int(mask.sum())}
                     for mask in (left, right)]
        K = np.array([[100., 0., 50.], [0., 100., 50.], [0., 0., 1.]])
        up = np.array([0., -0.8, -0.6])
        records = measured_candidates(instances, depth, K, left | right,
                                      (0, 0, 100, 100), np.array([0., 0., 1.]), up)
        self.assertAlmostEqual(records[0]["front_distance_m"],
                               records[1]["front_distance_m"], places=6)
        self.assertGreater(abs(records[0]["distance_m"] - records[1]["distance_m"]),
                           0.01)

    def test_cad_scale_mask_can_use_a_depth_seed_when_full_mask_has_sparse_depth(self):
        supported = candidate(0, 0.80, 0.05)
        supported["foreground_fraction"] = 0.08
        supported["depth_seed_coverage"] = 0.9
        unsupported = candidate(1, 0.81, 0.05)
        unsupported["foreground_fraction"] = 0.08
        ranked, _, _ = rank_candidates(
            [supported, unsupported], [], (500, 380, 1100, 720),
            front_rows_first=True)
        self.assertEqual([item["index"] for item in ranked], [0])


if __name__ == "__main__":
    unittest.main()
