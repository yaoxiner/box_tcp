"""Draw a calibrated projection of an observation TCP axis over a saved RGB frame."""

import argparse
import json
import math
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont


FONT_PATH = "/usr/share/fonts/opentype/noto/NotoSansCJK-Regular.ttc"


def matrix_product(a, b):
    return [[sum(a[i][k] * b[k][j] for k in range(4)) for j in range(4)]
            for i in range(4)]


def projection(point_base, base_camera, intrinsics):
    rotation = [row[:3] for row in base_camera[:3]]
    translation = [row[3] for row in base_camera[:3]]
    delta = [point_base[i] - translation[i] for i in range(3)]
    camera = [sum(rotation[j][i] * delta[j] for j in range(3)) for i in range(3)]
    if camera[2] <= 0:
        raise ValueError("Projected point is behind the camera")
    return (intrinsics["fx"] * camera[0] / camera[2] + intrinsics["cx"],
            intrinsics["fy"] * camera[1] / camera[2] + intrinsics["cy"])


def tcp_minus_z(quaternion):
    x, y, z, w = quaternion
    return [-2 * (x * z + w * y), -2 * (y * z - w * x), -1 + 2 * (x * x + y * y)]


def arrow(draw, start, end, color, width=5):
    draw.line([start, end], fill=color, width=width, joint="curve")
    angle = math.atan2(end[1] - start[1], end[0] - start[0])
    size = 18
    wing = 0.48
    left = (end[0] - size * math.cos(angle - wing), end[1] - size * math.sin(angle - wing))
    right = (end[0] - size * math.cos(angle + wing), end[1] - size * math.sin(angle + wing))
    draw.polygon([end, left, right], fill=color)


