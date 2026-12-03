; Auto-generated. Do not edit!


(cl:in-package manipulation-msg)


;//! \htmlinclude ObjPose.msg.html

(cl:defclass <ObjPose> (roslisp-msg-protocol:ros-message)
  ((label
    :reader label
    :initarg :label
    :type cl:string
    :initform "")
   (pose
    :reader pose
    :initarg :pose
    :type geometry_msgs-msg:Pose
    :initform (cl:make-instance 'geometry_msgs-msg:Pose)))
)

(cl:defclass ObjPose (<ObjPose>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ObjPose>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ObjPose)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-msg:<ObjPose> is deprecated: use manipulation-msg:ObjPose instead.")))

(cl:ensure-generic-function 'label-val :lambda-list '(m))
(cl:defmethod label-val ((m <ObjPose>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-msg:label-val is deprecated.  Use manipulation-msg:label instead.")
  (label m))

(cl:ensure-generic-function 'pose-val :lambda-list '(m))
(cl:defmethod pose-val ((m <ObjPose>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-msg:pose-val is deprecated.  Use manipulation-msg:pose instead.")
  (pose m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ObjPose>) ostream)
  "Serializes a message object of type '<ObjPose>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'label))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'label))
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'pose) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ObjPose>) istream)
  "Deserializes a message object of type '<ObjPose>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'label) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'label) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'pose) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ObjPose>)))
  "Returns string type for a message object of type '<ObjPose>"
  "manipulation/ObjPose")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ObjPose)))
  "Returns string type for a message object of type 'ObjPose"
  "manipulation/ObjPose")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ObjPose>)))
  "Returns md5sum for a message object of type '<ObjPose>"
  "9c3f82e0386cdc62646fa06389817172")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ObjPose)))
  "Returns md5sum for a message object of type 'ObjPose"
  "9c3f82e0386cdc62646fa06389817172")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ObjPose>)))
  "Returns full string definition for message of type '<ObjPose>"
  (cl:format cl:nil "# ros message for object pose ~%~%string label  # 物品名称~%geometry_msgs/Pose pose  # 物体位姿~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ObjPose)))
  "Returns full string definition for message of type 'ObjPose"
  (cl:format cl:nil "# ros message for object pose ~%~%string label  # 物品名称~%geometry_msgs/Pose pose  # 物体位姿~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ObjPose>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'label))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'pose))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ObjPose>))
  "Converts a ROS message object to a list"
  (cl:list 'ObjPose
    (cl:cons ':label (label msg))
    (cl:cons ':pose (pose msg))
))
