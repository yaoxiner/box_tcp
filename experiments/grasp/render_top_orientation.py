"""Draw the computed top-grasp TCP axes and box pinch axis on a checked RGB frame."""

import argparse
import json
import math
from pathlib import Path

import cv2
import numpy as np
from scipy.spatial.transform import Rotation


def unit(values):
    vector = np.asarray(values, dtype=float)
    return vector / np.linalg.norm(vector)


def draw_label(image, label, point, color):
    cv2.putText(image, label, (int(point[0]) + 6, int(point[1]) - 6),
                cv2.FONT_HERSHEY_SIMPLEX, 0.62, (0, 0, 0), 4, cv2.LINE_AA)
    cv2.putText(image, label, (int(point[0]) + 6, int(point[1]) - 6),
                cv2.FONT_HERSHEY_SIMPLEX, 0.62, color, 2, cv2.LINE_AA)


def render(run_dir, cam2head_path):
    run_dir = Path(run_dir).resolve()
    source_saved = Path((run_dir / "source_frame.txt").read_text().strip())
    source = (source_saved if source_saved.is_dir() else
              run_dir / "visual" / source_saved.name).resolve()
    if source != run_dir and run_dir not in source.parents:
        raise ValueError("Source frame is outside this visual run")
    plan = json.loads((run_dir / "mpc_top_plan.json").read_text())
    orientation = json.loads((run_dir / "orientation.json").read_text())
    quality = json.loads((run_dir / "summary.json").read_text())["pose_quality"]
    if (plan["grasp_mode"] != "top" or plan["box_id"] != orientation["box_id"] or
            not quality["accepted"] or
            quality["metrics"].get("silhouette_iou", 0) < 0.75):
        raise ValueError("A top-grasp frame with checked CAD silhouette is required")
    stamp = float(orientation["visual_stamp"])
    if min(abs(float(x) - stamp) for x in orientation["tf_stamp_range"]) > 0.5:
        raise ValueError("Head TF is too far from RGB time")
    image = cv2.imread(str(source / "pose_overlay.png"))
    if image is None:
        raise ValueError("Selected pose overlay was not saved")
    K = json.loads((source / "K.json").read_text())
    T_base_head = np.asarray(orientation["T_base_head"], dtype=float)
    T_head_camera = np.asarray(json.loads(Path(cam2head_path).read_text())["T_head_camera"], dtype=float)
    T_camera_base = np.linalg.inv(T_base_head @ T_head_camera)

    def pixel(point):
        camera = T_camera_base @ np.r_[point, 1.0]
        if camera[2] <= 0.1:
            raise ValueError("Top-grasp direction projects behind the camera")
        return (int(round(K["fx"] * camera[0] / camera[2] + K["cx"])),
                int(round(K["fy"] * camera[1] / camera[2] + K["cy"])))

    center = np.asarray(plan["box_center_sdk_base_m"], dtype=float)
    normal = unit(orientation["candidates"][0]["top_face_outward_base"])
    pinch = unit(plan["finger_opposition_axis_base"])
    q = plan["pregrasp_sdk_base"]["quaternion_xyzw"]
    rotation = Rotation.from_quat(q).as_matrix()
    x_axis, y_axis, minus_z = rotation[:, 0], rotation[:, 1], -rotation[:, 2]
    top = center + normal * plan["box_height_m"] / 2
    # Draw the TCP frame at the actual high observation target, not at an
    # arbitrary point near the box.
    wrist = np.asarray(plan["observation_sdk_base"]["position_m"], dtype=float)
    p_top, p_wrist = pixel(top), pixel(wrist)
    p_axis_end = pixel(wrist + minus_z * 0.13)
    cv2.line(image, p_wrist, p_top, (175, 175, 175), 1, cv2.LINE_AA)
    cv2.arrowedLine(image, p_wrist, p_axis_end, (255, 0, 255), 4,
                    cv2.LINE_AA, tipLength=0.18)
    cv2.circle(image, p_wrist, 7, (255, 255, 255), -1, cv2.LINE_AA)
    draw_label(image, "high TCP", p_wrist, (255, 255, 255))
    points = [p_top, p_wrist, p_axis_end]
    for axis, label, color in ((x_axis, "TCP +X", (0, 0, 255)),
                               (y_axis, "TCP +Y", (0, 220, 0))):
        end = pixel(wrist + axis * 0.065)
        cv2.arrowedLine(image, p_wrist, end, color, 3, cv2.LINE_AA, tipLength=0.2)
        draw_label(image, label, end, color)
        points.append(end)
    half_gap = float(plan["hand_thickness_mm"]) / 2000
    left, right = pixel(top - pinch * half_gap), pixel(top + pinch * half_gap)
    cv2.line(image, left, right, (255, 255, 0), 4, cv2.LINE_AA)
    for point in (left, right):
        cv2.circle(image, point, 6, (255, 255, 0), -1, cv2.LINE_AA)
    points.extend((left, right))

    panel_x, panel_y = max(8, image.shape[1] - 575), 12
    cv2.rectangle(image, (panel_x, panel_y), (image.shape[1] - 8, 134), (12, 12, 12), -1)
    lines = [f"{plan['selected_arm']} top | {plan['face_down']} down | "
             f"{plan['contact_face']} faces | {plan['hand_thickness_mm']:.0f} mm",
             f"TCP xyzw [{q[0]:+.4f}, {q[1]:+.4f}, {q[2]:+.4f}, {q[3]:+.4f}]",
             "+X red  +Y green  -Z magenta  pinch cyan",
             "Physical palm direction still needs verification"]
    for index, line in enumerate(lines):
        cv2.putText(image, line, (panel_x + 10, panel_y + 25 + index * 29),
                    cv2.FONT_HERSHEY_SIMPLEX, 0.53, (255, 255, 255), 1, cv2.LINE_AA)
    overlay = run_dir / "top_orientation_overlay.png"
    cv2.imwrite(str(overlay), image)
    xs, ys = zip(*points)
    margin = 135
    x0, x1 = max(0, min(xs) - margin), min(image.shape[1], max(xs) + margin)
    y0, y1 = max(0, min(ys) - margin), min(image.shape[0], max(ys) + margin)
    crop = run_dir / "top_orientation_crop.png"
    cropped = cv2.copyMakeBorder(image[y0:y1, x0:x1], 65, 0, 0, 0,
                                 cv2.BORDER_CONSTANT, value=(12, 12, 12))
    cv2.putText(cropped, "red +X | green +Y", (12, 25),
                cv2.FONT_HERSHEY_SIMPLEX, 0.53, (255, 255, 255), 1, cv2.LINE_AA)
    cv2.putText(cropped, "purple -Z | cyan pinch 25mm", (12, 52),
                cv2.FONT_HERSHEY_SIMPLEX, 0.53, (255, 255, 255), 1, cv2.LINE_AA)
    cv2.imwrite(str(crop), cropped)
    report = {
        "box_id": plan["box_id"], "source_visual_stamp": stamp,
        "away_from_robot_tilt_deg": plan["away_from_robot_tilt_deg"],
        "selected_arm": plan["selected_arm"], "face_down": plan["face_down"],
        "contact_face": plan["contact_face"], "finger_gap_mm": plan["hand_thickness_mm"],
        "tcp_quaternion_xyzw_base": q,
        "tcp_plus_x_base": x_axis.tolist(), "tcp_plus_y_base": y_axis.tolist(),
        "tcp_minus_z_base": minus_z.tolist(), "box_pinch_axis_base": pinch.tolist(),
        "tcp_plus_y_to_pinch_axis_deg": math.degrees(math.acos(min(1.0, abs(float(y_axis @ pinch))))),
        "tcp_minus_z_to_downward_box_normal_deg": math.degrees(math.acos(min(1.0, float(minus_z @ -normal)))),
        "silhouette_iou": quality["metrics"]["silhouette_iou"],
        "depth_median_absolute_error_mm": quality["metrics"]["depth_median_absolute_error_mm"],
        "overlay": str(overlay), "crop": str(crop),
        "caveat": "TCP axes are mathematical; physical palm direction has not been verified for this top grasp.",
    }
    (run_dir / "top_orientation_inspection.json").write_text(json.dumps(report, indent=2) + "\n")
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--run-dir", required=True)
    parser.add_argument("--cam2head", default="/work/config/cam2head.json")
    args = parser.parse_args()
    print(json.dumps(render(args.run_dir, args.cam2head), indent=2))


if __name__ == "__main__":
    main()
