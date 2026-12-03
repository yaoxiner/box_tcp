"""YOLOE instance segmentation for boxed objects, with optional visual prompts."""

import argparse
import json
from pathlib import Path

import cv2
import numpy as np


DEFAULT_CONFIG = "/work/models/segmentation.json"


def parse_bbox(value):
    try:
        box = tuple(int(v) for v in value.split(","))
    except ValueError as exc:
        raise argparse.ArgumentTypeError("Box must be x0,y0,x1,y1") from exc
    if len(box) != 4 or box[2] <= box[0] or box[3] <= box[1]:
        raise argparse.ArgumentTypeError("Box must be x0,y0,x1,y1 with positive size")
    return box


class BoxSegmenter:
    def __init__(self, config_path=DEFAULT_CONFIG):
        path = Path(config_path)
        config = json.loads(path.read_text())
        self.config = config
        self.mode = config.get("mode", "visual_prompt")
        if self.mode not in ("prompt_free", "visual_prompt"):
            raise ValueError(f"Unsupported YOLOE segmentation mode: {self.mode}")
        sam_path = path.parent / config["sam_model"]
        self.config_dir = path.parent
        self.sam_path = str(sam_path)
        self.model = None
        self.sam = None
        self.prompt_initialized = False

    def segment_bboxes(self, rgb_bgr, bboxes, scores=None, apply_roi=False):
        """Segment arbitrary box appearances from detector boxes, without class examples."""
        from ultralytics import SAM

        bboxes = np.asarray(bboxes, dtype=np.float32).reshape(-1, 4)
        if not len(bboxes):
            return []
        height, width = rgb_bgr.shape[:2]
        if np.any(bboxes[:, :2] < 0) or np.any(bboxes[:, 2] > width) or np.any(bboxes[:, 3] > height):
            raise ValueError("Detector box is outside the input image")
        if np.any(bboxes[:, 2:] <= bboxes[:, :2]):
            raise ValueError("Detector box must have positive width and height")
        if self.sam is None:
            if not Path(self.sam_path).is_file():
                raise FileNotFoundError(f"SAM2 weights missing: {self.sam_path}")
            self.sam = SAM(self.sam_path)
        result = self.sam.predict(source=rgb_bgr, bboxes=bboxes.tolist(),
                                  imgsz=self.config.get("sam_imgsz", 1024),
                                  device=0, verbose=False)[0]
        if result.masks is None:
            return []
        masks = result.masks.data.cpu().numpy()
        output_boxes = result.boxes.xyxy.cpu().numpy()
        if len(masks) != len(output_boxes):
            raise ValueError("SAM returned inconsistent mask and output-box counts")
        if scores is None:
            scores = [None] * len(masks)
        else:
            input_scores = np.asarray(scores, dtype=np.float32).reshape(-1)
            if len(input_scores) != len(bboxes):
                raise ValueError("Detector scores do not match input boxes")
            # SAM may produce several masks for one prompt, or no mask for a
            # prompt. Associate every returned mask with its closest prompt.
            matched_scores = []
            for output_box in output_boxes:
                left_top = np.maximum(bboxes[:, :2], output_box[:2])
                right_bottom = np.minimum(bboxes[:, 2:], output_box[2:])
                area = np.prod(np.maximum(right_bottom-left_top, 0), axis=1)
                prompt_area = np.prod(bboxes[:, 2:]-bboxes[:, :2], axis=1)
                output_area = np.prod(output_box[2:]-output_box[:2])
                iou = area / np.maximum(prompt_area+output_area-area, 1e-9)
                matched_scores.append(float(input_scores[int(np.argmax(iou))]))
            scores = matched_scores
        return self._collect(rgb_bgr, masks, output_boxes, scores, apply_roi)

    def segment_point(self, rgb_bgr, x, y):
        """Segment one object selected by an image point, without a detector box."""
        from ultralytics import SAM

        height, width = rgb_bgr.shape[:2]
        if not (0 <= x < width and 0 <= y < height):
            raise ValueError("Target point is outside the input image")
        if self.sam is None:
            if not Path(self.sam_path).is_file():
                raise FileNotFoundError(f"SAM2 weights missing: {self.sam_path}")
            self.sam = SAM(self.sam_path)
        result = self.sam.predict(source=rgb_bgr, points=[int(x), int(y)], labels=[1],
                                  imgsz=self.config.get("sam_imgsz", 1024),
                                  device=0, verbose=False)[0]
        if result.masks is None or len(result.masks.data) == 0:
            return None
        masks = result.masks.data.cpu().numpy()
        boxes = result.boxes.xyxy.cpu().numpy()
        instances = self._collect(rgb_bgr, masks, boxes, [None] * len(masks), False)
        return instances[0] if instances else None

    def predict(self, rgb_bgr, bboxes=None, refine_with_sam=True):
        if rgb_bgr is None or rgb_bgr.ndim != 3 or rgb_bgr.shape[2] != 3:
            raise ValueError("Expected a BGR color image")
        if bboxes is not None:
            if not refine_with_sam:
                raise ValueError("Direct YOLOE masks cannot be requested from external boxes")
            return self.segment_bboxes(rgb_bgr, bboxes)
        if self.model is None:
            from ultralytics import YOLOE

            model_path = self.config_dir / self.config["model"]
            if not model_path.is_file():
                raise FileNotFoundError(f"YOLOE weights missing: {model_path}")
            if self.mode == "visual_prompt":
                reference_path = self.config_dir / self.config["reference_image"]
                reference = cv2.imread(str(reference_path), cv2.IMREAD_COLOR)
                if reference is None:
                    raise ValueError(f"Cannot read reference image: {reference_path}")
                boxes = np.asarray(self.config["example_bboxes"], dtype=np.float32).reshape(-1, 4)
                if not len(boxes) or np.any(boxes[:, 2:] <= boxes[:, :2]):
                    raise ValueError("example_bboxes must contain valid [x0,y0,x1,y1] boxes")
                self.reference_path = str(reference_path)
                self.prompts = {"bboxes": boxes, "cls": np.zeros(len(boxes), dtype=np.int64)}
            self.model = YOLOE(str(model_path))
        options = {"source": rgb_bgr, "imgsz": self.config.get("imgsz", 1280),
                   "conf": self.config.get("confidence", 0.18), "device": 0,
                   "retina_masks": True, "verbose": False}
        if self.mode == "visual_prompt" and not self.prompt_initialized:
            options.update(refer_image=self.reference_path, visual_prompts=self.prompts)
        result = self.model.predict(**options)[0]
        self.prompt_initialized = True
        if result.masks is None:
            return []
        boxes = result.boxes.xyxy.cpu().numpy()
        scores = result.boxes.conf.cpu().numpy()
        # YOLOE proposes candidate locations; SAM2 creates the final mask per box.
        roi = self.config.get("roi", [0, 0, rgb_bgr.shape[1], rgb_bgr.shape[0]])
        x0, y0, x1, y1 = map(int, roi)
        keep = [i for i, (bx0, by0, bx1, by1) in enumerate(boxes)
                if x0 <= (bx0 + bx1) / 2 < x1 and y0 <= (by0 + by1) / 2 < y1]
        if not keep:
            return []
        if refine_with_sam:
            return self.segment_bboxes(rgb_bgr, boxes[keep], scores[keep], apply_roi=True)
        masks = result.masks.data.cpu().numpy()
        return self._collect(rgb_bgr, masks[keep], boxes[keep], scores[keep], apply_roi=True)

    def predict_self_prompt(self, rgb_bgr, bbox, confidence=0.05):
        """Ask YOLOE for similar boxes in this same frame, using one detected box."""
        if self.mode != "visual_prompt":
            raise ValueError("Self-prompt requires a visual-prompt YOLOE checkpoint")
        if self.model is None:
            raise ValueError("Run automatic YOLOE prediction before the self prompt")
        prompt = {"bboxes": np.asarray([bbox], dtype=np.float32),
                  "cls": np.zeros(1, dtype=np.int64)}
        result = self.model.predict(source=rgb_bgr, refer_image=rgb_bgr,
                                    visual_prompts=prompt, imgsz=self.config.get("imgsz", 1280),
                                    conf=confidence, device=0, retina_masks=True,
                                    verbose=False)[0]
        if result.masks is None:
            return []
        masks = result.masks.data.cpu().numpy()
        boxes = result.boxes.xyxy.cpu().numpy()
        scores = result.boxes.conf.cpu().numpy()
        return self._collect(rgb_bgr, masks, boxes, scores, apply_roi=True)

    def _collect(self, rgb_bgr, masks, boxes, scores, apply_roi):
        height, width = rgb_bgr.shape[:2]
        roi = self.config.get("roi", [0, 0, width, height]) if apply_roi else [0, 0, width, height]
        x0, y0, x1, y1 = map(int, roi)
        if not (0 <= x0 < x1 <= width and 0 <= y0 < y1 <= height):
            raise ValueError(f"Segmentation ROI {roi} is outside the {width}x{height} image")
        instances = []
        for raw_mask, box, score in zip(masks, boxes, scores):
            bx0, by0, bx1, by1 = map(float, box)
            if not (x0 <= (bx0 + bx1) / 2 < x1 and y0 <= (by0 + by1) / 2 < y1):
                continue
            mask = raw_mask > 0.5
            if mask.shape != (height, width):
                mask = cv2.resize(mask.astype(np.uint8), (width, height),
                                  interpolation=cv2.INTER_NEAREST) > 0
            mask[:y0] = False
            mask[y1:] = False
            mask[:, :x0] = False
            mask[:, x1:] = False
            area = int(mask.sum())
            if area < self.config.get("min_mask_pixels", 250):
                continue
            # A whole stack can overlap every individual box. Suppress only masks
            # that describe nearly the same pixels, not smaller contained objects.
            if any(np.count_nonzero(mask & kept["mask"]) /
                   max(1, np.count_nonzero(mask | kept["mask"])) > 0.8
                   for kept in instances):
                continue
            instances.append({"mask": mask, "bbox": [round(v) for v in box],
                              "confidence": None if score is None else float(score),
                              "area_pixels": area})
        return instances


