; Auto-generated. Do not edit!


(cl:in-package upperlimb-srv)


;//! \htmlinclude MotionsLoadedList-request.msg.html

(cl:defclass <MotionsLoadedList-request> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass MotionsLoadedList-request (<MotionsLoadedList-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MotionsLoadedList-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MotionsLoadedList-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<MotionsLoadedList-request> is deprecated: use upperlimb-srv:MotionsLoadedList-request instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MotionsLoadedList-request>) ostream)
  "Serializes a message object of type '<MotionsLoadedList-request>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MotionsLoadedList-request>) istream)
  "Deserializes a message object of type '<MotionsLoadedList-request>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MotionsLoadedList-request>)))
  "Returns string type for a service object of type '<MotionsLoadedList-request>"
  "upperlimb/MotionsLoadedListRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MotionsLoadedList-request)))
  "Returns string type for a service object of type 'MotionsLoadedList-request"
  "upperlimb/MotionsLoadedListRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MotionsLoadedList-request>)))
  "Returns md5sum for a message object of type '<MotionsLoadedList-request>"
  "dc5887e535941e328b3e9be7a07aaa6a")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MotionsLoadedList-request)))
  "Returns md5sum for a message object of type 'MotionsLoadedList-request"
  "dc5887e535941e328b3e9be7a07aaa6a")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MotionsLoadedList-request>)))
  "Returns full string definition for message of type '<MotionsLoadedList-request>"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MotionsLoadedList-request)))
  "Returns full string definition for message of type 'MotionsLoadedList-request"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MotionsLoadedList-request>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MotionsLoadedList-request>))
  "Converts a ROS message object to a list"
  (cl:list 'MotionsLoadedList-request
))
;//! \htmlinclude MotionsLoadedList-response.msg.html

(cl:defclass <MotionsLoadedList-response> (roslisp-msg-protocol:ros-message)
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
   (motions
    :reader motions
    :initarg :motions
    :type (cl:vector upperlimb-msg:MotionInfo)
   :initform (cl:make-array 0 :element-type 'upperlimb-msg:MotionInfo :initial-element (cl:make-instance 'upperlimb-msg:MotionInfo))))
)

(cl:defclass MotionsLoadedList-response (<MotionsLoadedList-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MotionsLoadedList-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MotionsLoadedList-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<MotionsLoadedList-response> is deprecated: use upperlimb-srv:MotionsLoadedList-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <MotionsLoadedList-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:success-val is deprecated.  Use upperlimb-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <MotionsLoadedList-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:message-val is deprecated.  Use upperlimb-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'motions-val :lambda-list '(m))
(cl:defmethod motions-val ((m <MotionsLoadedList-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:motions-val is deprecated.  Use upperlimb-srv:motions instead.")
  (motions m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MotionsLoadedList-response>) ostream)
  "Serializes a message object of type '<MotionsLoadedList-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'motions))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'motions))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MotionsLoadedList-response>) istream)
  "Deserializes a message object of type '<MotionsLoadedList-response>"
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
  (cl:setf (cl:slot-value msg 'motions) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'motions)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'upperlimb-msg:MotionInfo))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MotionsLoadedList-response>)))
  "Returns string type for a service object of type '<MotionsLoadedList-response>"
  "upperlimb/MotionsLoadedListResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MotionsLoadedList-response)))
  "Returns string type for a service object of type 'MotionsLoadedList-response"
  "upperlimb/MotionsLoadedListResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MotionsLoadedList-response>)))
  "Returns md5sum for a message object of type '<MotionsLoadedList-response>"
  "dc5887e535941e328b3e9be7a07aaa6a")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MotionsLoadedList-response)))
  "Returns md5sum for a message object of type 'MotionsLoadedList-response"
  "dc5887e535941e328b3e9be7a07aaa6a")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MotionsLoadedList-response>)))
  "Returns full string definition for message of type '<MotionsLoadedList-response>"
  (cl:format cl:nil "bool success~%string message~%upperlimb/MotionInfo[] motions        # 返回当前已经加载的所有动作信息~%~%================================================================================~%MSG: upperlimb/MotionInfo~%string filename         # 动作文件名称~%string alias            # 别名~%int8 arm_type           # 关节类型~%float64[] joints        # 第一个点数据~%int64 number            # 点位数量             ~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MotionsLoadedList-response)))
  "Returns full string definition for message of type 'MotionsLoadedList-response"
  (cl:format cl:nil "bool success~%string message~%upperlimb/MotionInfo[] motions        # 返回当前已经加载的所有动作信息~%~%================================================================================~%MSG: upperlimb/MotionInfo~%string filename         # 动作文件名称~%string alias            # 别名~%int8 arm_type           # 关节类型~%float64[] joints        # 第一个点数据~%int64 number            # 点位数量             ~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MotionsLoadedList-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'motions) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MotionsLoadedList-response>))
  "Converts a ROS message object to a list"
  (cl:list 'MotionsLoadedList-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':motions (motions msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'MotionsLoadedList)))
  'MotionsLoadedList-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'MotionsLoadedList)))
  'MotionsLoadedList-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MotionsLoadedList)))
  "Returns string type for a service object of type '<MotionsLoadedList>"
  "upperlimb/MotionsLoadedList")