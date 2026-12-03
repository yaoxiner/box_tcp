"""Keep the readable size catalog, grasp profiles and CAD meshes aligned."""

import unittest
from pathlib import Path

import yaml


ROOT = Path(__file__).resolve().parents[1]


class BoxSizesTest(unittest.TestCase):
    def test_catalog_matches_runtime_profiles_and_obj(self):
        catalog = yaml.safe_load((ROOT / "config/box_sizes.yaml").read_text())
        profiles = yaml.safe_load((ROOT / "grasp/config/boxes.yaml").read_text())
        self.assertEqual(catalog["units"], "mm")
        self.assertEqual(catalog["dimensions_order"], ["length", "width", "height"])
        self.assertEqual(catalog["model_axes"], {"x": "length", "y": "width", "z": "height"})
        self.assertEqual(set(catalog["boxes"]), set(profiles["boxes"]))
        for box_id, box in catalog["boxes"].items():
            with self.subTest(box_id=box_id):
                dimensions = box["dimensions_mm"]
                self.assertEqual(len(dimensions), 3)
                self.assertTrue(all(size > 0 for size in dimensions))
                runtime = profiles["boxes"][box_id]
                for actual, size_mm in zip(runtime["dimensions_m"], dimensions):
                    self.assertAlmostEqual(actual * 1000, size_mm)
                mesh = ROOT / box["cad_obj"]
                self.assertTrue(mesh.is_file())
                self.assertEqual(mesh.name, runtime["visual_mesh"])
                vertices = [list(map(float, line.split()[1:4]))
                            for line in mesh.read_text().splitlines()
                            if line.startswith("v ")]
                self.assertTrue(vertices)
                for axis, size_mm in enumerate(dimensions):
                    extent_m = max(row[axis] for row in vertices) - min(row[axis] for row in vertices)
                    self.assertAlmostEqual(extent_m * 1000, size_mm)


if __name__ == "__main__":
    unittest.main()
