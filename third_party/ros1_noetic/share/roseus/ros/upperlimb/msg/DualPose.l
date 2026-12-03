;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::DualPose)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'DualPose (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::DUALPOSE")
  (make-package "UPPERLIMB::DUALPOSE"))

(in-package "ROS")
;;//! \htmlinclude DualPose.msg.html
(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))


(defclass upperlimb::DualPose
  :super ros::object
  :slots (_left_arm_pose _right_arm_pose ))

(defmethod upperlimb::DualPose
  (:init
   (&key
    ((:left_arm_pose __left_arm_pose) (instance geometry_msgs::Pose :init))
    ((:right_arm_pose __right_arm_pose) (instance geometry_msgs::Pose :init))
    )
   (send-super :init)
   (setq _left_arm_pose __left_arm_pose)
   (setq _right_arm_pose __right_arm_pose)
   self)
  (:left_arm_pose
   (&rest __left_arm_pose)
   (if (keywordp (car __left_arm_pose))
       (send* _left_arm_pose __left_arm_pose)
     (progn
       (if __left_arm_pose (setq _left_arm_pose (car __left_arm_pose)))
       _left_arm_pose)))
  (:right_arm_pose
   (&rest __right_arm_pose)
   (if (keywordp (car __right_arm_pose))
       (send* _right_arm_pose __right_arm_pose)
     (progn
       (if __right_arm_pose (setq _right_arm_pose (car __right_arm_pose)))
       _right_arm_pose)))
  (:serialization-length
   ()
   (+
    ;; geometry_msgs/Pose _left_arm_pose
    (send _left_arm_pose :serialization-length)
    ;; geometry_msgs/Pose _right_arm_pose
    (send _right_arm_pose :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; geometry_msgs/Pose _left_arm_pose
       (send _left_arm_pose :serialize s)
     ;; geometry_msgs/Pose _right_arm_pose
       (send _right_arm_pose :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; geometry_msgs/Pose _left_arm_pose
     (send _left_arm_pose :deserialize buf ptr-) (incf ptr- (send _left_arm_pose :serialization-length))
   ;; geometry_msgs/Pose _right_arm_pose
     (send _right_arm_pose :deserialize buf ptr-) (incf ptr- (send _right_arm_pose :serialization-length))
   ;;
   self)
  )

(setf (get upperlimb::DualPose :md5sum-) "ba481e92093bce0dede07342f6f67adb")
(setf (get upperlimb::DualPose :datatype-) "upperlimb/DualPose")
(setf (get upperlimb::DualPose :definition-)
      "geometry_msgs/Pose left_arm_pose        # 左臂数据      xyz 单位:m
geometry_msgs/Pose right_arm_pose       # 右臂数据      xyz 单位:m
================================================================================
MSG: geometry_msgs/Pose
# A representation of pose in free space, composed of position and orientation. 
Point position
Quaternion orientation

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

================================================================================
MSG: geometry_msgs/Quaternion
# This represents an orientation in free space in quaternion form.

float64 x
float64 y
float64 z
float64 w

")



(provide :upperlimb/DualPose "ba481e92093bce0dede07342f6f67adb")


