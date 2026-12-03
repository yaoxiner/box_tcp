"""Check WA2 top-grasp frame conversion and motion gates without ROS."""

import json
import tempfile
import time
import unittest
from pathlib import Path

from mpc_top_motion import validate_plan
from mpc_top_plan import build
from test_top_plan import TopPlanTest


CONFIG = Path(__file__).parent / "config/boxes.yaml"


class MPCTopPlanTest(unittest.TestCase):
    def test_both_arm_targets_keep_xy_and_add_wa2_z(self):
        for y, expected_arm in ((-0.1, "right"), (0.1, "left")):
            with self.subTest(arm=expected_arm), tempfile.TemporaryDirectory() as temp:
                run_dir = Path(temp)
                TopPlanTest().fixture(run_dir, y)
                if expected_arm == "left":
                    orientation_path = run_dir / "orientation.json"
                    orientation = json.loads(orientation_path.read_text())
                    orientation["candidates"][0]["finger_opposition_axis_base"] = [1, 1, 0]
                    orientation_path.write_text(json.dumps(orientation))
                plan = build(run_dir, CONFIG)
                self.assertEqual(plan["selected_arm"], expected_arm)
                self.assertEqual(plan["standby_arm"], "left" if expected_arm == "right" else "right")
                self.assertEqual(plan["standby_mpc_base"], plan["initial_mpc_tcp"][plan["standby_arm"]])
                for stage in ("observation", "pregrasp", "grasp", "lift"):
                    sdk = plan[f"{stage}_sdk_base"]
                    mpc = plan[f"{stage}_mpc_base"]
                    self.assertEqual(mpc["position_m"][:2], sdk["position_m"][:2])
                    self.assertAlmostEqual(mpc["position_m"][2] - sdk["position_m"][2], 0.35)
                    self.assertEqual(mpc["quaternion_xyzw"], sdk["quaternion_xyzw"])
                self.assertEqual(len(plan["initial_mpc_joint_positions_rad"]), 23)

    def test_motion_gate_rejects_short_height_and_wrong_face(self):
        with tempfile.TemporaryDirectory() as temp:
            run_dir = Path(temp)
            TopPlanTest().fixture(run_dir, -0.1)
            plan = build(run_dir, CONFIG)
            plan["source_visual_stamp"] = time.time()
            validate_plan(plan, 120)
            plan["box_height_m"] = 0.039999
            with self.assertRaisesRegex(ValueError, "below 40 mm"):
                validate_plan(plan, 120)
            plan["box_height_m"] = 0.06
            plan["face_down"] = "large"
            with self.assertRaisesRegex(ValueError, "medium face down"):
                validate_plan(plan, 120)


if __name__ == "__main__":
    unittest.main()
