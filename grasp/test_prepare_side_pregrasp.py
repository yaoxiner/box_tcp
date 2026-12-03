"""Check side pregrasp offsets, arm masks and visual freshness without ROS motion."""

import json
import math
import tempfile
import unittest
from pathlib import Path

import yaml

from prepare_side_pregrasp import prepare, validate_visual_age
from dual_side_pregrasp import check_start_tcp
from profile import load_profiles


CONFIG = Path(__file__).parent / "config/boxes.yaml"
ROOT = math.sqrt(0.5)


class SidePregraspTests(unittest.TestCase):
    def test_global_model_height_threshold_is_140_mm(self):
        rule = load_profiles(CONFIG)["grasp_geometry"]["small"]
        self.assertEqual(rule["mode"], "model_height_threshold")
        self.assertAlmostEqual(rule["min_model_height_m"], 0.140)
        self.assertNotIn("min_depth_height_m", rule)

    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.directory = Path(self.temp.name)
        self.center = [0.7, -0.05, 0.6]
        self.orientation = {
            "frame": "zj_humanoid/BASE", "box_id": "box_060x025x140",
            "visual_stamp": 1000.0, "tf_stamp_range": [1000.01],
            "grasp_mode": "side", "face_down": "small", "contact_face": "large",
            "box_center_base_m": self.center,
            "candidates": [
                {"box_side_outward_base": [0, -1, 0],
                 "hand_approach_base": [0, 1, 0],
                 "finger_opposition_axis_base": [-1, 0, 0],
                 "tcp_quaternion_xyzw_axis_aligned_test": [ROOT, 0, 0, ROOT]},
                {"box_side_outward_base": [0, 1, 0],
                 "hand_approach_base": [0, -1, 0],
                 "finger_opposition_axis_base": [-1, 0, 0],
                 "tcp_quaternion_xyzw_axis_aligned_test": [-ROOT, 0, 0, ROOT]},
            ],
        }
        self.write("scan.json", {"status": "ready_for_manual_offset_test",
                                 "box_id": "box_060x025x140", "selected_arm": "right",
                                 "visual_stamp": 1000.0,
                                 "box_center_base_m": self.center})
        self.write("summary.json", {"status": "valid", "pose_quality": {"accepted": True}})
        self.write("grasp_plan.json", {"status": "valid", "box_id": "box_060x025x140",
                                       "grasp_mode": "side", "dimensions_xyz_m": [0.06,0.025,0.14],
                                       "face_label_by_normal_axis": ["medium","large","small"],
                                       "face_down_from_pose": "small", "contact_face": "large",
                                       "opposed_face_distance_m":0.025,"expected_height_m":0.14})
        self.write("orientation.json", self.orientation)
        self.write("side_selection.json", {"status": "selected", "selected_arm": "right",
                                           "selected_candidate_index": 0,
                                           "box_horizontal_yaw_deg": -0.6226192016488927})

    def write(self, name, value):
        (self.directory / name).write_text(json.dumps(value))

    def test_right_offset_and_trial_orientation(self):
        result = prepare(self.directory / "scan.json", CONFIG)
        for actual, expected in zip(result["target_tcp_position_base_m"],
                                    [0.646807146, -0.173233257, 0.75]):
            self.assertAlmostEqual(actual, expected)
        self.assertAlmostEqual(result["side_offset_plan"]["contact_face_entry_span_m"], 0.06)
        self.assertEqual(result["side_offset_plan"]["contact_face_model_axis_indices"],
                         {"pinch":1,"entry":0,"up":2})
        self.assertEqual(result["side_offset_plan"]["contact_faces_half_width_base_m"],
                         [0.0,-0.03,0.0])
        self.assertEqual(result["arm_type"], 11)
        self.assertEqual(result["request_pose_order"], ["left_target", "right_target"])
        self.assertEqual(result["target_tcp_poses_base"]["right"]["position_m"],
                         result["target_tcp_position_base_m"])
        self.assertEqual(result["target_tcp_poses_base"]["left"]["position_m"],
                         result["recorded_start_tcp_pose_base"]["left"]["position_m"])
        self.assertAlmostEqual(result["tcp_axis_alignment_error_deg"], 0, places=5)
        self.assertEqual(result["orientation_offset_trial"]["base_z_yaw_deg"], -40)

    def test_wider_contact_faces_move_side_target_by_half_extra_width(self):
        original=prepare(self.directory/"scan.json",CONFIG)
        config=yaml.safe_load(CONFIG.read_text())
        config["boxes"]["box_060x025x140"]["dimensions_m"]=[0.08,0.025,0.14]
        config_path=self.directory/"boxes.yaml"
        config_path.write_text(yaml.safe_dump(config))
        plan_path=self.directory/"grasp_plan.json"
        plan=json.loads(plan_path.read_text())
        plan["dimensions_xyz_m"]=[0.08,0.025,0.14]
        plan_path.write_text(json.dumps(plan))
        changed=prepare(self.directory/"scan.json",config_path)
        old=original["target_tcp_position_base_m"]
        new=changed["target_tcp_position_base_m"]
        self.assertAlmostEqual(new[0],old[0])
        self.assertAlmostEqual(new[1],old[1]-0.01)
        self.assertAlmostEqual(new[2],old[2])

    def test_all_three_model_half_sizes_change_side_target(self):
        original=prepare(self.directory/"scan.json",CONFIG)
        config=yaml.safe_load(CONFIG.read_text())
        config["boxes"]["box_060x025x140"]["dimensions_m"]=[0.08,0.035,0.16]
        config_path=self.directory/"boxes.yaml"
        config_path.write_text(yaml.safe_dump(config))
        plan_path=self.directory/"grasp_plan.json"
        plan=json.loads(plan_path.read_text())
        plan["dimensions_xyz_m"]=[0.08,0.035,0.16]
        plan["opposed_face_distance_m"]=0.035
        plan["expected_height_m"]=0.16
        plan_path.write_text(json.dumps(plan))
        changed=prepare(self.directory/"scan.json",config_path)
        old=original["target_tcp_position_base_m"]
        new=changed["target_tcp_position_base_m"]
        for actual,expected in zip([a-b for a,b in zip(new,old)],[-0.005,-0.01,0.01]):
            self.assertAlmostEqual(actual,expected)
        self.assertEqual(changed["side_offset_plan"]["contact_face_dimensions_m"],
                         [0.035,0.08,0.16])

    def test_left_needs_own_quaternion_and_uses_left_offset(self):
        self.write("scan.json", {"status": "left_hand_orientation_pending",
                                 "box_id": "box_060x025x140", "selected_arm": "left",
                                 "visual_stamp": 1000.0,
                                 "box_center_base_m": self.center})
        self.write("side_selection.json", {"status": "selected", "selected_arm": "left",
                                           "selected_candidate_index": 1,
                                           "box_horizontal_yaw_deg": 0.6226192016488927})
        with self.assertRaisesRegex(ValueError, "left-hand TCP demonstration"):
            prepare(self.directory / "scan.json", CONFIG)
        result = prepare(self.directory / "scan.json", CONFIG,
                         left_quaternion=[-ROOT, 0, 0, ROOT])
        for actual, expected in zip(result["target_tcp_position_base_m"],
                                    [0.656807146, 0.083233257, 0.76]):
            self.assertAlmostEqual(actual, expected)
        self.assertEqual(result["arm_type"], 11)
        self.assertEqual(result["target_tcp_poses_base"]["left"]["position_m"],
                         result["target_tcp_position_base_m"])
        self.assertEqual(result["target_tcp_poses_base"]["right"]["position_m"],
                         result["recorded_start_tcp_pose_base"]["right"]["position_m"])

    def test_start_tcp_guard_rejects_moved_arm(self):
        start = {"position_m": [0.3, 0.35, 0.7], "quaternion_xyzw": [0, 0, 0, 1]}
        current = {"position": [0.3, 0.35, 0.7], "quaternion_xyzw": [0, 0, 0, 1]}
        self.assertEqual(check_start_tcp(current, start, 0.03, 10)["position_error_m"], 0)
        current["position"] = [0.34, 0.35, 0.7]
        with self.assertRaisesRegex(ValueError, "moved from recorded start"):
            check_start_tcp(current, start, 0.03, 10)

    def test_stale_scan_is_rejected_before_motion(self):
        with self.assertRaisesRegex(ValueError, "stale"):
            validate_visual_age(1000.0, 60.0, now=1061.0)
        self.assertEqual(validate_visual_age(1000.0, 60.0, now=1060.0), 60.0)

    def test_manual_offset_override_is_box_relative(self):
        result = prepare(self.directory / "scan.json", CONFIG,
                         offset_override=[-0.08, -0.12, 0.09])
        for actual, expected in zip(result["target_tcp_position_base_m"],
                                    [0.62, -0.17, 0.69]):
            self.assertAlmostEqual(actual, expected)


if __name__ == "__main__":
    unittest.main()
