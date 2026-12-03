; Auto-generated. Do not edit!


(cl:in-package upperlimb-msg)


;//! \htmlinclude DualPose.msg.html

(cl:defclass <DualPose> (roslisp-msg-protocol:ros-message)
  ((left_arm_pose
    :reader left_arm_pose
    :initarg :left_arm_pose
    :type geometry_msgs-msg:Pose
    :initform (cl:make-instance 'geometry_msgs-msg:Pose))
   (right_arm_pose
    :reader right_arm_pose
    :initarg :right_arm_pose
    :type geometry_msgs-msg:Pose
    :initform (cl:make-instance 'geometry_msgs-msg:Pose)))
)

(cl:defclass DualPose (<DualPose>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <DualPose>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'DualPose)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-msg:<DualPose> is deprecated: use upperlimb-msg:DualPose instead.")))

(cl:ensure-generic-function 'left_arm_pose-val :lambda-list '(m))
(cl:defmethod left_arm_pose-val ((m <DualPose>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:left_arm_pose-val is deprecated.  Use upperlimb-msg:left_arm_pose instead.")
  (left_arm_pose m))

(cl:ensure-generic-function 'right_arm_pose-val :lambda-list '(m))
(cl:defmethod right_arm_pose-val ((m <DualPose>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:right_arm_pose-val is deprecated.  Use upperlimb-msg:right_arm_pose instead.")
  (right_arm_pose m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <DualPose>) ostream)
  "Serializes a message object of type '<DualPose>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'left_arm_pose) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'right_arm_pose) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <DualPose>) istream)
  "Deserializes a message object of type '<DualPose>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'left_arm_pose) istream)
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'right_arm_pose) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<DualPose>)))
  "Returns string type for a message object of type '<DualPose>"
  "upperlimb/DualPose")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'DualPose)))
  "Returns string type for a message object of type 'DualPose"
  "upperlimb/DualPose")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<DualPose>)))
  "Returns md5sum for a message object of type '<DualPose>"
  "ba481e92093bce0dede07342f6f67adb")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'DualPose)))
  "Returns md5sum for a message object of type 'DualPose"
  "ba481e92093bce0dede07342f6f67adb")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<DualPose>)))
  "Returns full string definition for message of type '<DualPose>"
  (cl:format cl:nil "geometry_msgs/Pose left_arm_pose        # 左臂数据      xyz 单位:m~%geometry_msgs/Pose right_arm_pose       # 右臂数据      xyz 单位:m~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'DualPose)))
  "Returns full string definition for message of type 'DualPose"
  (cl:format cl:nil "geometry_msgs/Pose left_arm_pose        # 左臂数据      xyz 单位:m~%geometry_msgs/Pose right_arm_pose       # 右臂数据      xyz 单位:m~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <DualPose>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'left_arm_pose))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'right_arm_pose))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <DualPose>))
  "Converts a ROS message object to a list"
  (cl:list 'DualPose
    (cl:cons ':left_arm_pose (left_arm_pose msg))
    (cl:cons ':right_arm_pose (right_arm_pose msg))
))
