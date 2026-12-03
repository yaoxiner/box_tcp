"""Call one operator-selected 25 mm hand gesture stage through rosservice."""

import argparse
import json
import math
import os
import subprocess
import tempfile
from pathlib import Path

import yaml

from manual_whole_body import set_ros_ip
from profile import load_profiles


STAGE_FIELDS = {"initial": "initial_q_rad", "thumb": "thumb_only_q_rad",
                "contact": "contact_q_rad"}


def prepare(config_path, arm, thickness_m, stage):
    data = load_profiles(config_path)
    robot = data["robot"]
    matches = [sample for sample in robot["hand_grip_calibration_samples"][arm]
               if math.isclose(sample["thickness_m"], thickness_m, abs_tol=1e-6)]
    if len(matches) != 1:
        raise ValueError(f"Expected one {arm} hand sample for {thickness_m * 1000:g} mm")
    q = matches[0][STAGE_FIELDS[stage]]
    limits = robot["hand_joint_limits_rad"]
    if len(q) != 6 or any(not math.isfinite(value) or not low <= value <= high
                          for value, (low, high) in zip(q, limits)):
        raise ValueError("Hand trial angles are invalid or outside joint limits")
    return {"status": "preview", "arm": arm, "stage": stage,
            "thickness_m": thickness_m,
            "service": robot["hand_services"][arm], "q_rad": q,
            "source": matches[0]["source"]}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--config", default="/opt/box_grasp/config/boxes.yaml")
    parser.add_argument("--arm", choices=("left", "right"), required=True)
    parser.add_argument("--thickness-mm", type=float, required=True)
    parser.add_argument("--stage", choices=tuple(STAGE_FIELDS), required=True)
    parser.add_argument("--output", required=True)
    parser.add_argument("--execute", action="store_true")
    args = parser.parse_args()
    result = prepare(args.config, args.arm, args.thickness_mm / 1000.0, args.stage)
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    if args.execute:
        set_ros_ip()
        os.environ["ROS_LOG_DIR"] = tempfile.mkdtemp(prefix="box_hand_ros_")
        command = ["rosservice", "call", result["service"],
                   json.dumps({"q": result["q_rad"]})]
        completed = subprocess.run(command, capture_output=True, text=True, timeout=20)
        response = yaml.safe_load(completed.stdout) if completed.returncode == 0 else None
        result["status"] = ("service_succeeded" if isinstance(response, dict)
                            and response.get("success") is True else "service_failed")
        result["service_message"] = (response.get("message", "") if isinstance(response, dict)
                                     else completed.stderr.strip() or completed.stdout.strip())
        result["rosservice_command"] = command
    output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))
    if result["status"] == "service_failed":
        raise SystemExit(1)


if __name__ == "__main__":
    main()
