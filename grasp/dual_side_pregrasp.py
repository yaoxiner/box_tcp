"""Send one operator-requested dual-arm side-pregrasp target after TCP checks."""

import math
import os
import tempfile
import time

from manual_whole_body import SERVICE, TCP_TOPICS, set_ros_ip, tcp_values


def orientation_error_deg(actual, expected):
    dot = abs(sum(a * b for a, b in zip(actual, expected)))
    return math.degrees(2.0 * math.acos(max(0.0, min(1.0, dot))))


def check_start_tcp(current, start, max_position_m, max_orientation_deg):
    position_error = math.dist(current["position"], start["position_m"])
    angle_error = orientation_error_deg(current["quaternion_xyzw"],
                                        start["quaternion_xyzw"])
    if position_error > max_position_m or angle_error > max_orientation_deg:
        raise ValueError(f"TCP moved from recorded start: position={position_error:.3f} m, "
                         f"orientation={angle_error:.1f} deg; record a new start before motion")
    return {"position_error_m": position_error, "orientation_error_deg": angle_error}


def execute(result):
    if result["arm_type"] != 11 or result["request_pose_order"] != ["left_target", "right_target"]:
        raise ValueError("Dual side pregrasp requires arm_type=11 and left/right targets")
    set_ros_ip()
    os.environ["ROS_LOG_DIR"] = tempfile.mkdtemp(prefix="box_grasp_ros_")
    import rospy
    from geometry_msgs.msg import Pose
    from upperlimb.msg import Pose as UpperlimbPose
    from upperlimb.srv import MoveJByPose, MoveJByPoseRequest

    if not rospy.core.is_initialized():
        rospy.init_node("box_grasp_dual_side_pregrasp", anonymous=True)
    current = {arm: tcp_values(rospy.wait_for_message(TCP_TOPICS[arm], UpperlimbPose,
                                                       timeout=5)) for arm in ("left", "right")}
    now = time.time()
    for arm in ("left", "right"):
        if abs(now - current[arm]["stamp"]) > 2:
            raise ValueError(f"{arm} TCP topic is stale")
    standby_arm = "left" if result["arm"] == "right" else "right"
    checks = {standby_arm: check_start_tcp(
        current[standby_arm], result["recorded_start_tcp_pose_base"][standby_arm],
        result["max_start_position_error_m"], result["max_start_orientation_error_deg"])}

    request = MoveJByPoseRequest()
    targets = []
    for arm in ("left", "right"):
        values = result["target_tcp_poses_base"][arm]
        pose = Pose()
        pose.position.x, pose.position.y, pose.position.z = values["position_m"]
        (pose.orientation.x, pose.orientation.y, pose.orientation.z,
         pose.orientation.w) = values["quaternion_xyzw"]
        targets.append(pose)
    request.pose = targets
    request.q7 = [0.0, 0.0]
    request.v = result["v_rad_s"]
    request.acc = result["acc_rad_s2"]
    request.is_async = False
    request.arm_type = 11
    rospy.wait_for_service(SERVICE, timeout=5)
    response = rospy.ServiceProxy(SERVICE, MoveJByPose)(request)
    execution = {"tcp_before": current, "start_checks": checks,
                 "service_success": bool(response.success),
                 "service_message": response.message}
    if response.success:
        execution["tcp_after"] = {
            arm: tcp_values(rospy.wait_for_message(TCP_TOPICS[arm], UpperlimbPose, timeout=5))
            for arm in ("left", "right")}
    return execution
