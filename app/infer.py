"""Single-frame FoundationPose registration from RGB-D and a target mask."""

import argparse
import json
from pathlib import Path

import cv2
import numpy as np


def intrinsics(path):
    path = Path(path)
    if path.suffix.lower() == ".json":
        data = json.loads(path.read_text())
        if isinstance(data, dict):
            return np.array([[data["fx"], 0, data["cx"]], [0, data["fy"], data["cy"]], [0, 0, 1]], dtype=np.float32)
        return np.asarray(data, dtype=np.float32).reshape(3, 3)
    return np.loadtxt(path, dtype=np.float32).reshape(3, 3)


def get_mask(args, rgb, yolo=None, segmenter=None):
    if args.mask:
        mask = cv2.imread(args.mask, cv2.IMREAD_UNCHANGED)
        if mask is None:
            raise ValueError(f"Cannot read mask: {args.mask}")
        if mask.ndim == 3:
            mask = mask[:, :, 0]
        return mask > 0
    if getattr(args, "segment_config", None):
        from segment import BoxSegmenter, select_instance

        if segmenter is None:
            segmenter = BoxSegmenter(args.segment_config)
        bbox = getattr(args, "bbox", None)
        instances = segmenter.predict(
            rgb, [bbox] if bbox else None,
            refine_with_sam=bool(bbox or getattr(args, "sam_refine", False)))
        target_x, target_y = args.target_x, args.target_y
        if bbox and target_x is None:
            x0, y0, x1, y1 = bbox
            target_x, target_y = (x0 + x1) // 2, (y0 + y1) // 2
        return select_instance(instances, args.target_index, target_x, target_y)
    if not args.yolo_model:
        raise ValueError("Provide --mask, --segment-config or --yolo-model")
    if yolo is None:
        from ultralytics import YOLO

        yolo = YOLO(args.yolo_model)
    result = yolo.predict(source=rgb, verbose=False, device=0)[0]
    if result.masks is None or len(result.masks.data) == 0:
        raise ValueError("YOLO found no segmentation mask")
    polygons = result.masks.xy
    if (args.target_x is None) != (args.target_y is None):
        raise ValueError("Provide --target-x and --target-y together")
    if args.target_x is not None:
        hits = [i for i, polygon in enumerate(polygons)
                if len(polygon) >= 3 and cv2.pointPolygonTest(
                    np.asarray(polygon, dtype=np.float32),
                    (float(args.target_x), float(args.target_y)), False) >= 0]
        if not hits:
            raise ValueError("No YOLO segmentation mask contains target point")
        confidences = np.asarray(result.boxes.conf.cpu())
        index = max(hits, key=lambda i: float(confidences[i]))
    else:
        index = args.target_index
    if index < 0 or index >= len(polygons):
        raise ValueError(f"Target index {index} is out of range")
    mask = np.zeros(rgb.shape[:2], dtype=np.uint8)
    polygon = np.rint(polygons[index]).astype(np.int32)
    if len(polygon) < 3:
        raise ValueError("Selected YOLO instance has an empty segmentation polygon")
    cv2.fillPoly(mask, [polygon], 1)
    return mask > 0


def resize_inputs(rgb, depth, mask, K, max_width, max_height):
    """Resize aligned RGB-D and mask while preserving camera intrinsics."""
    height, width = depth.shape
    if rgb.shape[:2] != (height, width) or mask.shape != (height, width):
        raise ValueError("RGB, depth and mask resolutions do not match")
    if max_width < 1 or max_height < 1:
        raise ValueError("Maximum inference width and height must be positive")
    scale = min(1.0, max_width / width, max_height / height)
    new_width = max(1, round(width * scale))
    new_height = max(1, round(height * scale))
    if (new_width, new_height) == (width, height):
        return rgb, depth, mask, K
    size = (new_width, new_height)
    rgb = cv2.resize(rgb, size, interpolation=cv2.INTER_AREA)
    depth = cv2.resize(depth, size, interpolation=cv2.INTER_NEAREST)
    mask = cv2.resize(mask.astype(np.uint8), size, interpolation=cv2.INTER_NEAREST) > 0
    K = K.copy()
    K[0, :] *= new_width / width
    K[1, :] *= new_height / height
    return rgb, depth, mask, K


def foreground_components(background_depth, depth, roi, min_height=0.012,
                          max_height=0.15, min_pixels=300):
    """Find connected depth foreground regions, using metres and a fixed camera."""
    if background_depth.shape != depth.shape:
        raise ValueError("Background depth resolution does not match live depth")
    height, width = depth.shape
    x0, y0, x1, y1 = roi or (0, 0, width, height)
    if not (0 <= x0 < x1 <= width and 0 <= y0 < y1 <= height):
        raise ValueError("Foreground ROI is outside the camera image")
    region = np.zeros(depth.shape, dtype=np.uint8)
    region[y0:y1, x0:x1] = 1
    difference = background_depth - depth
    valid = (region > 0) & np.isfinite(background_depth) & np.isfinite(depth)
    changed = valid & (background_depth > 0) & (depth > 0) & (difference > min_height)
    if max_height is not None:
        changed &= difference < max_height
    changed = changed.astype(np.uint8)
    changed = cv2.morphologyEx(changed, cv2.MORPH_OPEN, np.ones((3, 3), np.uint8))
    changed = cv2.morphologyEx(changed, cv2.MORPH_CLOSE, np.ones((5, 5), np.uint8))
    count, labels, stats, _ = cv2.connectedComponentsWithStats(changed, 8)
    indices = [index for index in range(1, count)
               if stats[index, cv2.CC_STAT_AREA] >= min_pixels]
    indices.sort(key=lambda index: stats[index, cv2.CC_STAT_AREA], reverse=True)
    return [labels == index for index in indices]


