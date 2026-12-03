"""Compute offline side or top grasp orientation candidates from one visual pose."""

import argparse
import json
from pathlib import Path

import numpy as np
from scipy.spatial.transform import Rotation


def unit(vector):
    vector = np.asarray(vector, dtype=float)
    return vector / np.linalg.norm(vector)


def grasp_frame(approach, closing):
    approach = unit(approach)
    closing = unit(closing - closing.dot(approach) * approach)
    return np.column_stack((closing, unit(np.cross(approach, closing)), approach))


def align_tcp_minus_z(tcp, direction):
    """Keep the transferred roll as a test value while aligning the TCP axis."""
    old_axis = -tcp[:, 2]
    direction = unit(direction)
    cross = np.cross(old_axis, direction)
    dot = float(np.clip(old_axis.dot(direction), -1.0, 1.0))
    if dot < -1.0 + 1e-8:
        correction = Rotation.from_rotvec(np.pi * tcp[:, 0])
    else:
        quaternion = np.r_[cross, 1.0 + dot]
        correction = Rotation.from_quat(quaternion / np.linalg.norm(quaternion))
    result = correction.as_matrix() @ tcp
    if not np.allclose(-result[:, 2], direction, atol=1e-7):
        raise ValueError("TCP axis alignment failed")
    return result


def transform(item):
    matrix = np.eye(4)
    matrix[:3, :3] = Rotation.from_quat(item["quaternion_xyzw"]).as_matrix()
    matrix[:3, 3] = item["translation"]
    return matrix


