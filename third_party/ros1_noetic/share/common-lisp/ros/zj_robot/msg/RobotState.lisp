; Auto-generated. Do not edit!


(cl:in-package zj_robot-msg)


;//! \htmlinclude RobotState.msg.html

(cl:defclass <RobotState> (roslisp-msg-protocol:ros-message)
  ((state
    :reader state
    :initarg :state
    :type cl:fixnum
    :initform 0)
   (state_info
    :reader state_info
    :initarg :state_info
    :type cl:string
    :initform ""))
)

(cl:defclass RobotState (<RobotState>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <RobotState>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'RobotState)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name zj_robot-msg:<RobotState> is deprecated: use zj_robot-msg:RobotState instead.")))

(cl:ensure-generic-function 'state-val :lambda-list '(m))
(cl:defmethod state-val ((m <RobotState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:state-val is deprecated.  Use zj_robot-msg:state instead.")
  (state m))

(cl:ensure-generic-function 'state_info-val :lambda-list '(m))
(cl:defmethod state_info-val ((m <RobotState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:state_info-val is deprecated.  Use zj_robot-msg:state_info instead.")
  (state_info m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<RobotState>)))
    "Constants for message type '<RobotState>"
  '((:STATE_ROBOT_NULL . 0)
    (:STATE_ROBOT_CONFIG . 1)
    (:STATE_ROBOT_ON . 2)
    (:STATE_ROBOT_START . 3)
    (:STATE_ROBOT_INIT . 4)
    (:STATE_ROBOT_RUN . 5)
    (:STATE_ROBOT_HALT . 6)
    (:STATE_ROBOT_STOP . 7)
    (:STATE_ROBOT_OFF . 8)
    (:STATE_ROBOT_ERR . 9))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'RobotState)))
    "Constants for message type 'RobotState"
  '((:STATE_ROBOT_NULL . 0)
    (:STATE_ROBOT_CONFIG . 1)
    (:STATE_ROBOT_ON . 2)
    (:STATE_ROBOT_START . 3)
    (:STATE_ROBOT_INIT . 4)
    (:STATE_ROBOT_RUN . 5)
    (:STATE_ROBOT_HALT . 6)
    (:STATE_ROBOT_STOP . 7)
    (:STATE_ROBOT_OFF . 8)
    (:STATE_ROBOT_ERR . 9))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <RobotState>) ostream)
  "Serializes a message object of type '<RobotState>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'state)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'state_info))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'state_info))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <RobotState>) istream)
  "Deserializes a message object of type '<RobotState>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'state)) (cl:read-byte istream))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'state_info) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'state_info) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<RobotState>)))
  "Returns string type for a message object of type '<RobotState>"
  "zj_robot/RobotState")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'RobotState)))
  "Returns string type for a message object of type 'RobotState"
  "zj_robot/RobotState")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<RobotState>)))
  "Returns md5sum for a message object of type '<RobotState>"
  "4427d21eeeb9f8b2c936a015a6519e37")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'RobotState)))
  "Returns md5sum for a message object of type 'RobotState"
  "4427d21eeeb9f8b2c936a015a6519e37")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<RobotState>)))
  "Returns full string definition for message of type '<RobotState>"
  (cl:format cl:nil "uint8 state         # State enums ; state: 5~%string state_info   # 打印目前获取的状态 ；state_info: \"STATE_ROBOT_RUN\"~%~%# State enums~%uint8 STATE_ROBOT_NULL = 0~%uint8 STATE_ROBOT_CONFIG = 1~%uint8 STATE_ROBOT_ON = 2~%uint8 STATE_ROBOT_START = 3~%uint8 STATE_ROBOT_INIT = 4~%uint8 STATE_ROBOT_RUN = 5~%uint8 STATE_ROBOT_HALT = 6~%uint8 STATE_ROBOT_STOP = 7~%uint8 STATE_ROBOT_OFF = 8~%uint8 STATE_ROBOT_ERR = 9~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'RobotState)))
  "Returns full string definition for message of type 'RobotState"
  (cl:format cl:nil "uint8 state         # State enums ; state: 5~%string state_info   # 打印目前获取的状态 ；state_info: \"STATE_ROBOT_RUN\"~%~%# State enums~%uint8 STATE_ROBOT_NULL = 0~%uint8 STATE_ROBOT_CONFIG = 1~%uint8 STATE_ROBOT_ON = 2~%uint8 STATE_ROBOT_START = 3~%uint8 STATE_ROBOT_INIT = 4~%uint8 STATE_ROBOT_RUN = 5~%uint8 STATE_ROBOT_HALT = 6~%uint8 STATE_ROBOT_STOP = 7~%uint8 STATE_ROBOT_OFF = 8~%uint8 STATE_ROBOT_ERR = 9~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <RobotState>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'state_info))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <RobotState>))
  "Converts a ROS message object to a list"
  (cl:list 'RobotState
    (cl:cons ':state (state msg))
    (cl:cons ':state_info (state_info msg))
))
