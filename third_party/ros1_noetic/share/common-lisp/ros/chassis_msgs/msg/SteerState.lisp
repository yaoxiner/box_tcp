; Auto-generated. Do not edit!


(cl:in-package chassis_msgs-msg)


;//! \htmlinclude SteerState.msg.html

(cl:defclass <SteerState> (roslisp-msg-protocol:ros-message)
  ((wheel_id
    :reader wheel_id
    :initarg :wheel_id
    :type cl:string
    :initform "")
   (steering_angle
    :reader steering_angle
    :initarg :steering_angle
    :type cl:float
    :initform 0.0)
   (travel_speed
    :reader travel_speed
    :initarg :travel_speed
    :type cl:float
    :initform 0.0))
)

(cl:defclass SteerState (<SteerState>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SteerState>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SteerState)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name chassis_msgs-msg:<SteerState> is deprecated: use chassis_msgs-msg:SteerState instead.")))

(cl:ensure-generic-function 'wheel_id-val :lambda-list '(m))
(cl:defmethod wheel_id-val ((m <SteerState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:wheel_id-val is deprecated.  Use chassis_msgs-msg:wheel_id instead.")
  (wheel_id m))

(cl:ensure-generic-function 'steering_angle-val :lambda-list '(m))
(cl:defmethod steering_angle-val ((m <SteerState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:steering_angle-val is deprecated.  Use chassis_msgs-msg:steering_angle instead.")
  (steering_angle m))

(cl:ensure-generic-function 'travel_speed-val :lambda-list '(m))
(cl:defmethod travel_speed-val ((m <SteerState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:travel_speed-val is deprecated.  Use chassis_msgs-msg:travel_speed instead.")
  (travel_speed m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SteerState>) ostream)
  "Serializes a message object of type '<SteerState>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'wheel_id))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'wheel_id))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'steering_angle))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'travel_speed))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SteerState>) istream)
  "Deserializes a message object of type '<SteerState>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'wheel_id) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'wheel_id) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'steering_angle) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'travel_speed) (roslisp-utils:decode-double-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SteerState>)))
  "Returns string type for a message object of type '<SteerState>"
  "chassis_msgs/SteerState")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SteerState)))
  "Returns string type for a message object of type 'SteerState"
  "chassis_msgs/SteerState")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SteerState>)))
  "Returns md5sum for a message object of type '<SteerState>"
  "c04ba3f657a26a50f40252db8bea28b1")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SteerState)))
  "Returns md5sum for a message object of type 'SteerState"
  "c04ba3f657a26a50f40252db8bea28b1")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SteerState>)))
  "Returns full string definition for message of type '<SteerState>"
  (cl:format cl:nil "# WheelStatus.msg~%string wheel_id        # 车轮ID（如\"front\"/\"rear_left\"）~%float64 steering_angle   # 转向角（rad）~%float64 travel_speed     # 行驶速度（m/s）~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SteerState)))
  "Returns full string definition for message of type 'SteerState"
  (cl:format cl:nil "# WheelStatus.msg~%string wheel_id        # 车轮ID（如\"front\"/\"rear_left\"）~%float64 steering_angle   # 转向角（rad）~%float64 travel_speed     # 行驶速度（m/s）~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SteerState>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'wheel_id))
     8
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SteerState>))
  "Converts a ROS message object to a list"
  (cl:list 'SteerState
    (cl:cons ':wheel_id (wheel_id msg))
    (cl:cons ':steering_angle (steering_angle msg))
    (cl:cons ':travel_speed (travel_speed msg))
))
