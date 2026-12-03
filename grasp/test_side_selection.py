"""Check side grasp hand selection from box geometry."""

import copy
import unittest
from pathlib import Path

from profile import load_profiles
from side_selection import select_side_arm


class SideSelectionTests(unittest.TestCase):
    def setUp(self):
        self.original_box = load_profiles(Path(__file__).parent / "config/boxes.yaml")["boxes"]["box_085x037x062"]
        self.box = copy.deepcopy(self.original_box)
        self.box["dimensions_m"][0] = 0.140
        self.box["faces"]["small"]["box_height_m"] = 0.140
        self.box["faces"]["small"]["grasp_mode"] = "side"
        self.orientation = {
            "frame": "zj_humanoid/BASE",
            "box_id": "box_085x037x062",
            "face_down": "small",
            "grasp_mode": "side",
            "box_center_base_m": [0.54, -0.1, 0.44],
            "candidates": [
                {"approach_base": [-0.3, 0.954, 0]},
                {"approach_base": [0.3, -0.954, 0]},
            ],
        }

    def test_real_85_mm_box_rejects_side_selection(self):
        with self.assertRaisesRegex(ValueError, "disagrees with box profile"):
            select_side_arm(self.orientation, self.original_box)

    def test_left_end_nearer_selects_left_arm(self):
        result = select_side_arm(self.orientation, self.box)
        self.assertEqual(result["selected_arm"], "left")
        self.assertLess(result["box_horizontal_yaw_deg"], 0)
        self.assertEqual(result["selected_candidate_index"], 0)
        self.assertLess(result["selected_hand_approach_base"][1], 0)

    def test_right_end_nearer_selects_right_arm(self):
        self.orientation["candidates"][0]["approach_base"] = [0.3, 0.954, 0]
        self.orientation["candidates"][1]["approach_base"] = [-0.3, -0.954, 0]
        result = select_side_arm(self.orientation, self.box)
        self.assertEqual(result["selected_arm"], "right")
        self.assertGreater(result["box_horizontal_yaw_deg"], 0)
        self.assertEqual(result["selected_candidate_index"], 1)
        self.assertGreater(result["selected_hand_approach_base"][1], 0)

    def test_signed_angle_for_horizontal_and_45_degree_placements(self):
        self.orientation["side_span_m"] = 0.060
        for right_x, expected_yaw in ((0.0, 0.0), (-1.0, 45.0), (1.0, -45.0)):
            self.orientation["candidates"] = [
                {"approach_base": [-right_x, 1.0, 0.0]},
                {"approach_base": [right_x, -1.0, 0.0]},
            ]
            result = select_side_arm(self.orientation, self.box)
            self.assertAlmostEqual(result["box_horizontal_yaw_deg"], expected_yaw)

    def test_small_depth_difference_is_a_tie(self):
        self.orientation["candidates"][0]["approach_base"] = [-0.03282, 0.999306, 0]
        self.orientation["candidates"][1]["approach_base"] = [0.03282, -0.999306, 0]
        result = select_side_arm(self.orientation, self.box)
        self.assertEqual(result["status"], "near_tie")
        self.assertIsNone(result["selected_arm"])
        self.assertAlmostEqual(result["right_minus_left_x_m"], 0.002035, places=5)
        preferred = select_side_arm(self.orientation, self.box, tie_arm="right")
        self.assertEqual(preferred["selected_arm"], "right")
        self.assertEqual(preferred["selection_reason"], "tie_preference")


if __name__ == "__main__":
    unittest.main()
