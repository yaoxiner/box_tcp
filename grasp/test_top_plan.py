"""Check CAD-derived top approach and arm choice without ROS motion."""

import json
import math
import tempfile
import unittest
from pathlib import Path

import yaml

from left_trial_orientation import rotate
from top_plan import build, choose_top_arm, rotate_xy_correction


CONFIG = Path(__file__).parent / "config/boxes.yaml"


def load_template():
    return yaml.safe_load(CONFIG.read_text())["robot"]["top_face_frame_template"]


class TopPlanTest(unittest.TestCase):
    def fixture(self, directory, y):
        files = {
            "summary.json": {"status": "valid", "pose_quality": {"accepted": True,
                                 "metrics": {"silhouette_iou": 0.9}}},
            "grasp_plan.json": {"status": "valid", "box_id": "box_060x025x140",
                                "grasp_mode": "top", "face_down_from_pose": "medium",
                                "contact_face": "large", "dimensions_xyz_m": [0.06, 0.025, 0.14],
                                "face_label_by_normal_axis": ["medium","large","small"],
                                "expected_height_m": 0.06, "opposed_face_distance_m": 0.025},
            "orientation.json": {"frame": "zj_humanoid/BASE", "box_id": "box_060x025x140",
                                 "grasp_mode": "top", "face_down": "medium",
                                 "contact_face": "large", "visual_stamp": 100.0,
                                 "tf_stamp_range": [99.9, 100.1],
                                 "box_center_base_m": [0.6, y, 0.55],
                                 "candidates": [{"top_face_outward_base": [0, 0, 1],
                                                 "finger_opposition_axis_base": [1, 0, 0],
                                                 "tcp_quaternion_xyzw_axis_aligned_test": [0, 0, 0, 1]}]},
            "metadata.json": {"color_stamp": 100.0},
        }
        for name, data in files.items():
            (directory / name).write_text(json.dumps(data))

    def test_medium_face_25mm_right(self):
        with tempfile.TemporaryDirectory() as temp:
            directory = Path(temp)
            self.fixture(directory, -0.1)
            plan = build(directory, CONFIG)
            self.assertEqual(plan["selected_arm"], "right")
            self.assertAlmostEqual(plan["finger_gap_m"], 0.025)
            self.assertEqual(plan["contact_face_model_axis_indices"],
                             {"pinch":1,"tangent":2,"up":0})
            self.assertAlmostEqual(plan["nominal_pregrasp_tcp_base"]["position_m"][2], 0.73)
            self.assertAlmostEqual(plan["observation_tcp_base"]["position_m"][2], 0.83, places=3)
            self.assertEqual([round(a-b, 9) for a,b in zip(
                plan["contact_face_pregrasp_offset_m"],
                plan["contact_face_observation_offset_m"])],
                [round(a-b, 9) for a,b in zip(load_template()["pregrasp_offset_face_m"],
                                                load_template()["observation_offset_face_m"])])
            self.assertAlmostEqual(plan["pregrasp_tcp_base"]["position_m"][0], 0.55, places=3)
            self.assertAlmostEqual(plan["pregrasp_tcp_base"]["position_m"][2], 0.78, delta=0.002)
            self.assertEqual(plan["observation_tcp_base"]["quaternion_xyzw"],
                             plan["pregrasp_tcp_base"]["quaternion_xyzw"])
            self.assertAlmostEqual(plan["grasp_from_pregrasp_base_m"][2], -0.12, places=3)
            for actual,expected in zip(plan["contact_face_grasp_offset_m"],
                                       load_template()["grasp_offset_face_m"]):
                self.assertAlmostEqual(actual,expected)
            self.assertAlmostEqual(plan["grasp_tcp_base"]["position_m"][2], 0.66, places=2)
            self.assertAlmostEqual(plan["lift_tcp_base"]["position_m"][2], 0.86, places=2)
            self.assertTrue(plan["hand_sample_available"])
            self.assertEqual(plan["finger_opposition_axis_base"], [1, 0, 0])
            axis = rotate(plan["pregrasp_tcp_base"]["quaternion_xyzw"], [0, 0, -1])
            self.assertAlmostEqual(axis[0], math.sin(math.radians(40)), delta=0.01)
            self.assertLess(axis[2], -0.7)
            self.assertAlmostEqual(plan["away_from_robot_tilt_deg"], 40.0)

    def test_top_tilt_can_be_zeroed_for_comparison(self):
        with tempfile.TemporaryDirectory() as temp:
            directory = Path(temp)
            self.fixture(directory, -0.1)
            zero = build(directory, CONFIG, away_tilt_deg=0.0)
            axis=rotate(zero["pregrasp_tcp_base"]["quaternion_xyzw"],[0,0,-1])
            self.assertLess(abs(axis[0]),0.01)
            self.assertLess(axis[2],-0.99)
            self.assertEqual(zero["tilted_hand_approach_base"], [0, 0, -1])

    def test_face_width_and_yaw_move_tcp_with_contact_faces(self):
        with tempfile.TemporaryDirectory() as temp:
            directory=Path(temp)
            self.fixture(directory,-0.1)
            original=build(directory,CONFIG)
            config=yaml.safe_load(CONFIG.read_text())
            config["boxes"]["box_060x025x140"]["dimensions_m"]=[0.08,0.025,0.14]
            config_path=directory/"boxes.yaml"
            config_path.write_text(yaml.safe_dump(config))
            grasp_path=directory/"grasp_plan.json"
            grasp=json.loads(grasp_path.read_text())
            grasp["dimensions_xyz_m"]=[0.08,0.025,0.14]
            grasp["expected_height_m"]=0.08
            grasp_path.write_text(json.dumps(grasp))
            orientation_path=directory/"orientation.json"
            orientation=json.loads(orientation_path.read_text())
            orientation["candidates"][0]["finger_opposition_axis_base"]=[0,1,0]
            orientation_path.write_text(json.dumps(orientation))
            changed=build(directory,config_path)
            a=original["contact_face_upper_edge_midpoint_base_m"]
            b=changed["contact_face_upper_edge_midpoint_base_m"]
            self.assertAlmostEqual(b[2]-a[2],0.01)
            for stage in ("observation","pregrasp","grasp"):
                old=[x-y for x,y in zip(original[f"{stage}_tcp_base"]["position_m"],a)]
                new=[x-y for x,y in zip(changed[f"{stage}_tcp_base"]["position_m"],b)]
                for actual,expected in zip(new,[-old[1],old[0],old[2]]):
                    self.assertAlmostEqual(actual,expected)
            old_axis=rotate(original["grasp_tcp_base"]["quaternion_xyzw"],[0,0,-1])
            new_axis=rotate(changed["grasp_tcp_base"]["quaternion_xyzw"],[0,0,-1])
            for actual,expected in zip(new_axis,[-old_axis[1],old_axis[0],old_axis[2]]):
                self.assertAlmostEqual(actual,expected)

    def test_all_three_model_half_sizes_change_top_tcp(self):
        with tempfile.TemporaryDirectory() as temp:
            directory=Path(temp)
            self.fixture(directory,-0.1)
            original=build(directory,CONFIG)
            config=yaml.safe_load(CONFIG.read_text())
            config["boxes"]["box_060x025x140"]["dimensions_m"]=[0.08,0.035,0.16]
            config_path=directory/"boxes.yaml"
            config_path.write_text(yaml.safe_dump(config))
            grasp_path=directory/"grasp_plan.json"
            grasp=json.loads(grasp_path.read_text())
            grasp["dimensions_xyz_m"]=[0.08,0.035,0.16]
            grasp["expected_height_m"]=0.08
            grasp["opposed_face_distance_m"]=0.035
            grasp_path.write_text(json.dumps(grasp))
            changed=build(directory,config_path)
            for stage in ("pregrasp","grasp"):
                old=original[f"{stage}_tcp_base"]["position_m"]
                new=changed[f"{stage}_tcp_base"]["position_m"]
                for actual,expected in zip([a-b for a,b in zip(new,old)],[-0.005,0.01,0.01]):
                    self.assertAlmostEqual(actual,expected)
            self.assertEqual(changed["contact_face_dimensions_m"],[0.035,0.16,0.08])

    def test_recorded_right_reference_pose_is_preserved(self):
        with tempfile.TemporaryDirectory() as temp:
            directory=Path(temp)
            self.fixture(directory,-0.06545105206208728)
            template=load_template()
            orientation_path=directory/"orientation.json"
            orientation=json.loads(orientation_path.read_text())
            orientation["box_center_base_m"]=[0.6427656877355626,-0.06545105206208728,
                                               0.5541232914898147]
            orientation["candidates"][0]["top_face_outward_base"]=template[
                "reference_top_face_outward_base"]
            orientation["candidates"][0]["finger_opposition_axis_base"]=template[
                "reference_pinch_axis_base"]
            orientation_path.write_text(json.dumps(orientation))
            plan=build(directory,CONFIG)
            for actual,expected in zip(plan["pregrasp_tcp_base"]["position_m"],
                                       [0.5952035082013439,-0.06927420648758892,
                                        0.7840661727649998]):
                self.assertAlmostEqual(actual,expected)
            for actual,expected in zip(plan["grasp_tcp_base"]["position_m"],
                                       [0.5952035082013439,-0.06927420648758892,
                                        0.6640661727649998]):
                self.assertAlmostEqual(actual,expected)
            self.assertEqual(plan["grasp_tcp_base"]["quaternion_xyzw"],
                             template["right_tcp_quaternion_xyzw"])

    def test_symmetric_pinch_axis_flip_keeps_same_top_target(self):
        with tempfile.TemporaryDirectory() as temp:
            directory = Path(temp)
            self.fixture(directory, -0.1)
            normal = build(directory, CONFIG)
            orientation_path = directory / "orientation.json"
            orientation = json.loads(orientation_path.read_text())
            orientation["candidates"][0]["finger_opposition_axis_base"] = [-1, 0, 0]
            orientation_path.write_text(json.dumps(orientation))
            flipped = build(directory, CONFIG)
            self.assertTrue(flipped["pinch_axis_flipped_for_reference"])
            for stage in ("observation", "pregrasp", "grasp", "lift"):
                self.assertEqual(flipped[f"{stage}_tcp_base"], normal[f"{stage}_tcp_base"])

    def test_left_selection_and_wrong_mode_rejected(self):
        with tempfile.TemporaryDirectory() as temp:
            directory = Path(temp)
            self.fixture(directory, 0.1)
            self.assertEqual(build(directory, CONFIG)["selected_arm"], "right")
            orientation_path = directory / "orientation.json"
            orientation = json.loads(orientation_path.read_text())
            orientation["candidates"][0]["finger_opposition_axis_base"] = [1, 1, 0]
            orientation_path.write_text(json.dumps(orientation))
            self.assertEqual(build(directory, CONFIG)["selected_arm"], "left")
            grasp_path = directory / "grasp_plan.json"
            grasp = json.loads(grasp_path.read_text())
            grasp["grasp_mode"] = "side"
            grasp_path.write_text(json.dumps(grasp))
            with self.assertRaises(ValueError):
                build(directory, CONFIG)

    def test_top_arm_follows_which_lateral_end_is_nearer(self):
        center = [0.6, -0.1, 0.55]
        positive = [math.sqrt(0.5), math.sqrt(0.5), 0]
        negative = [math.sqrt(0.5), -math.sqrt(0.5), 0]
        left = choose_top_arm(center, positive, 0.025, "right", 0.005)
        right = choose_top_arm(center, negative, 0.025, "right", 0.005)
        tie = choose_top_arm(center, [1, 0, 0], 0.025, "right", 0.005)
        depth_tie = choose_top_arm(center, [0.01, math.sqrt(1-0.01**2), 0],
                                   0.025, "right", 0.005)
        self.assertEqual((left["selected_arm"], left["selection_reason"]),
                         ("left", "near_right_end"))
        self.assertEqual((right["selected_arm"], right["selection_reason"]),
                         ("right", "near_left_end"))
        self.assertEqual((tie["selected_arm"], tie["selection_reason"]),
                         ("right", "near_tie"))
        self.assertEqual((depth_tie["selected_arm"], depth_tie["selection_reason"]),
                         ("right", "near_tie"))
        self.assertGreater(left["far_end_base_m"][1], left["near_end_base_m"][1])
        self.assertLess(right["far_end_base_m"][1], right["near_end_base_m"][1])

    def test_left_top_tcp_adds_rotated_side_trial_correction(self):
        with tempfile.TemporaryDirectory() as temp:
            directory = Path(temp)
            self.fixture(directory, -0.1)
            orientation_path = directory / "orientation.json"
            orientation = json.loads(orientation_path.read_text())
            orientation["candidates"][0]["finger_opposition_axis_base"] = [1, 1, 0]
            orientation_path.write_text(json.dumps(orientation))
            left = build(directory, CONFIG)
            right = build(directory, CONFIG, arm="right")
            template = load_template()
            expected = rotate_xy_correction(
                [0.01, 0.01, 0.01], template["reference_pinch_axis_base"],
                left["finger_opposition_axis_base"])
            self.assertEqual(left["selected_arm"], "left")
            self.assertEqual(left["left_tcp_correction_base_m"], expected)
            for stage in ("observation", "pregrasp", "grasp", "lift"):
                actual = [a-b for a,b in zip(left[f"{stage}_tcp_base"]["position_m"],
                                               right[f"{stage}_tcp_base"]["position_m"])]
                for a,b in zip(actual, expected):
                    self.assertAlmostEqual(a,b)

    def test_saved_top_plan_below_forty_mm_is_rejected(self):
        with tempfile.TemporaryDirectory() as temp:
            directory = Path(temp)
            self.fixture(directory, 0.1)
            config = yaml.safe_load(CONFIG.read_text())
            config["boxes"]["box_060x025x140"]["dimensions_m"] = [0.039, 0.025, 0.080]
            config_path = directory / "boxes.yaml"
            config_path.write_text(yaml.safe_dump(config))
            grasp_path = directory / "grasp_plan.json"
            grasp = json.loads(grasp_path.read_text())
            grasp["dimensions_xyz_m"] = [0.039, 0.025, 0.080]
            grasp["expected_height_m"] = 0.039
            grasp["opposed_face_distance_m"] = 0.025
            grasp_path.write_text(json.dumps(grasp))
            with self.assertRaisesRegex(ValueError, "below the 40 mm top-grasp minimum"):
                build(directory, config_path)

    def test_legacy_small_face_top_plan_is_rejected_by_current_rule(self):
        with tempfile.TemporaryDirectory() as temp:
            directory = Path(temp)
            self.fixture(directory, -0.1)
            grasp_path = directory / "grasp_plan.json"
            grasp = json.loads(grasp_path.read_text())
            grasp["face_down_from_pose"] = "small"
            grasp["expected_height_m"] = 0.14
            grasp_path.write_text(json.dumps(grasp))
            orientation_path = directory / "orientation.json"
            orientation = json.loads(orientation_path.read_text())
            orientation["face_down"] = "small"
            orientation_path.write_text(json.dumps(orientation))
            with self.assertRaisesRegex(ValueError, "requires a side grasp"):
                build(directory, CONFIG)

    def test_occluded_silhouette_is_not_a_motion_plan(self):
        with tempfile.TemporaryDirectory() as temp:
            directory = Path(temp)
            self.fixture(directory, -0.1)
            summary_path = directory / "summary.json"
            summary = json.loads(summary_path.read_text())
            summary["pose_quality"]["metrics"]["silhouette_iou"] = 0.5
            summary_path.write_text(json.dumps(summary))
            with self.assertRaisesRegex(ValueError, "silhouette IoU"):
                build(directory, CONFIG)


if __name__ == "__main__":
    unittest.main()
