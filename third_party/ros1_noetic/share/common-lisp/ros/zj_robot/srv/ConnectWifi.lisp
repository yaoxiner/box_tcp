; Auto-generated. Do not edit!


(cl:in-package zj_robot-srv)


;//! \htmlinclude ConnectWifi-request.msg.html

(cl:defclass <ConnectWifi-request> (roslisp-msg-protocol:ros-message)
  ((wifi_name
    :reader wifi_name
    :initarg :wifi_name
    :type cl:string
    :initform "")
   (wifi_password
    :reader wifi_password
    :initarg :wifi_password
    :type cl:string
    :initform ""))
)

(cl:defclass ConnectWifi-request (<ConnectWifi-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ConnectWifi-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ConnectWifi-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name zj_robot-srv:<ConnectWifi-request> is deprecated: use zj_robot-srv:ConnectWifi-request instead.")))

(cl:ensure-generic-function 'wifi_name-val :lambda-list '(m))
(cl:defmethod wifi_name-val ((m <ConnectWifi-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:wifi_name-val is deprecated.  Use zj_robot-srv:wifi_name instead.")
  (wifi_name m))

(cl:ensure-generic-function 'wifi_password-val :lambda-list '(m))
(cl:defmethod wifi_password-val ((m <ConnectWifi-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:wifi_password-val is deprecated.  Use zj_robot-srv:wifi_password instead.")
  (wifi_password m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ConnectWifi-request>) ostream)
  "Serializes a message object of type '<ConnectWifi-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'wifi_name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'wifi_name))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'wifi_password))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'wifi_password))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ConnectWifi-request>) istream)
  "Deserializes a message object of type '<ConnectWifi-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'wifi_name) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'wifi_name) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'wifi_password) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'wifi_password) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ConnectWifi-request>)))
  "Returns string type for a service object of type '<ConnectWifi-request>"
  "zj_robot/ConnectWifiRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ConnectWifi-request)))
  "Returns string type for a service object of type 'ConnectWifi-request"
  "zj_robot/ConnectWifiRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ConnectWifi-request>)))
  "Returns md5sum for a message object of type '<ConnectWifi-request>"
  "3535ef3fe2793b397e21609340913701")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ConnectWifi-request)))
  "Returns md5sum for a message object of type 'ConnectWifi-request"
  "3535ef3fe2793b397e21609340913701")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ConnectWifi-request>)))
  "Returns full string definition for message of type '<ConnectWifi-request>"
  (cl:format cl:nil "string wifi_name~%string wifi_password~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ConnectWifi-request)))
  "Returns full string definition for message of type 'ConnectWifi-request"
  (cl:format cl:nil "string wifi_name~%string wifi_password~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ConnectWifi-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'wifi_name))
     4 (cl:length (cl:slot-value msg 'wifi_password))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ConnectWifi-request>))
  "Converts a ROS message object to a list"
  (cl:list 'ConnectWifi-request
    (cl:cons ':wifi_name (wifi_name msg))
    (cl:cons ':wifi_password (wifi_password msg))
))
;//! \htmlinclude ConnectWifi-response.msg.html

(cl:defclass <ConnectWifi-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform ""))
)

(cl:defclass ConnectWifi-response (<ConnectWifi-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ConnectWifi-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ConnectWifi-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name zj_robot-srv:<ConnectWifi-response> is deprecated: use zj_robot-srv:ConnectWifi-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <ConnectWifi-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:success-val is deprecated.  Use zj_robot-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <ConnectWifi-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:message-val is deprecated.  Use zj_robot-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ConnectWifi-response>) ostream)
  "Serializes a message object of type '<ConnectWifi-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ConnectWifi-response>) istream)
  "Deserializes a message object of type '<ConnectWifi-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ConnectWifi-response>)))
  "Returns string type for a service object of type '<ConnectWifi-response>"
  "zj_robot/ConnectWifiResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ConnectWifi-response)))
  "Returns string type for a service object of type 'ConnectWifi-response"
  "zj_robot/ConnectWifiResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ConnectWifi-response>)))
  "Returns md5sum for a message object of type '<ConnectWifi-response>"
  "3535ef3fe2793b397e21609340913701")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ConnectWifi-response)))
  "Returns md5sum for a message object of type 'ConnectWifi-response"
  "3535ef3fe2793b397e21609340913701")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ConnectWifi-response>)))
  "Returns full string definition for message of type '<ConnectWifi-response>"
  (cl:format cl:nil "bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ConnectWifi-response)))
  "Returns full string definition for message of type 'ConnectWifi-response"
  (cl:format cl:nil "bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ConnectWifi-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ConnectWifi-response>))
  "Converts a ROS message object to a list"
  (cl:list 'ConnectWifi-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'ConnectWifi)))
  'ConnectWifi-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'ConnectWifi)))
  'ConnectWifi-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ConnectWifi)))
  "Returns string type for a service object of type '<ConnectWifi>"
  "zj_robot/ConnectWifi")