def select_instance(instances, target_index=0, target_x=None, target_y=None):
    if (target_x is None) != (target_y is None):
        raise ValueError("Provide --target-x and --target-y together")
    if target_x is not None:
        hits = [i for i, item in enumerate(instances)
                if 0 <= target_y < item["mask"].shape[0]
                and 0 <= target_x < item["mask"].shape[1]
                and item["mask"][target_y, target_x]]
        if not hits:
            raise ValueError("No segmented box contains target point")
        target_index = max(hits, key=lambda i: instances[i]["confidence"] or 0)
    if target_index < 0 or target_index >= len(instances):
        raise ValueError(f"Target index {target_index} is out of range; found {len(instances)} boxes")
    return instances[target_index]["mask"]


def save_results(instances, rgb_bgr, output_dir):
    output_dir = Path(output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)
    preview = rgb_bgr.copy()
    records = []
    for index, item in enumerate(instances):
        name = f"mask_{index:02d}.png"
        cv2.imwrite(str(output_dir / name), item["mask"].astype(np.uint8) * 255)
        color = tuple(int(v) for v in np.random.default_rng(index).integers(50, 256, 3))
        preview[item["mask"]] = (preview[item["mask"]] * 0.55 + np.array(color) * 0.45).astype(np.uint8)
        x0, y0, x1, y1 = item["bbox"]
        cv2.rectangle(preview, (x0, y0), (x1, y1), color, 2)
        label = f"{index}: {item['confidence']:.2f}" if item["confidence"] is not None else f"{index}: SAM"
        cv2.putText(preview, label, (x0, max(18, y0 - 4)),
                    cv2.FONT_HERSHEY_SIMPLEX, 0.5, color, 2)
        records.append({"index": index, "bbox": item["bbox"],
                        "confidence": item["confidence"],
                        "area_pixels": item["area_pixels"], "mask": name})
    cv2.imwrite(str(output_dir / "preview.png"), preview)
    (output_dir / "instances.json").write_text(json.dumps(records, indent=2) + "\n")
    return records


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rgb", required=True, help="Input RGB image")
    parser.add_argument("--config", default=DEFAULT_CONFIG)
    parser.add_argument("--bbox", "--prompt-bbox", dest="bboxes", type=parse_bbox,
                        action="append", help="Detector box x0,y0,x1,y1; repeat for multiple boxes")
    parser.add_argument("--direct-yoloe", action="store_true",
                        help="Use YOLOE's own masks without SAM2 (automatic detection only)")
    parser.add_argument("--output-dir", default="/work/outputs/segmentation")
    args = parser.parse_args()
    image = cv2.imread(args.rgb, cv2.IMREAD_COLOR)
    if image is None:
        raise ValueError(f"Cannot read RGB image: {args.rgb}")
    instances = BoxSegmenter(args.config).predict(
        image, args.bboxes, refine_with_sam=not args.direct_yoloe)
    records = save_results(instances, image, args.output_dir)
    print(json.dumps({"count": len(records), "instances": records}, indent=2))


if __name__ == "__main__":
    main()
