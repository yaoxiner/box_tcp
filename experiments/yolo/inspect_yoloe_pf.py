"""Inspect prompt-free YOLOE detections without a reference image or target prompt."""

import argparse
import json
from pathlib import Path

import cv2
from ultralytics import YOLOE


def iou(a, b):
    x0, y0 = max(a[0], b[0]), max(a[1], b[1])
    x1, y1 = min(a[2], b[2]), min(a[3], b[3])
    intersection = max(0, x1 - x0) * max(0, y1 - y0)
    area_a = max(0, a[2] - a[0]) * max(0, a[3] - a[1])
    area_b = max(0, b[2] - b[0]) * max(0, b[3] - b[1])
    return intersection / (area_a + area_b - intersection) if area_a + area_b > intersection else 0.0


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rgb", required=True)
    parser.add_argument("--model", required=True)
    parser.add_argument("--output-dir", required=True)
    parser.add_argument("--target-bbox", nargs=4, type=int,
                        help="Evaluation only; never passed to YOLOE")
    parser.add_argument("--conf", type=float, default=0.05)
    parser.add_argument("--imgsz", type=int, default=1280)
    args = parser.parse_args()
    rgb = cv2.imread(args.rgb, cv2.IMREAD_COLOR)
    if rgb is None:
        raise ValueError(f"Cannot read RGB image: {args.rgb}")
    model = YOLOE(args.model)
    result = model.predict(source=rgb, conf=args.conf, imgsz=args.imgsz,
                           device=0, retina_masks=True, verbose=False)[0]
    directory = Path(args.output_dir)
    directory.mkdir(parents=True, exist_ok=True)
    cv2.imwrite(str(directory / "preview.png"), result.plot())
    records = []
    for index, box in enumerate(result.boxes):
        bbox = [round(float(v)) for v in box.xyxy[0].tolist()]
        class_id = int(box.cls[0])
        record = {"index": index, "class_id": class_id,
                  "class_name": result.names.get(class_id, str(class_id)),
                  "confidence": float(box.conf[0]), "bbox": bbox}
        if args.target_bbox:
            record["target_iou"] = iou(bbox, args.target_bbox)
        if result.masks is not None and index < len(result.masks.data):
            mask = result.masks.data[index].cpu().numpy()
            if mask.shape != rgb.shape[:2]:
                mask = cv2.resize(mask, (rgb.shape[1], rgb.shape[0]),
                                  interpolation=cv2.INTER_NEAREST)
            record["mask_area_pixels"] = int((mask > 0.5).sum())
            if record.get("target_iou", 0) >= 0.5:
                mask_file = f"target_mask_{index:02d}.png"
                cv2.imwrite(str(directory / mask_file), (mask > 0.5).astype("uint8") * 255)
                record["mask_file"] = mask_file
        records.append(record)
    report = {"model": Path(args.model).name, "task": model.task,
              "class_count": len(result.names), "reference_used": False,
              "confidence_threshold": args.conf, "image_size": args.imgsz,
              "target_reference_bbox": args.target_bbox,
              "count": len(records), "detections": records}
    (directory / "detections.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({**report, "detections": records[:20]}, indent=2))


if __name__ == "__main__":
    main()
