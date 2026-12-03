"""Checks for standoff offsets and live-motion input guards."""

import copy
import unittest
from unittest.mock import patch
from pathlib import Path

from observe_pose import (check_freshness, execute, prepare,
                          tcp_axis_to_side_approach_angle_deg, tcp_to_box_angle_deg)
from profile import load_profiles


class ObservePoseTests(unittest.TestCase):
    def setUp(self):
        self.orientation = {
            "frame": "zj_humanoid/BASE",
            "box_id": "box_085x037x062",
            "face_down": "small",
            "grasp_mode": "side",
            "contact_face": "large",
            "box_center_base_m": [0.54, -0.11, 0.44],
            "visual_stamp": 100.0,
            "tf_stamp_range": [101.0, 101.0],
            "candidates": [{
                "approach_base": [0, 1, 0],
                "tcp_minus_z_base_provisional": [0.7, 0.7, 0],
                "tcp_quaternion_xyzw_provisional": [0, 0, 1, 0],
            }, {
                "approach_base": [0, -1, 0],
                "tcp_minus_z_base_provisional": [0.7, -0.7, 0],
                "tcp_quaternion_xyzw_provisional": [0, 0, 0, 1],
                "tcp_quaternion_xyzw_axis_aligned_test": [0.7071067812, 0, 0, 0.7071067812],
            }],
        }
        self.original_box = load_profiles(Path(__file__).parent / "config/boxes.yaml")["boxes"]["box_085x037x062"]
        # Exercise generic side-grasp geometry with an eligible 140 mm fixture;
        # the real 85 mm box is now top-grasp only.
        self.box = copy.deepcopy(self.original_box)
        self.box["dimensions_m"][0] = 0.140
        self.box["faces"]["small"]["box_height_m"] = 0.140
        self.box["faces"]["small"]["grasp_mode"] = "side"

    def test_real_85_mm_box_rejects_side_request(self):
        with self.assertRaisesRegex(ValueError, "disagrees with box profile"):
            prepare(self.orientation, "right", self.original_box, 1)

    def test_right_standoff_is_in_base_frame(self):
        request = prepare(self.orientation, "right", self.box, 1)
        for actual, expected in zip(request["target_tcp_position_base_m"], [0.44, -0.11, 0.64]):
            self.assertAlmostEqual(actual, expected)
        self.assertEqual(request["service"], "/zj_humanoid/upperlimb/movej_by_pose/right_arm")
        self.assertEqual(request["box_side_outward_base"], [0, -1, 0])
        self.assertEqual(request["hand_approach_base"], [0, 1, 0])
        self.assertAlmostEqual(request["target_tcp_quaternion_xyzw"][0], 0.7071067812)

    def test_right_arm_uses_right_side_normal(self):
        with self.assertRaisesRegex(ValueError, "own side"):
            prepare(self.orientation, "right", self.box, 0)

    def test_candidate_must_be_selected_explicitly(self):
        with self.assertRaisesRegex(ValueError, "--candidate-index"):
            prepare(self.orientation, "right", self.box, None)

    def test_tcp_axis_away_from_box_is_rejected_before_ros(self):
        prepared = {
            "grasp_mode": "side",
            "box_side_outward_base": [0.032819063, -0.999306416, 0.017595324],
            "box_center_base_m": [0.5422401771, -0.1087753955, 0.4417415447],
            "target_tcp_position_base_m": [0.36, -0.25, 0.64],
            "target_tcp_quaternion_xyzw": [0.5412825133, -0.4645545206,
                                            -0.4736624539, -0.5165716000],
        }
        self.assertAlmostEqual(tcp_to_box_angle_deg(prepared), 117.124, places=2)
        self.assertAlmostEqual(tcp_axis_to_side_approach_angle_deg(prepared), 180, places=2)
        with self.assertRaisesRegex(ValueError, "requested side approach"):
            execute(prepared)

    def test_pointing_at_center_is_not_the_side_approach(self):
        prepared = {
            "grasp_mode": "side",
            "box_side_outward_base": [0.032819063, -0.999306416, 0.017595324],
            "box_center_base_m": [0.5422401771, -0.1087753955, 0.4417415447],
            "target_tcp_position_base_m": [0.36, -0.25, 0.64],
            "target_tcp_quaternion_xyzw": [0.3319525415, 0.2525987976,
                                            -0.9088109852, 0.0079969329],
        }
        self.assertAlmostEqual(tcp_to_box_angle_deg(prepared), 0, places=2)
        self.assertGreater(tcp_axis_to_side_approach_angle_deg(prepared), 60)
        with self.assertRaisesRegex(ValueError, "requested side approach"):
            execute(prepared)

    def test_explicit_base_z_yaw_tilts_axis_toward_positive_x(self):
        prepared = {
            "grasp_mode": "side",
            "box_side_outward_base": [0.032819063, -0.999306416, 0.017595324],
            "box_center_base_m": [0.5422401771, -0.1087753955, 0.4417415447],
            "target_tcp_position_base_m": [0.26, -0.18, 0.75],
            "target_tcp_quaternion_xyzw": [0.2996458345, -0.6335729729,
                                            0.3190461194, 0.6379711871],
            "base_z_yaw_deg": -40,
        }
        self.assertLess(tcp_axis_to_side_approach_angle_deg(prepared), 0.001)
        prepared["base_z_yaw_deg"] = 0
        self.assertAlmostEqual(tcp_axis_to_side_approach_angle_deg(prepared), 40, places=1)

    def test_left_requires_own_orientation(self):
        with self.assertRaisesRegex(ValueError, "Left-hand TCP orientation"):
            prepare(self.orientation, "left", self.box, 0)

    def test_profile_has_eight_arm_and_six_hand_joints(self):
        data = load_profiles(Path(__file__).parent / "config/boxes.yaml")
        self.assertEqual(len(data["robot"]["arm_joint_order"]["right"]), 8)
        self.assertEqual(len(data["robot"]["hand_joint_order"]), 6)
        self.assertIsNone(self.original_box["faces"]["small"]["right"]["hand6_contact_q_rad"])

    def test_only_relative_orientation_trial_is_saved_for_next_session(self):
        record = self.original_box["faces"]["small"]["right"]
        self.assertEqual(record["orientation_offset_trial"]["tcp_local_z_roll_deg"], 180.0)
        self.assertEqual(record["orientation_offset_trial"]["base_z_yaw_deg"], -40.0)
        self.assertEqual(record["orientation_offset_trial"]["status"], "archived_side_trial")
        self.assertNotIn("target_tcp_position_base_m", record["orientation_offset_trial"])
        self.assertFalse(record["verified_grasp"])

    @patch("observe_pose.time.time", return_value=120.0)
    def test_stale_and_mismatched_frames_are_rejected(self, unused_time):
        with self.assertRaisesRegex(ValueError, "stale"):
            check_freshness(self.orientation, {"color_stamp": 100.0}, 10, 5)
        with self.assertRaisesRegex(ValueError, "different frames"):
            check_freshness(self.orientation, {"color_stamp": 101.0}, 30, 5)


if __name__ == "__main__":
    unittest.main()
