; Auto-generated. Do not edit!


(cl:in-package zj_robot-srv)


;//! \htmlinclude WifiList-request.msg.html

(cl:defclass <WifiList-request> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass WifiList-request (<WifiList-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <WifiList-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'WifiList-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name zj_robot-srv:<WifiList-request> is deprecated: use zj_robot-srv:WifiList-request instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <WifiList-request>) ostream)
  "Serializes a message object of type '<WifiList-request>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <WifiList-request>) istream)
  "Deserializes a message object of type '<WifiList-request>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<WifiList-request>)))
  "Returns string type for a service object of type '<WifiList-request>"
  "zj_robot/WifiListRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'WifiList-request)))
  "Returns string type for a service object of type 'WifiList-request"
  "zj_robot/WifiListRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<WifiList-request>)))
  "Returns md5sum for a message object of type '<WifiList-request>"
  "da16fc92e3ccd28d27095195043ba65e")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'WifiList-request)))
  "Returns md5sum for a message object of type 'WifiList-request"
  "da16fc92e3ccd28d27095195043ba65e")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<WifiList-request>)))
  "Returns full string definition for message of type '<WifiList-request>"
  (cl:format cl:nil "# 请求部分（无参数）~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'WifiList-request)))
  "Returns full string definition for message of type 'WifiList-request"
  (cl:format cl:nil "# 请求部分（无参数）~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <WifiList-request>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <WifiList-request>))
  "Converts a ROS message object to a list"
  (cl:list 'WifiList-request
))
;//! \htmlinclude WifiList-response.msg.html

(cl:defclass <WifiList-response> (roslisp-msg-protocol:ros-message)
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
   (wifi_count
    :reader wifi_count
    :initarg :wifi_count
    :type cl:integer
    :initform 0)
   (wifi_names
    :reader wifi_names
    :initarg :wifi_names
    :type (cl:vector cl:string)
   :initform (cl:make-array 0 :element-type 'cl:string :initial-element "")))
)

(cl:defclass WifiList-response (<WifiList-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <WifiList-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'WifiList-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name zj_robot-srv:<WifiList-response> is deprecated: use zj_robot-srv:WifiList-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <WifiList-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:success-val is deprecated.  Use zj_robot-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <WifiList-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:message-val is deprecated.  Use zj_robot-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'wifi_count-val :lambda-list '(m))
(cl:defmethod wifi_count-val ((m <WifiList-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:wifi_count-val is deprecated.  Use zj_robot-srv:wifi_count instead.")
  (wifi_count m))

(cl:ensure-generic-function 'wifi_names-val :lambda-list '(m))
(cl:defmethod wifi_names-val ((m <WifiList-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:wifi_names-val is deprecated.  Use zj_robot-srv:wifi_names instead.")
  (wifi_names m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <WifiList-response>) ostream)
  "Serializes a message object of type '<WifiList-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:let* ((signed (cl:slot-value msg 'wifi_count)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'wifi_names))))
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
   (cl:slot-value msg 'wifi_names))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <WifiList-response>) istream)
  "Deserializes a message object of type '<WifiList-response>"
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
      (cl:setf (cl:slot-value msg 'wifi_count) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'wifi_names) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'wifi_names)))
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<WifiList-response>)))
  "Returns string type for a service object of type '<WifiList-response>"
  "zj_robot/WifiListResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'WifiList-response)))
  "Returns string type for a service object of type 'WifiList-response"
  "zj_robot/WifiListResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<WifiList-response>)))
  "Returns md5sum for a message object of type '<WifiList-response>"
  "da16fc92e3ccd28d27095195043ba65e")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'WifiList-response)))
  "Returns md5sum for a message object of type 'WifiList-response"
  "da16fc92e3ccd28d27095195043ba65e")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<WifiList-response>)))
  "Returns full string definition for message of type '<WifiList-response>"
  (cl:format cl:nil "# 响应部分~%bool success             # 操作是否成功~%string message           # 状态描述（成功/错误信息）~%int32 wifi_count         # WiFi热点数量~%string[] wifi_names      # WiFi信息数组，格式：\"BSSID|SSID\"（例如：\"14:D8:64:73:95:0C|teleoperation_1\"）~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'WifiList-response)))
  "Returns full string definition for message of type 'WifiList-response"
  (cl:format cl:nil "# 响应部分~%bool success             # 操作是否成功~%string message           # 状态描述（成功/错误信息）~%int32 wifi_count         # WiFi热点数量~%string[] wifi_names      # WiFi信息数组，格式：\"BSSID|SSID\"（例如：\"14:D8:64:73:95:0C|teleoperation_1\"）~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <WifiList-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     4
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'wifi_names) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4 (cl:length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <WifiList-response>))
  "Converts a ROS message object to a list"
  (cl:list 'WifiList-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':wifi_count (wifi_count msg))
    (cl:cons ':wifi_names (wifi_names msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'WifiList)))
  'WifiList-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'WifiList)))
  'WifiList-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'WifiList)))
  "Returns string type for a service object of type '<WifiList>"
  "zj_robot/WifiList")