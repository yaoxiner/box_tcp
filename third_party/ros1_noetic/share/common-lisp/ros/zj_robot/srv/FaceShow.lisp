; Auto-generated. Do not edit!


(cl:in-package zj_robot-srv)


;//! \htmlinclude FaceShow-request.msg.html

(cl:defclass <FaceShow-request> (roslisp-msg-protocol:ros-message)
  ((media_path
    :reader media_path
    :initarg :media_path
    :type cl:string
    :initform "")
   (loop
    :reader loop
    :initarg :loop
    :type cl:boolean
    :initform cl:nil)
   (duration
    :reader duration
    :initarg :duration
    :type cl:float
    :initform 0.0))
)

(cl:defclass FaceShow-request (<FaceShow-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <FaceShow-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'FaceShow-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name zj_robot-srv:<FaceShow-request> is deprecated: use zj_robot-srv:FaceShow-request instead.")))

(cl:ensure-generic-function 'media_path-val :lambda-list '(m))
(cl:defmethod media_path-val ((m <FaceShow-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:media_path-val is deprecated.  Use zj_robot-srv:media_path instead.")
  (media_path m))

(cl:ensure-generic-function 'loop-val :lambda-list '(m))
(cl:defmethod loop-val ((m <FaceShow-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:loop-val is deprecated.  Use zj_robot-srv:loop instead.")
  (loop m))

(cl:ensure-generic-function 'duration-val :lambda-list '(m))
(cl:defmethod duration-val ((m <FaceShow-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:duration-val is deprecated.  Use zj_robot-srv:duration instead.")
  (duration m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <FaceShow-request>) ostream)
  "Serializes a message object of type '<FaceShow-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'media_path))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'media_path))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'loop) 1 0)) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'duration))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <FaceShow-request>) istream)
  "Deserializes a message object of type '<FaceShow-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'media_path) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'media_path) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:setf (cl:slot-value msg 'loop) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'duration) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<FaceShow-request>)))
  "Returns string type for a service object of type '<FaceShow-request>"
  "zj_robot/FaceShowRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'FaceShow-request)))
  "Returns string type for a service object of type 'FaceShow-request"
  "zj_robot/FaceShowRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<FaceShow-request>)))
  "Returns md5sum for a message object of type '<FaceShow-request>"
  "ab87f5494a52c6a3f5b8ba3e79e311ab")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'FaceShow-request)))
  "Returns md5sum for a message object of type 'FaceShow-request"
  "ab87f5494a52c6a3f5b8ba3e79e311ab")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<FaceShow-request>)))
  "Returns full string definition for message of type '<FaceShow-request>"
  (cl:format cl:nil "# 请求部分：指定要播放的媒体信息~%string media_path    # 媒体文件路径，可以是图片或视频~%bool loop            # 是否循环播放，true为循环，false为播放一次~%float32 duration       # 播放时长(秒)，0表示直到结束~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'FaceShow-request)))
  "Returns full string definition for message of type 'FaceShow-request"
  (cl:format cl:nil "# 请求部分：指定要播放的媒体信息~%string media_path    # 媒体文件路径，可以是图片或视频~%bool loop            # 是否循环播放，true为循环，false为播放一次~%float32 duration       # 播放时长(秒)，0表示直到结束~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <FaceShow-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'media_path))
     1
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <FaceShow-request>))
  "Converts a ROS message object to a list"
  (cl:list 'FaceShow-request
    (cl:cons ':media_path (media_path msg))
    (cl:cons ':loop (loop msg))
    (cl:cons ':duration (duration msg))
))
;//! \htmlinclude FaceShow-response.msg.html

(cl:defclass <FaceShow-response> (roslisp-msg-protocol:ros-message)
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
   (status_code
    :reader status_code
    :initarg :status_code
    :type cl:integer
    :initform 0))
)

(cl:defclass FaceShow-response (<FaceShow-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <FaceShow-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'FaceShow-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name zj_robot-srv:<FaceShow-response> is deprecated: use zj_robot-srv:FaceShow-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <FaceShow-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:success-val is deprecated.  Use zj_robot-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <FaceShow-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:message-val is deprecated.  Use zj_robot-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'status_code-val :lambda-list '(m))
(cl:defmethod status_code-val ((m <FaceShow-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:status_code-val is deprecated.  Use zj_robot-srv:status_code instead.")
  (status_code m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <FaceShow-response>) ostream)
  "Serializes a message object of type '<FaceShow-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:let* ((signed (cl:slot-value msg 'status_code)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <FaceShow-response>) istream)
  "Deserializes a message object of type '<FaceShow-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'status_code) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<FaceShow-response>)))
  "Returns string type for a service object of type '<FaceShow-response>"
  "zj_robot/FaceShowResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'FaceShow-response)))
  "Returns string type for a service object of type 'FaceShow-response"
  "zj_robot/FaceShowResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<FaceShow-response>)))
  "Returns md5sum for a message object of type '<FaceShow-response>"
  "ab87f5494a52c6a3f5b8ba3e79e311ab")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'FaceShow-response)))
  "Returns md5sum for a message object of type 'FaceShow-response"
  "ab87f5494a52c6a3f5b8ba3e79e311ab")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<FaceShow-response>)))
  "Returns full string definition for message of type '<FaceShow-response>"
  (cl:format cl:nil "# 响应部分：返回播放操作的结果~%bool success         # 操作是否成功~%string message       # 状态信息，如成功或错误原因~%int32 status_code    # 状态码，0表示成功，非0表示错误类型~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'FaceShow-response)))
  "Returns full string definition for message of type 'FaceShow-response"
  (cl:format cl:nil "# 响应部分：返回播放操作的结果~%bool success         # 操作是否成功~%string message       # 状态信息，如成功或错误原因~%int32 status_code    # 状态码，0表示成功，非0表示错误类型~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <FaceShow-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <FaceShow-response>))
  "Converts a ROS message object to a list"
  (cl:list 'FaceShow-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':status_code (status_code msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'FaceShow)))
  'FaceShow-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'FaceShow)))
  'FaceShow-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'FaceShow)))
  "Returns string type for a service object of type '<FaceShow>"
  "zj_robot/FaceShow")