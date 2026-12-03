; Auto-generated. Do not edit!


(cl:in-package zj_robot-msg)


;//! \htmlinclude WorkStatus.msg.html

(cl:defclass <WorkStatus> (roslisp-msg-protocol:ros-message)
  ((remain_work_time
    :reader remain_work_time
    :initarg :remain_work_time
    :type cl:integer
    :initform 0)
   (work_time
    :reader work_time
    :initarg :work_time
    :type cl:integer
    :initform 0)
   (walk_distance
    :reader walk_distance
    :initarg :walk_distance
    :type cl:float
    :initform 0.0))
)

(cl:defclass WorkStatus (<WorkStatus>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <WorkStatus>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'WorkStatus)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name zj_robot-msg:<WorkStatus> is deprecated: use zj_robot-msg:WorkStatus instead.")))

(cl:ensure-generic-function 'remain_work_time-val :lambda-list '(m))
(cl:defmethod remain_work_time-val ((m <WorkStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:remain_work_time-val is deprecated.  Use zj_robot-msg:remain_work_time instead.")
  (remain_work_time m))

(cl:ensure-generic-function 'work_time-val :lambda-list '(m))
(cl:defmethod work_time-val ((m <WorkStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:work_time-val is deprecated.  Use zj_robot-msg:work_time instead.")
  (work_time m))

(cl:ensure-generic-function 'walk_distance-val :lambda-list '(m))
(cl:defmethod walk_distance-val ((m <WorkStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:walk_distance-val is deprecated.  Use zj_robot-msg:walk_distance instead.")
  (walk_distance m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <WorkStatus>) ostream)
  "Serializes a message object of type '<WorkStatus>"
  (cl:let* ((signed (cl:slot-value msg 'remain_work_time)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'work_time)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'walk_distance))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <WorkStatus>) istream)
  "Deserializes a message object of type '<WorkStatus>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'remain_work_time) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'work_time) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'walk_distance) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<WorkStatus>)))
  "Returns string type for a message object of type '<WorkStatus>"
  "zj_robot/WorkStatus")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'WorkStatus)))
  "Returns string type for a message object of type 'WorkStatus"
  "zj_robot/WorkStatus")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<WorkStatus>)))
  "Returns md5sum for a message object of type '<WorkStatus>"
  "cce883b9e11beb4412157355113ec025")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'WorkStatus)))
  "Returns md5sum for a message object of type 'WorkStatus"
  "cce883b9e11beb4412157355113ec025")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<WorkStatus>)))
  "Returns full string definition for message of type '<WorkStatus>"
  (cl:format cl:nil "int32 remain_work_time  # 剩余工作时长，单位分钟~%int32 work_time         # 运行时间，单位分钟~%float32 walk_distance   # 行进里程~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'WorkStatus)))
  "Returns full string definition for message of type 'WorkStatus"
  (cl:format cl:nil "int32 remain_work_time  # 剩余工作时长，单位分钟~%int32 work_time         # 运行时间，单位分钟~%float32 walk_distance   # 行进里程~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <WorkStatus>))
  (cl:+ 0
     4
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <WorkStatus>))
  "Converts a ROS message object to a list"
  (cl:list 'WorkStatus
    (cl:cons ':remain_work_time (remain_work_time msg))
    (cl:cons ':work_time (work_time msg))
    (cl:cons ':walk_distance (walk_distance msg))
))
