"""Compare a box-derived top grasp orientation with a demonstrated right-hand TCP rotation.

The demonstration sets the dexterous hand's tilt in the approach/closing plane.
Only rotations are compared; the demonstrated TCP position is ignored.
"""

import argparse
import json
from pathlib import Path

import numpy as np
from scipy.spatial.transform import Rotation


def unit(vector):
    vector = np.asarray(vector, dtype=np.float64)
    return vector / np.linalg.norm(vector)


def compare(pose, plan, base_head, head_camera, demonstrated_quaternion):
    if plan["status"] != "valid" or plan["grasp_mode"] != "top":
        raise ValueError("This demonstration template requires a valid top-grasp placement")
    base_camera_rotation = base_head[:3, :3] @ head_camera[:3, :3]
    base_box_rotation = base_camera_rotation @ pose[:3, :3]
    approach = unit(base_camera_rotation @ np.asarray(plan["approach_candidates_camera"][0]))
    closing = base_camera_rotation @ np.asarray(plan["finger_opposition_axis_camera"])
    closing = unit(closing - (closing @ approach) * approach)
    transverse = unit(np.cross(closing, approach))

    demonstrated = Rotation.from_quat(demonstrated_quaternion).as_matrix()
    transverse_sign = 1 if demonstrated[:, 0] @ transverse >= 0 else -1
    tilt = float(np.arctan2(demonstrated[:, 1] @ closing,
                            demonstrated[:, 1] @ approach))
    tcp_x = transverse_sign * transverse
    geometry_only = np.column_stack((tcp_x, approach, np.cross(tcp_x, approach)))
    tcp_y = np.cos(tilt) * approach + np.sin(tilt) * closing
    tcp_z = np.cross(tcp_x, tcp_y)
    predicted = np.column_stack((tcp_x, tcp_y, tcp_z))
    error = Rotation.from_matrix(demonstrated.T @ predicted).magnitude()

    return {
        "frame": "zj_humanoid/BASE",
        "grasp_mode": plan["grasp_mode"],
        "face_down": plan["face_down_from_pose"],
        "contact_face": plan["contact_face"],
        "box_approach_base": approach.tolist(),
        "box_finger_opposition_axis_base": closing.tolist(),
        "demonstrated_tcp_quaternion_xyzw": list(map(float, demonstrated_quaternion)),
        "box_derived_tcp_quaternion_xyzw": Rotation.from_matrix(predicted).as_quat().tolist(),
        "geometry_only_tcp_quaternion_xyzw": Rotation.from_matrix(geometry_only).as_quat().tolist(),
        "geometry_only_difference_deg": float(np.degrees(
            Rotation.from_matrix(demonstrated.T @ geometry_only).magnitude())),
        "rotation_difference_deg": float(np.degrees(error)),
        "demonstrated_hand_tilt_in_grasp_plane_deg": float(np.degrees(tilt)),
        "tcp_x_alignment_to_grasp_transverse": float(abs(demonstrated[:, 0] @ transverse)),
        "rotation_tcp_to_base": predicted.tolist(),
        "rotation_box_to_base": base_box_rotation.tolist(),
        "method": "Top grasp axes from box/table; TCP tilt and transverse sign fitted to the one demonstration",
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--pose", required=True)
    parser.add_argument("--grasp-plan", required=True)
    parser.add_argument("--base-head-tf", required=True)
    parser.add_argument("--cam2head", required=True)
    parser.add_argument("--taught-quat", nargs=4, type=float, metavar=("X", "Y", "Z", "W"), required=True)
    parser.add_argument("--output", required=True)
    args = parser.parse_args()
    pose = np.asarray(json.loads(Path(args.pose).read_text())["pose_object_to_camera"])
    plan = json.loads(Path(args.grasp_plan).read_text())
    base_head = np.asarray(json.loads(Path(args.base_head_tf).read_text())["T_base_head"])
    head_camera = np.asarray(json.loads(Path(args.cam2head).read_text())["T_head_camera"])
    result = compare(pose, plan, base_head, head_camera, args.taught_quat)
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
