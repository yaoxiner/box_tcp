; Auto-generated. Do not edit!


(cl:in-package audio-srv)


;//! \htmlinclude GetDeviceList-request.msg.html

(cl:defclass <GetDeviceList-request> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass GetDeviceList-request (<GetDeviceList-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <GetDeviceList-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'GetDeviceList-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name audio-srv:<GetDeviceList-request> is deprecated: use audio-srv:GetDeviceList-request instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <GetDeviceList-request>) ostream)
  "Serializes a message object of type '<GetDeviceList-request>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <GetDeviceList-request>) istream)
  "Deserializes a message object of type '<GetDeviceList-request>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<GetDeviceList-request>)))
  "Returns string type for a service object of type '<GetDeviceList-request>"
  "audio/GetDeviceListRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetDeviceList-request)))
  "Returns string type for a service object of type 'GetDeviceList-request"
  "audio/GetDeviceListRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<GetDeviceList-request>)))
  "Returns md5sum for a message object of type '<GetDeviceList-request>"
  "4c1338c7d1faf1ad82375977cf457a26")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'GetDeviceList-request)))
  "Returns md5sum for a message object of type 'GetDeviceList-request"
  "4c1338c7d1faf1ad82375977cf457a26")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<GetDeviceList-request>)))
  "Returns full string definition for message of type '<GetDeviceList-request>"
  (cl:format cl:nil "# 获取设备列表服务~%# 用于麦克风设备列表: /zj_humanoid/audio/microphone/get_devices_list~%# 用于扬声器设备列表: /zj_humanoid/audio/speaker/get_devices_list~%~%# Request~%# 无请求参数~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'GetDeviceList-request)))
  "Returns full string definition for message of type 'GetDeviceList-request"
  (cl:format cl:nil "# 获取设备列表服务~%# 用于麦克风设备列表: /zj_humanoid/audio/microphone/get_devices_list~%# 用于扬声器设备列表: /zj_humanoid/audio/speaker/get_devices_list~%~%# Request~%# 无请求参数~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <GetDeviceList-request>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <GetDeviceList-request>))
  "Converts a ROS message object to a list"
  (cl:list 'GetDeviceList-request
))
;//! \htmlinclude GetDeviceList-response.msg.html

(cl:defclass <GetDeviceList-response> (roslisp-msg-protocol:ros-message)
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
   (status
    :reader status
    :initarg :status
    :type cl:integer
    :initform 0)
   (devicelist
    :reader devicelist
    :initarg :devicelist
    :type (cl:vector cl:string)
   :initform (cl:make-array 0 :element-type 'cl:string :initial-element "")))
)

(cl:defclass GetDeviceList-response (<GetDeviceList-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <GetDeviceList-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'GetDeviceList-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name audio-srv:<GetDeviceList-response> is deprecated: use audio-srv:GetDeviceList-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <GetDeviceList-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-srv:success-val is deprecated.  Use audio-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <GetDeviceList-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-srv:message-val is deprecated.  Use audio-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'status-val :lambda-list '(m))
(cl:defmethod status-val ((m <GetDeviceList-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-srv:status-val is deprecated.  Use audio-srv:status instead.")
  (status m))

(cl:ensure-generic-function 'devicelist-val :lambda-list '(m))
(cl:defmethod devicelist-val ((m <GetDeviceList-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-srv:devicelist-val is deprecated.  Use audio-srv:devicelist instead.")
  (devicelist m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <GetDeviceList-response>) ostream)
  "Serializes a message object of type '<GetDeviceList-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:let* ((signed (cl:slot-value msg 'status)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'devicelist))))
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
   (cl:slot-value msg 'devicelist))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <GetDeviceList-response>) istream)
  "Deserializes a message object of type '<GetDeviceList-response>"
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
      (cl:setf (cl:slot-value msg 'status) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'devicelist) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'devicelist)))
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<GetDeviceList-response>)))
  "Returns string type for a service object of type '<GetDeviceList-response>"
  "audio/GetDeviceListResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetDeviceList-response)))
  "Returns string type for a service object of type 'GetDeviceList-response"
  "audio/GetDeviceListResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<GetDeviceList-response>)))
  "Returns md5sum for a message object of type '<GetDeviceList-response>"
  "4c1338c7d1faf1ad82375977cf457a26")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'GetDeviceList-response)))
  "Returns md5sum for a message object of type 'GetDeviceList-response"
  "4c1338c7d1faf1ad82375977cf457a26")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<GetDeviceList-response>)))
  "Returns full string definition for message of type '<GetDeviceList-response>"
  (cl:format cl:nil "~%# Response~%bool success              # 执行是否成功~%string message            # 返回消息~%int32 status              # 状态码~%string[] devicelist       # 设备列表~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'GetDeviceList-response)))
  "Returns full string definition for message of type 'GetDeviceList-response"
  (cl:format cl:nil "~%# Response~%bool success              # 执行是否成功~%string message            # 返回消息~%int32 status              # 状态码~%string[] devicelist       # 设备列表~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <GetDeviceList-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     4
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'devicelist) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4 (cl:length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <GetDeviceList-response>))
  "Converts a ROS message object to a list"
  (cl:list 'GetDeviceList-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':status (status msg))
    (cl:cons ':devicelist (devicelist msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'GetDeviceList)))
  'GetDeviceList-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'GetDeviceList)))
  'GetDeviceList-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetDeviceList)))
  "Returns string type for a service object of type '<GetDeviceList>"
  "audio/GetDeviceList")