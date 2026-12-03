"""Current-frame support plane must survive boxes without using a stale depth image."""

import unittest

import numpy as np

from support_plane import depth_of_plane, fit_dominant_support_plane
from head_up import camera_up_from_transforms


class CurrentSupportPlaneTest(unittest.TestCase):
    def test_box_occlusion_keeps_broad_table_plane(self):
        depth = np.ones((160, 240), dtype=np.float32)
        depth[35:135, 90:145] = 0.85
        K = np.array([[200., 0., 120.], [0., 200., 80.], [0., 0., 1.]])
        point, up, info = fit_dominant_support_plane(
            depth, K, (10, 10, 230, 150))
        empty = depth_of_plane(depth.shape, K, point, up)
        self.assertGreater(info["inlier_fraction"], 0.5)
        self.assertLess(abs(empty[80, 120] - 1.), 0.003)
        self.assertLess(info["residual_p90_m"], 0.003)

    def test_no_visible_support_fails(self):
        depth = np.zeros((160, 240), dtype=np.float32)
        K = np.array([[200., 0., 120.], [0., 200., 80.], [0., 0., 1.]])
        with self.assertRaisesRegex(ValueError, "Too few valid pixels"):
            fit_dominant_support_plane(depth, K, (10, 10, 230, 150))

    def test_head_gravity_rejects_broad_box_face(self):
        K = np.array([[200., 0., 120.], [0., 200., 80.], [0., 0., 1.]])
        table_up = np.array([0., -0.8, -0.6])
        depth = depth_of_plane((160, 240), K, np.array([0., 0., 1.]), table_up)
        false_face = depth_of_plane((160, 240), K, np.array([0., 0., 0.9]),
                                    np.array([0., 0., -1.]))
        depth[20:145, 95:225] = false_face[20:145, 95:225]
        _, up, _ = fit_dominant_support_plane(
            depth, K, (10, 10, 230, 150), expected_up=table_up)
        self.assertGreater(float(up @ table_up), 0.97)

    def test_camera_up_requires_fresh_head_tf(self):
        item = {"parent": "zj_humanoid/BASE", "child": "zj_humanoid/HEAD",
                "stamp": 10., "quaternion_xyzw": [0., 0., 0., 1.]}
        np.testing.assert_allclose(camera_up_from_transforms(
            [item], 10., np.eye(4)), [0., 0., 1.])
        with self.assertRaisesRegex(ValueError, "too far"):
            camera_up_from_transforms([item], 11., np.eye(4))


if __name__ == "__main__":
    unittest.main()
