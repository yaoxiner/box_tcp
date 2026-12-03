; Auto-generated. Do not edit!


(cl:in-package upperlimb-msg)


;//! \htmlinclude TcpSpeed.msg.html

(cl:defclass <TcpSpeed> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (left_arm
    :reader left_arm
    :initarg :left_arm
    :type (cl:vector cl:float)
   :initform (cl:make-array 6 :element-type 'cl:float :initial-element 0.0))
   (right_arm
    :reader right_arm
    :initarg :right_arm
    :type (cl:vector cl:float)
   :initform (cl:make-array 6 :element-type 'cl:float :initial-element 0.0)))
)

(cl:defclass TcpSpeed (<TcpSpeed>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <TcpSpeed>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'TcpSpeed)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-msg:<TcpSpeed> is deprecated: use upperlimb-msg:TcpSpeed instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <TcpSpeed>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:header-val is deprecated.  Use upperlimb-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'left_arm-val :lambda-list '(m))
(cl:defmethod left_arm-val ((m <TcpSpeed>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:left_arm-val is deprecated.  Use upperlimb-msg:left_arm instead.")
  (left_arm m))

(cl:ensure-generic-function 'right_arm-val :lambda-list '(m))
(cl:defmethod right_arm-val ((m <TcpSpeed>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:right_arm-val is deprecated.  Use upperlimb-msg:right_arm instead.")
  (right_arm m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <TcpSpeed>) ostream)
  "Serializes a message object of type '<TcpSpeed>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-double-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream)))
   (cl:slot-value msg 'left_arm))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-double-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream)))
   (cl:slot-value msg 'right_arm))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <TcpSpeed>) istream)
  "Deserializes a message object of type '<TcpSpeed>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
  (cl:setf (cl:slot-value msg 'left_arm) (cl:make-array 6))
  (cl:let ((vals (cl:slot-value msg 'left_arm)))
    (cl:dotimes (i 6)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-double-float-bits bits)))))
  (cl:setf (cl:slot-value msg 'right_arm) (cl:make-array 6))
  (cl:let ((vals (cl:slot-value msg 'right_arm)))
    (cl:dotimes (i 6)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-double-float-bits bits)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<TcpSpeed>)))
  "Returns string type for a message object of type '<TcpSpeed>"
  "upperlimb/TcpSpeed")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'TcpSpeed)))
  "Returns string type for a message object of type 'TcpSpeed"
  "upperlimb/TcpSpeed")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<TcpSpeed>)))
  "Returns md5sum for a message object of type '<TcpSpeed>"
  "f1503a29b2abc2a899eabe60370aa09c")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'TcpSpeed)))
  "Returns md5sum for a message object of type 'TcpSpeed"
  "f1503a29b2abc2a899eabe60370aa09c")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<TcpSpeed>)))
  "Returns full string definition for message of type '<TcpSpeed>"
  (cl:format cl:nil "Header header~%float64[6] left_arm          # 左臂TCP速度信息~%float64[6] right_arm         # 右臂TCP速度信息~%~%~%~%~%~%~%# -----------------------------------------------~%# left_arm:  [vx, vy, vz, ωx, ωy, ωz] ~%# right_arm: [vx, vy, vz, ωx, ωy, ωz]~%~%~%# 其中 vx, vy, vz 单位为[m/s]~%# 其中 ωx, ωy, ωz 单位为[rad/s]~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'TcpSpeed)))
  "Returns full string definition for message of type 'TcpSpeed"
  (cl:format cl:nil "Header header~%float64[6] left_arm          # 左臂TCP速度信息~%float64[6] right_arm         # 右臂TCP速度信息~%~%~%~%~%~%~%# -----------------------------------------------~%# left_arm:  [vx, vy, vz, ωx, ωy, ωz] ~%# right_arm: [vx, vy, vz, ωx, ωy, ωz]~%~%~%# 其中 vx, vy, vz 单位为[m/s]~%# 其中 ωx, ωy, ωz 单位为[rad/s]~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <TcpSpeed>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'left_arm) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 8)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'right_arm) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 8)))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <TcpSpeed>))
  "Converts a ROS message object to a list"
  (cl:list 'TcpSpeed
    (cl:cons ':header (header msg))
    (cl:cons ':left_arm (left_arm msg))
    (cl:cons ':right_arm (right_arm msg))
))
