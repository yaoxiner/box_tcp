# 85 × 37 × 62 mm box

- `box_085x037x062.FCStd`: editable FreeCAD model, dimensions in millimetres.
- `box_085x037x062.step`: CAD exchange file, dimensions in millimetres.
- `box_085x037x062_meters.obj`: triangle mesh for FoundationPose, coordinates in metres. Load it directly without another `0.001` scale conversion.

The object frame is at the geometric centre. X follows the 85 mm side, Y the 37 mm side, and Z the 62 mm side. Mesh bounds in metres are `[-0.0425, -0.0185, -0.031]` to `[0.0425, 0.0185, 0.031]`.

This is an untextured rectangular box. If the real package has visible printing, adding matching textures may help distinguish visually symmetric orientations. FoundationPose also needs an aligned RGB-D frame, camera intrinsics, and a target mask for initial registration.
