"""Check continuation from a reached top observation without ROS calls."""

import json
import tempfile
import unittest
from pathlib import Path

from top_motion import check_grasp_step_start, check_observation_start
from top_plan import build
from test_top_plan import CONFIG, TopPlanTest


class TopMotionContinuationTest(unittest.TestCase):
    def test_grasp_step_requires_reached_previous_point_and_current_tcp(self):
        with tempfile.TemporaryDirectory() as temp:
            directory = Path(temp)
            TopPlanTest().fixture(directory, -0.1)
            plan = build(directory, CONFIG)
            arm, standby = plan["selected_arm"], plan["standby_arm"]
            target = plan["grasp_tcp_base"]
            old_position = [*target["position_m"][:2], target["position_m"][2] + 0.02]
            previous = {"status": "reached", "stage": "grasp", "arm": arm,
                        "source_visual_stamp": plan["source_visual_stamp"],
                        "target_tcp_position_base_m": old_position,
                        "target_tcp_quaternion_xyzw": target["quaternion_xyzw"],
                        "tcp_after": {"position": old_position,
                                      "quaternion_xyzw": target["quaternion_xyzw"]}}
            standby_start = plan["start_tcp_poses_base"][standby]
            current = {arm: previous["tcp_after"],
                       standby: {"position": standby_start["position_m"],
                                 "quaternion_xyzw": standby_start["quaternion_xyzw"]}}
            self.assertAlmostEqual(check_grasp_step_start(plan, previous, current)[2], -0.02)
            current[arm] = {**current[arm], "position": [old_position[0] + 0.02,
                                                        *old_position[1:]]}
            with self.assertRaisesRegex(ValueError, "moved from the saved grasp"):
                check_grasp_step_start(plan, previous, current)
            current[arm] = previous["tcp_after"]
            previous["status"] = "service_failed"
            with self.assertRaisesRegex(ValueError, "does not support this downward adjustment"):
                check_grasp_step_start(plan, previous, current)

    def test_reached_observation_can_continue_and_moved_tcp_cannot(self):
        with tempfile.TemporaryDirectory() as temp:
            directory = Path(temp)
            TopPlanTest().fixture(directory, -0.1)
            plan = build(directory, CONFIG)
            arm, standby = plan["selected_arm"], plan["standby_arm"]
            observed = plan["observation_tcp_base"]
            record = {"status": "reached", "arm": arm,
                      "source_visual_stamp": plan["source_visual_stamp"],
                      "execution": {"service_success": True},
                      "target_tcp_position_base_m": observed["position_m"],
                      "target_tcp_quaternion_xyzw": observed["quaternion_xyzw"],
                      "tcp_after": {"position": observed["position_m"],
                                    "quaternion_xyzw": observed["quaternion_xyzw"]}}
            start = plan["start_tcp_poses_base"][standby]
            current = {arm: record["tcp_after"],
                       standby: {"position": start["position_m"],
                                 "quaternion_xyzw": start["quaternion_xyzw"]}}
            self.assertEqual(check_observation_start(plan, record, current)["position_error_m"], 0)
            current[arm] = {**current[arm], "position": [observed["position_m"][0] + 0.03,
                                                        *observed["position_m"][1:]]}
            with self.assertRaisesRegex(ValueError, "from the saved high observation"):
                check_observation_start(plan, record, current)


if __name__ == "__main__":
    unittest.main()