def foreground_mask(background_depth, depth, roi, min_height=0.012, min_pixels=300):
    """Find the largest new object above a fixed tabletop, using metres."""
    masks = foreground_components(background_depth, depth, roi,
                                  min_height=min_height, min_pixels=min_pixels)
    return masks[0] if masks else None


def create_estimator(mesh_path):
    import trimesh
    import nvdiffrast.torch as dr
    from estimater import FoundationPose, PoseRefinePredictor, ScorePredictor

    mesh = trimesh.load(mesh_path, force="mesh")
    if not mesh.is_watertight:
        raise ValueError("Mesh must be watertight")
    return FoundationPose(model_pts=mesh.vertices, model_normals=mesh.vertex_normals,
                          mesh=mesh, scorer=ScorePredictor(),
                          refiner=PoseRefinePredictor(), glctx=dr.RasterizeCudaContext(),
                          debug=0, debug_dir="/tmp/foundationpose_debug")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rgb", required=True, help="RGB image path (PNG/JPG)")
    parser.add_argument("--depth", required=True, help="Registered depth image path (PNG/TIFF)")
    parser.add_argument("--intrinsics", required=True, help="3x3 text matrix or JSON {fx,fy,cx,cy}")
    source = parser.add_mutually_exclusive_group()
    source.add_argument("--mask", help="Binary mask; nonzero pixels are the target box")
    source.add_argument("--segment-config", help="YOLOE segmentation JSON (prompt-free by default)")
    source.add_argument("--yolo-model", help="Optional trained YOLO-seg .pt checkpoint")
    parser.add_argument("--target-index", type=int, default=0)
    parser.add_argument("--target-x", type=int)
    parser.add_argument("--target-y", type=int)
    parser.add_argument("--sam-refine", action="store_true",
                        help="Optionally refine automatic YOLOE masks with SAM2; default uses YOLOE masks directly")
    from segment import parse_bbox
    parser.add_argument("--bbox", "--prompt-bbox", dest="bbox", type=parse_bbox,
                        help="Detector box x0,y0,x1,y1; SAM2 segments this target")
    parser.add_argument("--mesh", default="/opt/models/box_085x037x062_meters.obj")
    parser.add_argument("--depth-scale", type=float, default=0.001, help="Multiply raw depth by this to get metres; default: mm to m")
    parser.add_argument("--max-width", type=int, default=640, help="Maximum inference width; default 640 for 8 GB GPUs")
    parser.add_argument("--max-height", type=int, default=480, help="Maximum inference height; default 480")
    parser.add_argument("--output", default="/work/pose.json")
    args = parser.parse_args()
    if args.bbox and not args.segment_config:
        args.segment_config = "/work/models/segmentation.json"

    rgb_bgr = cv2.imread(args.rgb, cv2.IMREAD_COLOR)
    depth_raw = cv2.imread(args.depth, cv2.IMREAD_UNCHANGED)
    if rgb_bgr is None or depth_raw is None:
        raise ValueError("Could not read RGB or depth image")
    if depth_raw.ndim != 2 or depth_raw.shape != rgb_bgr.shape[:2]:
        raise ValueError("Depth must be single-channel and aligned pixel-for-pixel with RGB")
    mask = get_mask(args, rgb_bgr)
    if mask.shape != rgb_bgr.shape[:2] or np.count_nonzero(mask) < 4:
        raise ValueError("Target mask has wrong shape or too few pixels")
    rgb = cv2.cvtColor(rgb_bgr, cv2.COLOR_BGR2RGB)
    depth = depth_raw.astype(np.float32) * args.depth_scale
    if np.count_nonzero(mask & np.isfinite(depth) & (depth > 0)) < 4:
        raise ValueError("Target mask contains too few valid depth pixels")
    K = intrinsics(args.intrinsics)
    rgb, depth, mask, K = resize_inputs(rgb, depth, mask, K, args.max_width, args.max_height)
    if np.count_nonzero(mask & np.isfinite(depth) & (depth > 0)) < 4:
        raise ValueError("Resized target mask contains too few valid depth pixels")
    print(f"FoundationPose input: {rgb.shape[1]}x{rgb.shape[0]}", flush=True)

    est = create_estimator(args.mesh)
    pose = est.register(K=K, rgb=rgb, depth=depth, ob_mask=mask, iteration=5)
    result = {"frame": "camera", "pose_object_to_camera": np.asarray(pose).tolist(),
              "translation_m": np.asarray(pose)[:3, 3].tolist(), "mesh": args.mesh}
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
