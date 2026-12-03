; Auto-generated. Do not edit!


(cl:in-package upperlimb-msg)


;//! \htmlinclude UplimbState.msg.html

(cl:defclass <UplimbState> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (cmd_num
    :reader cmd_num
    :initarg :cmd_num
    :type cl:fixnum
    :initform 0)
   (cmd_name
    :reader cmd_name
    :initarg :cmd_name
    :type cl:string
    :initform "")
   (left_arm_is_singular
    :reader left_arm_is_singular
    :initarg :left_arm_is_singular
    :type cl:boolean
    :initform cl:nil)
   (right_arm_is_singular
    :reader right_arm_is_singular
    :initarg :right_arm_is_singular
    :type cl:boolean
    :initform cl:nil)
   (iddp_status
    :reader iddp_status
    :initarg :iddp_status
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass UplimbState (<UplimbState>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <UplimbState>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'UplimbState)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-msg:<UplimbState> is deprecated: use upperlimb-msg:UplimbState instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <UplimbState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:header-val is deprecated.  Use upperlimb-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'cmd_num-val :lambda-list '(m))
(cl:defmethod cmd_num-val ((m <UplimbState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:cmd_num-val is deprecated.  Use upperlimb-msg:cmd_num instead.")
  (cmd_num m))

(cl:ensure-generic-function 'cmd_name-val :lambda-list '(m))
(cl:defmethod cmd_name-val ((m <UplimbState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:cmd_name-val is deprecated.  Use upperlimb-msg:cmd_name instead.")
  (cmd_name m))

(cl:ensure-generic-function 'left_arm_is_singular-val :lambda-list '(m))
(cl:defmethod left_arm_is_singular-val ((m <UplimbState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:left_arm_is_singular-val is deprecated.  Use upperlimb-msg:left_arm_is_singular instead.")
  (left_arm_is_singular m))

(cl:ensure-generic-function 'right_arm_is_singular-val :lambda-list '(m))
(cl:defmethod right_arm_is_singular-val ((m <UplimbState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:right_arm_is_singular-val is deprecated.  Use upperlimb-msg:right_arm_is_singular instead.")
  (right_arm_is_singular m))

(cl:ensure-generic-function 'iddp_status-val :lambda-list '(m))
(cl:defmethod iddp_status-val ((m <UplimbState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:iddp_status-val is deprecated.  Use upperlimb-msg:iddp_status instead.")
  (iddp_status m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<UplimbState>)))
    "Constants for message type '<UplimbState>"
  '((:STOPPED . 0)
    (:MOVEJ . 1)
    (:MOVEJ_PATH . 2)
    (:MOVEL_NULLSPACE . 3)
    (:MOVEL . 4)
    (:MOVEL_PATH . 5)
    (:SPEEDJ . 6)
    (:SPEEDL . 7)
    (:SPEED_STOP . 8)
    (:MOVECSVFILE . 9)
    (:MOVEFOURIER . 10)
    (:MOVEJ_SPLINE . 11)
    (:TEACH . 12)
    (:SERVOJ . 13)
    (:SERVOL . 14)
    (:PROTECTED . 15))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'UplimbState)))
    "Constants for message type 'UplimbState"
  '((:STOPPED . 0)
    (:MOVEJ . 1)
    (:MOVEJ_PATH . 2)
    (:MOVEL_NULLSPACE . 3)
    (:MOVEL . 4)
    (:MOVEL_PATH . 5)
    (:SPEEDJ . 6)
    (:SPEEDL . 7)
    (:SPEED_STOP . 8)
    (:MOVECSVFILE . 9)
    (:MOVEFOURIER . 10)
    (:MOVEJ_SPLINE . 11)
    (:TEACH . 12)
    (:SERVOJ . 13)
    (:SERVOL . 14)
    (:PROTECTED . 15))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <UplimbState>) ostream)
  "Serializes a message object of type '<UplimbState>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:let* ((signed (cl:slot-value msg 'cmd_num)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'cmd_name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'cmd_name))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'left_arm_is_singular) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'right_arm_is_singular) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'iddp_status) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <UplimbState>) istream)
  "Deserializes a message object of type '<UplimbState>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'cmd_num) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'cmd_name) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'cmd_name) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:setf (cl:slot-value msg 'left_arm_is_singular) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'right_arm_is_singular) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'iddp_status) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<UplimbState>)))
  "Returns string type for a message object of type '<UplimbState>"
  "upperlimb/UplimbState")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'UplimbState)))
  "Returns string type for a message object of type 'UplimbState"
  "upperlimb/UplimbState")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<UplimbState>)))
  "Returns md5sum for a message object of type '<UplimbState>"
  "353d008c2993f0848f6dcf46e3f0190a")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'UplimbState)))
  "Returns md5sum for a message object of type 'UplimbState"
  "353d008c2993f0848f6dcf46e3f0190a")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<UplimbState>)))
  "Returns full string definition for message of type '<UplimbState>"
  (cl:format cl:nil "Header header                      # 当前时间戳~%int8 cmd_num                       # 当前运行状态码~%string cmd_name                    # 当前运行状态名称~%bool left_arm_is_singular          # 当前左臂是否奇异~%bool right_arm_is_singular         # 当前右臂是否奇异~%bool iddp_status                   # iddp链接状态~%~%~%~%~%~%~%~%byte STOPPED=0~%byte MOVEJ=1~%byte MOVEJ_PATH=2~%byte MOVEL_NULLSPACE=3~%byte MOVEL=4~%byte MOVEL_PATH=5~%byte SPEEDJ=6~%byte SPEEDL=7~%byte SPEED_STOP=8~%byte MOVECSVFILE=9~%byte MOVEFOURIER=10~%byte MOVEJ_SPLINE=11~%byte TEACH=12~%byte SERVOJ=13~%byte SERVOL=14~%byte PROTECTED=15~%~%~%# -----------------------------------------------------------------~%# 0为停止状态，~%# 1为MOVEJ，~%# 2为MOVEJ_PATH，~%# 3为MOVEL_NULLSPACE，~%# 4为MOVEL， ~%# 5为MOVEL_PATH，~%# 6为SPEEDJ，~%# 7为SPEEDL，~%# 8为SPEED_STOP，~%# 9为MOVECSVFILE，~%# 10为MOVEFOURIER，~%# 11为MOVEJ_SPLINE，~%# 12为TEACH，~%# 13为SERVOJ，~%# 14为SERVOL。~%# -----------------------------------------------------------------~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'UplimbState)))
  "Returns full string definition for message of type 'UplimbState"
  (cl:format cl:nil "Header header                      # 当前时间戳~%int8 cmd_num                       # 当前运行状态码~%string cmd_name                    # 当前运行状态名称~%bool left_arm_is_singular          # 当前左臂是否奇异~%bool right_arm_is_singular         # 当前右臂是否奇异~%bool iddp_status                   # iddp链接状态~%~%~%~%~%~%~%~%byte STOPPED=0~%byte MOVEJ=1~%byte MOVEJ_PATH=2~%byte MOVEL_NULLSPACE=3~%byte MOVEL=4~%byte MOVEL_PATH=5~%byte SPEEDJ=6~%byte SPEEDL=7~%byte SPEED_STOP=8~%byte MOVECSVFILE=9~%byte MOVEFOURIER=10~%byte MOVEJ_SPLINE=11~%byte TEACH=12~%byte SERVOJ=13~%byte SERVOL=14~%byte PROTECTED=15~%~%~%# -----------------------------------------------------------------~%# 0为停止状态，~%# 1为MOVEJ，~%# 2为MOVEJ_PATH，~%# 3为MOVEL_NULLSPACE，~%# 4为MOVEL， ~%# 5为MOVEL_PATH，~%# 6为SPEEDJ，~%# 7为SPEEDL，~%# 8为SPEED_STOP，~%# 9为MOVECSVFILE，~%# 10为MOVEFOURIER，~%# 11为MOVEJ_SPLINE，~%# 12为TEACH，~%# 13为SERVOJ，~%# 14为SERVOL。~%# -----------------------------------------------------------------~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <UplimbState>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     1
     4 (cl:length (cl:slot-value msg 'cmd_name))
     1
     1
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <UplimbState>))
  "Converts a ROS message object to a list"
  (cl:list 'UplimbState
    (cl:cons ':header (header msg))
    (cl:cons ':cmd_num (cmd_num msg))
    (cl:cons ':cmd_name (cmd_name msg))
    (cl:cons ':left_arm_is_singular (left_arm_is_singular msg))
    (cl:cons ':right_arm_is_singular (right_arm_is_singular msg))
    (cl:cons ':iddp_status (iddp_status msg))
))
