"""Move the neck through the WA MPC hardware interface."""

import argparse
import json
import os
import tempfile
from pathlib import Path

from mpc_side_motion import set_ros_ip


SERVICE = "/wa/wa_hardware_interface/neck_movej"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--joint", nargs=2, type=float, default=[0.0, 0.34])
    parser.add_argument("--time", type=float, default=3.0)
    parser.add_argument("--output", required=True)
    parser.add_argument("--execute", action="store_true", required=True)
    args = parser.parse_args()
    if not 1.0 <= args.time <= 15.0:
        raise ValueError("Neck motion time must be 1..15 s")
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    set_ros_ip()
    os.environ["ROS_LOG_DIR"] = tempfile.mkdtemp(prefix="box_mpc_neck_ros_")
    import rospy
    from mpc_hardware_interface.srv import MPCNeckJointMove

    rospy.init_node("box_mpc_neck", anonymous=True)
    rospy.wait_for_service(SERVICE, timeout=5)
    response = rospy.ServiceProxy(SERVICE, MPCNeckJointMove)(args.joint, args.time)
    result = {"service": SERVICE, "neck_joint_rad": args.joint,
              "duration_s": args.time, "success": bool(response.success),
              "message": response.message}
    output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))
    if not response.success:
        raise RuntimeError(f"MPC neck request failed: {response.message}")
    # The neck interface is nonblocking; let it settle before taking a camera frame.
    rospy.sleep(args.time + 0.5)


if __name__ == "__main__":
    main()
