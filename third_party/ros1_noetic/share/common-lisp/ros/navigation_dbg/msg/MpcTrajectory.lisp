; Auto-generated. Do not edit!


(cl:in-package navigation_dbg-msg)


;//! \htmlinclude MpcTrajectory.msg.html

(cl:defclass <MpcTrajectory> (roslisp-msg-protocol:ros-message)
  ((stamp
    :reader stamp
    :initarg :stamp
    :type cl:integer
    :initform 0)
   (solve_time
    :reader solve_time
    :initarg :solve_time
    :type cl:integer
    :initform 0)
   (ref_trajectory
    :reader ref_trajectory
    :initarg :ref_trajectory
    :type (cl:vector navigation_dbg-msg:StateStamped)
   :initform (cl:make-array 0 :element-type 'navigation_dbg-msg:StateStamped :initial-element (cl:make-instance 'navigation_dbg-msg:StateStamped)))
   (pred_trajectory
    :reader pred_trajectory
    :initarg :pred_trajectory
    :type (cl:vector navigation_dbg-msg:PhaseStamped)
   :initform (cl:make-array 0 :element-type 'navigation_dbg-msg:PhaseStamped :initial-element (cl:make-instance 'navigation_dbg-msg:PhaseStamped))))
)

(cl:defclass MpcTrajectory (<MpcTrajectory>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MpcTrajectory>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MpcTrajectory)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name navigation_dbg-msg:<MpcTrajectory> is deprecated: use navigation_dbg-msg:MpcTrajectory instead.")))

(cl:ensure-generic-function 'stamp-val :lambda-list '(m))
(cl:defmethod stamp-val ((m <MpcTrajectory>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:stamp-val is deprecated.  Use navigation_dbg-msg:stamp instead.")
  (stamp m))

(cl:ensure-generic-function 'solve_time-val :lambda-list '(m))
(cl:defmethod solve_time-val ((m <MpcTrajectory>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:solve_time-val is deprecated.  Use navigation_dbg-msg:solve_time instead.")
  (solve_time m))

(cl:ensure-generic-function 'ref_trajectory-val :lambda-list '(m))
(cl:defmethod ref_trajectory-val ((m <MpcTrajectory>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:ref_trajectory-val is deprecated.  Use navigation_dbg-msg:ref_trajectory instead.")
  (ref_trajectory m))

(cl:ensure-generic-function 'pred_trajectory-val :lambda-list '(m))
(cl:defmethod pred_trajectory-val ((m <MpcTrajectory>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:pred_trajectory-val is deprecated.  Use navigation_dbg-msg:pred_trajectory instead.")
  (pred_trajectory m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MpcTrajectory>) ostream)
  "Serializes a message object of type '<MpcTrajectory>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'stamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'stamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'stamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'stamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'stamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'stamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'stamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'stamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'solve_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'solve_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'solve_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'solve_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'solve_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'solve_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'solve_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'solve_time)) ostream)
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'ref_trajectory))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'ref_trajectory))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'pred_trajectory))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'pred_trajectory))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MpcTrajectory>) istream)
  "Deserializes a message object of type '<MpcTrajectory>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'stamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'stamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'stamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'stamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'stamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'stamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'stamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'stamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'solve_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'solve_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'solve_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'solve_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'solve_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'solve_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'solve_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'solve_time)) (cl:read-byte istream))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'ref_trajectory) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'ref_trajectory)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'navigation_dbg-msg:StateStamped))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'pred_trajectory) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'pred_trajectory)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'navigation_dbg-msg:PhaseStamped))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MpcTrajectory>)))
  "Returns string type for a message object of type '<MpcTrajectory>"
  "navigation_dbg/MpcTrajectory")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MpcTrajectory)))
  "Returns string type for a message object of type 'MpcTrajectory"
  "navigation_dbg/MpcTrajectory")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MpcTrajectory>)))
  "Returns md5sum for a message object of type '<MpcTrajectory>"
  "aedaa9f8f3fb471d005d58e3f79bcc4b")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MpcTrajectory)))
  "Returns md5sum for a message object of type 'MpcTrajectory"
  "aedaa9f8f3fb471d005d58e3f79bcc4b")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MpcTrajectory>)))
  "Returns full string definition for message of type '<MpcTrajectory>"
  (cl:format cl:nil "# MpcTrajectory.msg~%~%uint64 stamp                      # 时间戳(ms)~%uint64 solve_time                 # 求解耗时(ms)~%StateStamped[] ref_trajectory     # 参考轨迹~%PhaseStamped[] pred_trajectory    # 预测轨迹~%================================================================================~%MSG: navigation_dbg/StateStamped~%# StateStamped.msg~%~%State state~%float64 t~%================================================================================~%MSG: navigation_dbg/State~%# State.msg~%~%float64 x~%float64 y~%float64 phi~%float64 u~%float64 v~%float64 r~%================================================================================~%MSG: navigation_dbg/PhaseStamped~%# PhaseStamped.msg~%~%Phase phase~%float64 t~%================================================================================~%MSG: navigation_dbg/Phase~%# Phase.msg~%~%State state~%Control control~%================================================================================~%MSG: navigation_dbg/Control~%# Control.msg~%~%float64 ax~%float64 ay~%float64 alpha~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MpcTrajectory)))
  "Returns full string definition for message of type 'MpcTrajectory"
  (cl:format cl:nil "# MpcTrajectory.msg~%~%uint64 stamp                      # 时间戳(ms)~%uint64 solve_time                 # 求解耗时(ms)~%StateStamped[] ref_trajectory     # 参考轨迹~%PhaseStamped[] pred_trajectory    # 预测轨迹~%================================================================================~%MSG: navigation_dbg/StateStamped~%# StateStamped.msg~%~%State state~%float64 t~%================================================================================~%MSG: navigation_dbg/State~%# State.msg~%~%float64 x~%float64 y~%float64 phi~%float64 u~%float64 v~%float64 r~%================================================================================~%MSG: navigation_dbg/PhaseStamped~%# PhaseStamped.msg~%~%Phase phase~%float64 t~%================================================================================~%MSG: navigation_dbg/Phase~%# Phase.msg~%~%State state~%Control control~%================================================================================~%MSG: navigation_dbg/Control~%# Control.msg~%~%float64 ax~%float64 ay~%float64 alpha~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MpcTrajectory>))
  (cl:+ 0
     8
     8
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'ref_trajectory) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'pred_trajectory) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MpcTrajectory>))
  "Converts a ROS message object to a list"
  (cl:list 'MpcTrajectory
    (cl:cons ':stamp (stamp msg))
    (cl:cons ':solve_time (solve_time msg))
    (cl:cons ':ref_trajectory (ref_trajectory msg))
    (cl:cons ':pred_trajectory (pred_trajectory msg))
))
