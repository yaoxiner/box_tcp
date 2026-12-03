"""Generate a centred FreeCAD box using BOX_LENGTH_MM/WIDTH_MM/HEIGHT_MM.

FreeCAD and STEP use millimetres. The OBJ uses metres for FoundationPose.
"""

import math
import os
from pathlib import Path

import FreeCAD as App
import MeshPart
import Part


X_MM = float(os.environ.get("BOX_LENGTH_MM", "85"))
Y_MM = float(os.environ.get("BOX_WIDTH_MM", "37"))
Z_MM = float(os.environ.get("BOX_HEIGHT_MM", "62"))


def dimension_slug(value):
    if not math.isfinite(value) or value <= 0:
        raise ValueError("Box dimensions must be finite and positive millimetres")
    return f"{value:g}".replace(".", "p").zfill(3)


NAME = "box_" + "x".join(dimension_slug(value) for value in (X_MM, Y_MM, Z_MM))
OUTPUT_DIR = Path(__file__).resolve().parent / "models" / NAME


def main():
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    doc = App.newDocument(NAME)
    box = doc.addObject("Part::Box", "Box")
    box.Label = f"Box {X_MM:g} x {Y_MM:g} x {Z_MM:g} mm"
    box.Length = X_MM
    box.Width = Y_MM
    box.Height = Z_MM
    box.Placement.Base = App.Vector(-X_MM / 2, -Y_MM / 2, -Z_MM / 2)
    doc.recompute()

    if not box.Shape.isValid() or abs(box.Shape.Volume - X_MM * Y_MM * Z_MM) > 1e-6:
        raise RuntimeError("FreeCAD box geometry is invalid")

    doc.saveAs(str(OUTPUT_DIR / (NAME + ".FCStd")))
    Part.export([box], str(OUTPUT_DIR / (NAME + ".step")))

    mesh = MeshPart.meshFromShape(
        Shape=box.Shape,
        LinearDeflection=0.1,
        AngularDeflection=0.1,
        Relative=False,
    )
    vertices_mm, triangles = mesh.Topology
    obj_path = OUTPUT_DIR / (NAME + "_meters.obj")
    with obj_path.open("w", encoding="ascii") as out:
        out.write(f"# Box {X_MM:g} x {Y_MM:g} x {Z_MM:g} mm; OBJ coordinates are in meters.\n")
        out.write(f"# Origin: geometric center; X={X_MM:g} mm, Y={Y_MM:g} mm, Z={Z_MM:g} mm.\n")
        out.write("o " + NAME + "\n")
        for point in vertices_mm:
            out.write(f"v {point.x / 1000:.9f} {point.y / 1000:.9f} {point.z / 1000:.9f}\n")
        for a, b, c in triangles:
            out.write(f"f {a + 1} {b + 1} {c + 1}\n")

    (OUTPUT_DIR / "README.md").write_text(
        f"# {X_MM:g} × {Y_MM:g} × {Z_MM:g} mm box\n\n"
        "Dimensions are ordered length × width × height. The object frame is at the geometric centre; "
        f"X is {X_MM:g} mm, Y is {Y_MM:g} mm, and Z is {Z_MM:g} mm.\n\n"
        f"- `{NAME}.FCStd`: editable FreeCAD model in millimetres.\n"
        f"- `{NAME}.step`: CAD exchange file in millimetres.\n"
        f"- `{NAME}_meters.obj`: FoundationPose triangle mesh in metres; do not apply another 0.001 scale.\n\n"
        "Large, medium and small faces are determined from face areas at runtime. "
        "A grasp policy is a separate, hand-specific decision.\n",
        encoding="utf-8",
    )

    print(f"Created {doc.FileName}")
    print(f"Created {obj_path} ({len(vertices_mm)} vertices, {len(triangles)} triangles)")
    App.closeDocument(doc.Name)


# FreeCADCmd imports command-line Python scripts as modules.
main()
