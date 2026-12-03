# ROS1 Noetic snapshot

This directory is copied from the locally running `naviai_wa2_1.4.0:amd64` image used by `/home/hmit/naviai_control`.

- `python/`: `/opt/ros/noetic/lib/python3/dist-packages`, including `rospy`, standard ROS messages and the robot vendor's generated message classes.
- `share/`: `/opt/ros/noetic/share`, including `.msg` definitions and ROS package metadata.
- `reference/`: the original project's Dockerfile, Compose file, startup script, ROS entrypoint, vendor `.run` message installer and MPC catkin source. These files document how that ROS image was built; they are excluded from this project's Docker build context.

The FoundationPose image runs Python 3.11. The copied ROS Python modules have been verified with `rospy` against the live robot's `sensor_msgs/Image` and `sensor_msgs/CameraInfo` topics. The image uses these Python ROS1 APIs for camera subscription and pose publication; it does not install the full ROS Noetic executable distribution.
