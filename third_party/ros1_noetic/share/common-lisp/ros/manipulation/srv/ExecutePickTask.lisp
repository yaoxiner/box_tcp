; Auto-generated. Do not edit!


(cl:in-package manipulation-srv)


;//! \htmlinclude ExecutePickTask-request.msg.html

(cl:defclass <ExecutePickTask-request> (roslisp-msg-protocol:ros-message)
  ((target_label
    :reader target_label
    :initarg :target_label
    :type cl:string
    :initform ""))
)

(cl:defclass ExecutePickTask-request (<ExecutePickTask-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ExecutePickTask-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ExecutePickTask-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-srv:<ExecutePickTask-request> is deprecated: use manipulation-srv:ExecutePickTask-request instead.")))

(cl:ensure-generic-function 'target_label-val :lambda-list '(m))
(cl:defmethod target_label-val ((m <ExecutePickTask-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:target_label-val is deprecated.  Use manipulation-srv:target_label instead.")
  (target_label m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ExecutePickTask-request>) ostream)
  "Serializes a message object of type '<ExecutePickTask-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'target_label))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'target_label))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ExecutePickTask-request>) istream)
  "Deserializes a message object of type '<ExecutePickTask-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'target_label) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'target_label) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ExecutePickTask-request>)))
  "Returns string type for a service object of type '<ExecutePickTask-request>"
  "manipulation/ExecutePickTaskRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ExecutePickTask-request)))
  "Returns string type for a service object of type 'ExecutePickTask-request"
  "manipulation/ExecutePickTaskRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ExecutePickTask-request>)))
  "Returns md5sum for a message object of type '<ExecutePickTask-request>"
  "a973b639fc3ea74aa0db77cfad4a3f61")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ExecutePickTask-request)))
  "Returns md5sum for a message object of type 'ExecutePickTask-request"
  "a973b639fc3ea74aa0db77cfad4a3f61")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ExecutePickTask-request>)))
  "Returns full string definition for message of type '<ExecutePickTask-request>"
  (cl:format cl:nil "# Request~%string target_label  # 要抓取的目标物体的标签，例如 \"chip_can_ori\"~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ExecutePickTask-request)))
  "Returns full string definition for message of type 'ExecutePickTask-request"
  (cl:format cl:nil "# Request~%string target_label  # 要抓取的目标物体的标签，例如 \"chip_can_ori\"~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ExecutePickTask-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'target_label))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ExecutePickTask-request>))
  "Converts a ROS message object to a list"
  (cl:list 'ExecutePickTask-request
    (cl:cons ':target_label (target_label msg))
))
;//! \htmlinclude ExecutePickTask-response.msg.html

(cl:defclass <ExecutePickTask-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass ExecutePickTask-response (<ExecutePickTask-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ExecutePickTask-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ExecutePickTask-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-srv:<ExecutePickTask-response> is deprecated: use manipulation-srv:ExecutePickTask-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <ExecutePickTask-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:success-val is deprecated.  Use manipulation-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <ExecutePickTask-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:message-val is deprecated.  Use manipulation-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ExecutePickTask-response>) ostream)
  "Serializes a message object of type '<ExecutePickTask-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ExecutePickTask-response>) istream)
  "Deserializes a message object of type '<ExecutePickTask-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ExecutePickTask-response>)))
  "Returns string type for a service object of type '<ExecutePickTask-response>"
  "manipulation/ExecutePickTaskResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ExecutePickTask-response)))
  "Returns string type for a service object of type 'ExecutePickTask-response"
  "manipulation/ExecutePickTaskResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ExecutePickTask-response>)))
  "Returns md5sum for a message object of type '<ExecutePickTask-response>"
  "a973b639fc3ea74aa0db77cfad4a3f61")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ExecutePickTask-response)))
  "Returns md5sum for a message object of type 'ExecutePickTask-response"
  "a973b639fc3ea74aa0db77cfad4a3f61")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ExecutePickTask-response>)))
  "Returns full string definition for message of type '<ExecutePickTask-response>"
  (cl:format cl:nil "# Response~%bool success  # 是否成功~%string message  # 反馈信息~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ExecutePickTask-response)))
  "Returns full string definition for message of type 'ExecutePickTask-response"
  (cl:format cl:nil "# Response~%bool success  # 是否成功~%string message  # 反馈信息~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ExecutePickTask-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ExecutePickTask-response>))
  "Converts a ROS message object to a list"
  (cl:list 'ExecutePickTask-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'ExecutePickTask)))
  'ExecutePickTask-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'ExecutePickTask)))
  'ExecutePickTask-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ExecutePickTask)))
  "Returns string type for a service object of type '<ExecutePickTask>"
  "manipulation/ExecutePickTask")