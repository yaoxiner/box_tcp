"""Check that the taught XY offset follows the signed box angle."""

import math
import unittest

from side_offset import rotate_offset, with_dynamic_approach_span


class SideOffsetTests(unittest.TestCase):
    def test_reference_angle_keeps_taught_offset(self):
        original = [-0.053192854, -0.123233257, 0.15]
        rotated = rotate_offset(original, -0.6226192016488927, -0.6226192016488927)
        for actual, expected in zip(rotated, original):
            self.assertAlmostEqual(actual, expected)

    def test_right_end_forward_rotates_offset_clockwise(self):
        rotated = rotate_offset([0.0, -0.1, 0.15], 0.0, 45.0)
        self.assertAlmostEqual(rotated[0], -math.sqrt(0.5) * 0.1)
        self.assertAlmostEqual(rotated[1], -math.sqrt(0.5) * 0.1)
        self.assertAlmostEqual(rotated[2], 0.15)

    def test_left_end_forward_rotates_offset_other_way(self):
        rotated = rotate_offset([0.0, -0.1, 0.0], 0.0, -45.0)
        self.assertGreater(rotated[0], 0.0)
        self.assertAlmostEqual(math.hypot(*rotated[:2]), 0.1)

    def test_left_reference_is_mirror_of_right_at_opposite_yaw(self):
        right_reference = [-0.053192854, -0.123233257, 0.15]
        right_reference_yaw = -0.6226192016488927
        left_reference = [right_reference[0], -right_reference[1], right_reference[2]]
        for left_yaw in (-30.0, -1.3421202004331734, 0.0, 25.0):
            left = rotate_offset(left_reference, -right_reference_yaw, left_yaw)
            right_at_mirrored_yaw = rotate_offset(right_reference, right_reference_yaw,
                                                  -left_yaw)
            self.assertAlmostEqual(left[0], right_at_mirrored_yaw[0])
            self.assertAlmostEqual(left[1], -right_at_mirrored_yaw[1])
            self.assertAlmostEqual(left[2], right_at_mirrored_yaw[2])

    def test_wider_contact_faces_move_entry_edge_outward(self):
        old=[-0.053192854,-0.123233257,0.15]
        new=with_dynamic_approach_span(old,[0,-1,0],0.08,0.06)
        self.assertAlmostEqual(new[0],old[0])
        self.assertAlmostEqual(new[1],old[1]-0.01)
        self.assertAlmostEqual(new[2],old[2])


if __name__ == "__main__":
    unittest.main()
