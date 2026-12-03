ARG CONTROL_IMAGE=naviai_wa2_1.4.0:amd64
FROM ${CONTROL_IMAGE}

ENV CATKIN_AUTO_BUILD=0 ROS_IP= PYTHONDONTWRITEBYTECODE=1
COPY grasp/observe_pose.py /opt/box_grasp/observe_pose.py
COPY grasp/side_selection.py /opt/box_grasp/side_selection.py
COPY grasp/profile.py /opt/box_grasp/profile.py
COPY grasp/record_teach.py /opt/box_grasp/record_teach.py
COPY grasp/check_ik.py /opt/box_grasp/check_ik.py
COPY grasp/scan_ik.py /opt/box_grasp/scan_ik.py
COPY grasp/check_fk.py /opt/box_grasp/check_fk.py
COPY grasp/manual_observation.py /opt/box_grasp/manual_observation.py
COPY grasp/manual_whole_body.py /opt/box_grasp/manual_whole_body.py
COPY grasp/dual_side_pregrasp.py /opt/box_grasp/dual_side_pregrasp.py
COPY grasp/prepare_side_pregrasp.py /opt/box_grasp/prepare_side_pregrasp.py
COPY grasp/face_frame.py /opt/box_grasp/face_frame.py
COPY grasp/ros_compat/IK.srv /tmp/box_grasp_ik/IK.srv
COPY grasp/ros_compat/__init__.py /opt/box_grasp/ros_compat/__init__.py
RUN . /opt/ros/noetic/setup.sh && . /opt/mpc_ws/setup.sh \
    && python3 /opt/ros/noetic/lib/genpy/gensrv_py.py -p upperlimb \
       -o /opt/box_grasp/ros_compat \
       -I geometry_msgs:/opt/ros/noetic/share/geometry_msgs/msg \
       -I std_msgs:/opt/ros/noetic/share/std_msgs/msg \
       -I upperlimb:/opt/ros/noetic/share/upperlimb/msg \
       /tmp/box_grasp_ik/IK.srv \
    && rm -rf /tmp/box_grasp_ik
COPY grasp/config/ /opt/box_grasp/config/
WORKDIR /work
CMD ["sleep", "infinity"]
