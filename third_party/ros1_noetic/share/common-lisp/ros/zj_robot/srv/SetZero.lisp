; Auto-generated. Do not edit!


(cl:in-package zj_robot-srv)


;//! \htmlinclude SetZero-request.msg.html

(cl:defclass <SetZero-request> (roslisp-msg-protocol:ros-message)
  ((mode
    :reader mode
    :initarg :mode
    :type cl:integer
    :initform 0)
   (joint_ids
    :reader joint_ids
    :initarg :joint_ids
    :type cl:string
    :initform ""))
)

(cl:defclass SetZero-request (<SetZero-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SetZero-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SetZero-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name zj_robot-srv:<SetZero-request> is deprecated: use zj_robot-srv:SetZero-request instead.")))

(cl:ensure-generic-function 'mode-val :lambda-list '(m))
(cl:defmethod mode-val ((m <SetZero-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:mode-val is deprecated.  Use zj_robot-srv:mode instead.")
  (mode m))

(cl:ensure-generic-function 'joint_ids-val :lambda-list '(m))
(cl:defmethod joint_ids-val ((m <SetZero-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:joint_ids-val is deprecated.  Use zj_robot-srv:joint_ids instead.")
  (joint_ids m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SetZero-request>) ostream)
  "Serializes a message object of type '<SetZero-request>"
  (cl:let* ((signed (cl:slot-value msg 'mode)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'joint_ids))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'joint_ids))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SetZero-request>) istream)
  "Deserializes a message object of type '<SetZero-request>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'mode) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'joint_ids) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'joint_ids) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SetZero-request>)))
  "Returns string type for a service object of type '<SetZero-request>"
  "zj_robot/SetZeroRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetZero-request)))
  "Returns string type for a service object of type 'SetZero-request"
  "zj_robot/SetZeroRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SetZero-request>)))
  "Returns md5sum for a message object of type '<SetZero-request>"
  "490a0d059662ba484cfc06e67cfb84e2")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SetZero-request)))
  "Returns md5sum for a message object of type 'SetZero-request"
  "490a0d059662ba484cfc06e67cfb84e2")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SetZero-request>)))
  "Returns full string definition for message of type '<SetZero-request>"
  (cl:format cl:nil "int32 mode              # 0=进入标零模式, 1=执行标零, 2=退出标零模式, 3=查询关节映射~%string joint_ids        # 逗号分隔的关节ID或名称，如 \"3,5,10\" 或 \"leftElbow,rightElbow\"~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SetZero-request)))
  "Returns full string definition for message of type 'SetZero-request"
  (cl:format cl:nil "int32 mode              # 0=进入标零模式, 1=执行标零, 2=退出标零模式, 3=查询关节映射~%string joint_ids        # 逗号分隔的关节ID或名称，如 \"3,5,10\" 或 \"leftElbow,rightElbow\"~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SetZero-request>))
  (cl:+ 0
     4
     4 (cl:length (cl:slot-value msg 'joint_ids))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SetZero-request>))
  "Converts a ROS message object to a list"
  (cl:list 'SetZero-request
    (cl:cons ':mode (mode msg))
    (cl:cons ':joint_ids (joint_ids msg))
))
;//! \htmlinclude SetZero-response.msg.html

(cl:defclass <SetZero-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform "")
   (failed_joints
    :reader failed_joints
    :initarg :failed_joints
    :type (cl:vector cl:string)
   :initform (cl:make-array 0 :element-type 'cl:string :initial-element ""))
   (success_joints
    :reader success_joints
    :initarg :success_joints
    :type (cl:vector cl:string)
   :initform (cl:make-array 0 :element-type 'cl:string :initial-element "")))
)

(cl:defclass SetZero-response (<SetZero-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SetZero-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SetZero-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name zj_robot-srv:<SetZero-response> is deprecated: use zj_robot-srv:SetZero-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <SetZero-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:success-val is deprecated.  Use zj_robot-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <SetZero-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:message-val is deprecated.  Use zj_robot-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'failed_joints-val :lambda-list '(m))
(cl:defmethod failed_joints-val ((m <SetZero-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:failed_joints-val is deprecated.  Use zj_robot-srv:failed_joints instead.")
  (failed_joints m))

(cl:ensure-generic-function 'success_joints-val :lambda-list '(m))
(cl:defmethod success_joints-val ((m <SetZero-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:success_joints-val is deprecated.  Use zj_robot-srv:success_joints instead.")
  (success_joints m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SetZero-response>) ostream)
  "Serializes a message object of type '<SetZero-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'failed_joints))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((__ros_str_len (cl:length ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) ele))
   (cl:slot-value msg 'failed_joints))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'success_joints))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((__ros_str_len (cl:length ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) ele))
   (cl:slot-value msg 'success_joints))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SetZero-response>) istream)
  "Deserializes a message object of type '<SetZero-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'failed_joints) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'failed_joints)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:aref vals i) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:aref vals i) __ros_str_idx) (cl:code-char (cl:read-byte istream))))))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'success_joints) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'success_joints)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:aref vals i) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:aref vals i) __ros_str_idx) (cl:code-char (cl:read-byte istream))))))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SetZero-response>)))
  "Returns string type for a service object of type '<SetZero-response>"
  "zj_robot/SetZeroResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetZero-response)))
  "Returns string type for a service object of type 'SetZero-response"
  "zj_robot/SetZeroResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SetZero-response>)))
  "Returns md5sum for a message object of type '<SetZero-response>"
  "490a0d059662ba484cfc06e67cfb84e2")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SetZero-response)))
  "Returns md5sum for a message object of type 'SetZero-response"
  "490a0d059662ba484cfc06e67cfb84e2")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SetZero-response>)))
  "Returns full string definition for message of type '<SetZero-response>"
  (cl:format cl:nil "bool success~%string message~%string[] failed_joints  # 失败的关节列表~%string[] success_joints # 成功的关节列表~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SetZero-response)))
  "Returns full string definition for message of type 'SetZero-response"
  (cl:format cl:nil "bool success~%string message~%string[] failed_joints  # 失败的关节列表~%string[] success_joints # 成功的关节列表~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SetZero-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'failed_joints) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4 (cl:length ele))))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'success_joints) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4 (cl:length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SetZero-response>))
  "Converts a ROS message object to a list"
  (cl:list 'SetZero-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':failed_joints (failed_joints msg))
    (cl:cons ':success_joints (success_joints msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'SetZero)))
  'SetZero-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'SetZero)))
  'SetZero-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetZero)))
  "Returns string type for a service object of type '<SetZero>"
  "zj_robot/SetZero")