def dashed_line(draw, start, end, color, width=4, dash=14, gap=9):
    dx, dy = end[0] - start[0], end[1] - start[1]
    length = math.hypot(dx, dy)
    for offset in range(0, int(length), dash + gap):
        p0 = offset / length
        p1 = min(offset + dash, length) / length
        draw.line([(start[0] + dx * p0, start[1] + dy * p0),
                   (start[0] + dx * p1, start[1] + dy * p1)], fill=color, width=width)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("rgb", "intrinsics", "orientation", "cam2head", "request", "output"):
        parser.add_argument(f"--{name}", required=True)
    args = parser.parse_args()
    orientation = json.loads(Path(args.orientation).read_text())
    request = json.loads(Path(args.request).read_text())
    intrinsics = json.loads(Path(args.intrinsics).read_text())
    base_camera = matrix_product(orientation["T_base_head"],
                                 json.loads(Path(args.cam2head).read_text())["T_head_camera"])
    center = orientation["box_center_base_m"]
    tcp = request["target_tcp_position_base_m"]
    axis = tcp_minus_z(request["target_tcp_quaternion_xyzw"])
    right = min(orientation["candidates"], key=lambda item: item["approach_base"][1])
    outward = right["approach_base"]
    center_px = projection(center, base_camera, intrinsics)
    tcp_px = projection(tcp, base_camera, intrinsics)
    axis_px = projection([tcp[i] + 0.12 * axis[i] for i in range(3)], base_camera, intrinsics)
    normal_px = projection([center[i] + 0.10 * outward[i] for i in range(3)], base_camera, intrinsics)
    to_box = [center[i] - tcp[i] for i in range(3)]
    angle = math.degrees(math.acos(max(-1.0, min(1.0,
        sum(axis[i] * to_box[i] for i in range(3)) / math.sqrt(sum(x * x for x in to_box))))))

    rgb = Image.open(args.rgb).convert("RGB")
    if rgb.size != (1280, 720):
        raise ValueError(f"Expected saved 1280x720 RGB frame, got {rgb.size}")
    canvas = Image.new("RGB", (1800, 850), "#111827")
    canvas.paste(rgb, (16, 100))
    draw = ImageDraw.Draw(canvas)
    title_font = ImageFont.truetype(FONT_PATH, 30)
    body_font = ImageFont.truetype(FONT_PATH, 21)
    small_font = ImageFont.truetype(FONT_PATH, 17)
    wrong_way = angle >= 90
    yaw_deg = float(request.get("base_z_yaw_deg", 0.0))
    title = ("右手观察姿态：上次 TCP 伸出方向背离盒子" if wrong_way else
             "右手伸出轴：向基座 +X 偏 40°" if abs(yaw_deg + 40) < 0.01 else
             "右手侧抓方向：右侧外法向取反")
    draw.text((22, 20), title, font=title_font, fill="white")
    draw.text((22, 60), "保存的 RGB 帧 · 所有箭头按相机标定和当时 TF 投影 · 非实时画面", font=small_font, fill="#cbd5e1")
    offset = lambda p: (p[0] + 16, p[1] + 100)
    center_img, tcp_img = offset(center_px), offset(tcp_px)
    draw.rectangle((724 + 16, 565 + 100, 794 + 16, 660 + 100), outline="#ef4444", width=3)
    dashed_line(draw, tcp_img, center_img, "#facc15")
    arrow(draw, center_img, offset(normal_px), "#22d3ee")
    arrow(draw, tcp_img, offset(axis_px), "#fb923c", width=6)
    for p, color in ((center_img, "#ef4444"), (tcp_img, "#3b82f6")):
        draw.ellipse((p[0] - 8, p[1] - 8, p[0] + 8, p[1] + 8), fill=color, outline="white", width=2)
    draw.text((700, 700), "盒子中心", font=body_font, fill="#fff")
    draw.text((970, 690), "观察 TCP", font=body_font, fill="#fff")

    panel_x = 1320
    draw.rounded_rectangle((panel_x, 100, 1784, 826), radius=16, fill="#1f2937")
    draw.text((panel_x + 22, 124), "方向对照", font=title_font, fill="white")
    entries = [
        ("#ef4444", "红框/红点：识别出的盒子"),
        ("#3b82f6", "蓝点：观察 TCP 目标"),
        ("#22d3ee", "青箭头：盒子右侧向外"),
        ("#fb923c", "橙箭头：当前 TCP 的 −Z"),
        ("#facc15", "黄虚线：观察点朝向盒子"),
    ]
    for i, (color, label) in enumerate(entries):
        y = 185 + i * 38
        draw.ellipse((panel_x + 25, y + 6, panel_x + 39, y + 20), fill=color)
        draw.text((panel_x + 52, y), label, font=body_font, fill="white")
    detail_color = "#fca5a5" if wrong_way else "#86efac"
    headline = (f"基座 Z 旋转：{yaw_deg:+.0f}°" if abs(yaw_deg) > 0.01 else
                f"橙黄三维夹角：{angle:.1f}°")
    draw.text((panel_x + 22, 398), headline, font=body_font, fill=detail_color)
    detail_lines = (["橙箭头没有指向盒子。", "它对准的是盒子右侧外法向。"] if wrong_way else
                    ["橙箭头向基座 +X 偏转。", "TCP 位置与上一测试相同。"] if abs(yaw_deg + 40) < 0.01 else
                    ["橙箭头与青箭头三维反向。", "灵巧手侧倾和滚转角待实测。"])
    for y, line in zip((434, 471), detail_lines):
        draw.text((panel_x + 22, y), line, font=body_font, fill=detail_color)
    draw.text((panel_x + 22, 529), "局部放大", font=body_font, fill="white")
    crop = canvas.crop((700, 620, 940, 810)).resize((432, 285), Image.Resampling.LANCZOS)
    canvas.paste(crop, (panel_x + 16, 563))
    Path(args.output).parent.mkdir(parents=True, exist_ok=True)
    canvas.save(args.output)
    print(json.dumps({"output": args.output, "tcp_minus_z_base": axis,
                      "box_right_outward_base": outward, "tcp_to_box_angle_deg": angle,
                      "box_center_pixel": center_px, "tcp_target_pixel": tcp_px}, indent=2))


if __name__ == "__main__":
    main()
