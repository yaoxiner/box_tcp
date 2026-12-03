"""Check FoundationPose imports, weights, mesh and GPU inside the image."""

import argparse
from pathlib import Path

import torch
import trimesh

from estimater import FoundationPose, PoseRefinePredictor, ScorePredictor


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--allow-cpu", action="store_true", help="Check imports and files without requiring a visible GPU")
args = parser.parse_args()

root = Path("/opt/foundationpose")
mesh = trimesh.load("/opt/models/box_085x037x062_meters.obj", force="mesh")
expected = [0.085, 0.037, 0.062]
assert mesh.is_watertight and all(abs(float(a) - b) < 1e-6 for a, b in zip(mesh.extents, expected))
for name in ("2023-10-28-18-33-37", "2024-01-11-20-02-45"):
    for filename in ("config.yml", "model_best.pth"):
        path = root / "weights" / name / filename
        if not path.is_file():
            raise SystemExit(f"Missing weight file: {path}")
print("FoundationPose imports: OK")
print("Box mesh: OK", mesh.extents.tolist())
print("Weights: OK")
print("CUDA:", torch.cuda.is_available())
if torch.cuda.is_available():
    print("GPU:", torch.cuda.get_device_name(0))
elif not args.allow_cpu:
    raise SystemExit("CUDA is unavailable inside this container; check Docker NVIDIA runtime")