def base_head(tf_data):
    by_child = {item["child"].lstrip("/"): item for item in tf_data["transforms"]}
    child = "zj_humanoid/HEAD"
    result = np.eye(4)
    stamps = []
    while child != "zj_humanoid/BASE":
        item = by_child[child]
        result = transform(item) @ result
        stamps.append(item["stamp"])
        child = item["parent"].lstrip("/")
    return result, stamps


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--pose", required=True)
    parser.add_argument("--plan", required=True)
    parser.add_argument("--tf", required=True)
    parser.add_argument("--cam2head", required=True)
    parser.add_argument("--reference", required=True)
    parser.add_argument("--metadata", required=True)
    parser.add_argument("--box-id", required=True)
    parser.add_argument("--top-offset-local-rpy-deg", nargs=3, type=float,
                        help="Right-hand top-grasp TCP-local XYZ angle correction in degrees")
    parser.add_argument("--output", required=True)
    args = parser.parse_args()
    pose = np.asarray(json.loads(Path(args.pose).read_text())["pose_object_to_camera"])
    plan = json.loads(Path(args.plan).read_text())
    if plan["status"] != "valid":
        raise ValueError(f"Invalid grasp plan: {plan['status']}")
    if plan["grasp_mode"] not in ("side", "top"):
        raise ValueError(f"Unknown grasp mode: {plan['grasp_mode']}")
    tf, stamps = base_head(json.loads(Path(args.tf).read_text()))
    head_camera = np.asarray(json.loads(Path(args.cam2head).read_text())["T_head_camera"])
    base_camera = tf @ head_camera
    rotation = base_camera[:3, :3]
    reference = json.loads(Path(args.reference).read_text())
    visual_stamp = float(json.loads(Path(args.metadata).read_text())["color_stamp"])
    taught = Rotation.from_quat(reference["demonstrated_tcp_quaternion_xyzw"]).as_matrix()
    if plan["grasp_mode"] == "top":
        outward = unit(rotation @ plan["top_face_outward_camera"])
        hand_approach = -outward
        closing = rotation @ plan["finger_opposition_axis_camera"]
        closing = unit(closing - closing.dot(outward) * outward)
        axis_aligned = align_tcp_minus_z(taught, hand_approach)
        candidate = {
            "top_face_outward_base": outward.tolist(),
            "hand_approach_base": hand_approach.tolist(),
            "finger_opposition_axis_base": closing.tolist(),
            "tcp_quaternion_xyzw_axis_aligned_test": Rotation.from_matrix(axis_aligned).as_quat().tolist(),
            "tcp_minus_z_base_axis_aligned_test": (-axis_aligned[:, 2]).tolist(),
        }
        if args.top_offset_local_rpy_deg is not None:
            offset = Rotation.from_euler("xyz", args.top_offset_local_rpy_deg, degrees=True)
            corrected = Rotation.from_matrix(axis_aligned) * offset
            candidate["top_offset_local_rpy_deg"] = args.top_offset_local_rpy_deg
            candidate["tcp_quaternion_xyzw_with_offset_test"] = corrected.as_quat().tolist()
        result = {
            "frame": "zj_humanoid/BASE", "source": "offline_visual_grasp_test",
            "box_id": args.box_id, "visual_stamp": visual_stamp,
            "face_down": plan["face_down_from_pose"], "contact_face": plan["contact_face"],
            "grasp_mode": "top", "box_center_base_m": (base_camera @ pose[:, 3]).tolist()[:3],
            "T_base_head": tf.tolist(), "tf_stamp_range": [min(stamps), max(stamps)],
            "orientation_offset_status": "test_applied" if args.top_offset_local_rpy_deg else "pending",
            "reference_hand": "right", "candidates": [candidate],
            "caveat": "The top approach is opposite the CAD top-face outward normal. The axis-aligned TCP quaternion transfers roll from one right-hand demonstration; its top-grasp offset needs hand calibration before execution.",
        }
        Path(args.output).write_text(json.dumps(result, indent=2) + "\n")
        print(json.dumps(result, indent=2))
        return
    closing = unit(rotation @ plan["finger_opposition_axis_camera"])
    reference_closing = unit(reference["box_finger_opposition_axis_base"])
    reference_approach = unit(reference["box_approach_base"])
    tool_in_grasp = grasp_frame(reference_approach, reference_closing).T @ taught
    closing_flipped = bool(closing.dot(reference_closing) < 0)
    if closing_flipped:
        closing = -closing
    candidates = []
    for outward_camera in plan["approach_candidates_camera"]:
        outward = unit(rotation @ outward_camera)
        hand_approach = -outward
        closing_horizontal = unit(closing - closing.dot(outward) * outward)
        tcp = grasp_frame(outward, closing_horizontal) @ tool_in_grasp
        axis_aligned_tcp = align_tcp_minus_z(tcp, hand_approach)
        candidates.append({
            "approach_base": outward.tolist(),
            "box_side_outward_base": outward.tolist(),
            "hand_approach_base": hand_approach.tolist(),
            "finger_opposition_axis_base": closing_horizontal.tolist(),
            "tcp_quaternion_xyzw_provisional": Rotation.from_matrix(tcp).as_quat().tolist(),
            "tcp_minus_z_base_provisional": (-tcp[:, 2]).tolist(),
            "tcp_minus_z_vs_approach_deg": float(np.rad2deg(np.arccos(np.clip(
                np.dot(-tcp[:, 2], outward), -1.0, 1.0)))),
            "tcp_quaternion_xyzw_axis_aligned_test": Rotation.from_matrix(axis_aligned_tcp).as_quat().tolist(),
            "tcp_minus_z_base_axis_aligned_test": (-axis_aligned_tcp[:, 2]).tolist(),
            "difference_from_top_demonstration_deg": float(np.rad2deg(
                Rotation.from_matrix(taught.T @ tcp).magnitude())),
        })
    result = {
        "frame": "zj_humanoid/BASE",
        "source": "offline_visual_grasp_test",
        "box_id": args.box_id,
        "visual_stamp": visual_stamp,
        "face_down": plan["face_down_from_pose"],
        "contact_face": plan["contact_face"],
        "grasp_mode": plan["grasp_mode"],
        "side_span_m": plan.get("side_span_m"),
        "candidate_vector_semantics": "approach_base is a legacy name for box_side_outward_base; hand_approach_base is its negative",
        "closing_axis_flipped_to_match_demonstration": closing_flipped,
        "box_center_base_m": (base_camera @ pose[:, 3]).tolist()[:3],
        "T_base_head": tf.tolist(),
        "tf_stamp_range": [min(stamps), max(stamps)],
        "candidates": candidates,
        "caveat": "The hand approach is the negative of the selected box-side outward normal. Axis-aligned test quaternions retain an uncalibrated roll from a top-grasp right-hand demonstration; palm/finger alignment and a dexterous-hand correction remain to be taught."
    }
    Path(args.output).write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
