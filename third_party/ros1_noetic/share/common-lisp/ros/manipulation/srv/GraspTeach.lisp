; Auto-generated. Do not edit!


(cl:in-package manipulation-srv)


;//! \htmlinclude GraspTeach-request.msg.html

(cl:defclass <GraspTeach-request> (roslisp-msg-protocol:ros-message)
  ((which_arm
    :reader which_arm
    :initarg :which_arm
    :type cl:string
    :initform "")
   (object_label
    :reader object_label
    :initarg :object_label
    :type cl:string
    :initform ""))
)

(cl:defclass GraspTeach-request (<GraspTeach-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <GraspTeach-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'GraspTeach-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-srv:<GraspTeach-request> is deprecated: use manipulation-srv:GraspTeach-request instead.")))

(cl:ensure-generic-function 'which_arm-val :lambda-list '(m))
(cl:defmethod which_arm-val ((m <GraspTeach-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:which_arm-val is deprecated.  Use manipulation-srv:which_arm instead.")
  (which_arm m))

(cl:ensure-generic-function 'object_label-val :lambda-list '(m))
(cl:defmethod object_label-val ((m <GraspTeach-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:object_label-val is deprecated.  Use manipulation-srv:object_label instead.")
  (object_label m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <GraspTeach-request>) ostream)
  "Serializes a message object of type '<GraspTeach-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'which_arm))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'which_arm))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'object_label))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'object_label))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <GraspTeach-request>) istream)
  "Deserializes a message object of type '<GraspTeach-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'which_arm) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'which_arm) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'object_label) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'object_label) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<GraspTeach-request>)))
  "Returns string type for a service object of type '<GraspTeach-request>"
  "manipulation/GraspTeachRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GraspTeach-request)))
  "Returns string type for a service object of type 'GraspTeach-request"
  "manipulation/GraspTeachRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<GraspTeach-request>)))
  "Returns md5sum for a message object of type '<GraspTeach-request>"
  "5e459e4de61a546721b49499591ed35f")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'GraspTeach-request)))
  "Returns md5sum for a message object of type 'GraspTeach-request"
  "5e459e4de61a546721b49499591ed35f")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<GraspTeach-request>)))
  "Returns full string definition for message of type '<GraspTeach-request>"
  (cl:format cl:nil "# Request~%string which_arm  # 手臂选择，可选值：[\"left\", \"right\"]~%string object_label  # 物体名称~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'GraspTeach-request)))
  "Returns full string definition for message of type 'GraspTeach-request"
  (cl:format cl:nil "# Request~%string which_arm  # 手臂选择，可选值：[\"left\", \"right\"]~%string object_label  # 物体名称~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <GraspTeach-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'which_arm))
     4 (cl:length (cl:slot-value msg 'object_label))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <GraspTeach-request>))
  "Converts a ROS message object to a list"
  (cl:list 'GraspTeach-request
    (cl:cons ':which_arm (which_arm msg))
    (cl:cons ':object_label (object_label msg))
))
;//! \htmlinclude GraspTeach-response.msg.html

(cl:defclass <GraspTeach-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass GraspTeach-response (<GraspTeach-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <GraspTeach-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'GraspTeach-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-srv:<GraspTeach-response> is deprecated: use manipulation-srv:GraspTeach-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <GraspTeach-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:success-val is deprecated.  Use manipulation-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <GraspTeach-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:message-val is deprecated.  Use manipulation-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <GraspTeach-response>) ostream)
  "Serializes a message object of type '<GraspTeach-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <GraspTeach-response>) istream)
  "Deserializes a message object of type '<GraspTeach-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<GraspTeach-response>)))
  "Returns string type for a service object of type '<GraspTeach-response>"
  "manipulation/GraspTeachResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GraspTeach-response)))
  "Returns string type for a service object of type 'GraspTeach-response"
  "manipulation/GraspTeachResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<GraspTeach-response>)))
  "Returns md5sum for a message object of type '<GraspTeach-response>"
  "5e459e4de61a546721b49499591ed35f")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'GraspTeach-response)))
  "Returns md5sum for a message object of type 'GraspTeach-response"
  "5e459e4de61a546721b49499591ed35f")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<GraspTeach-response>)))
  "Returns full string definition for message of type '<GraspTeach-response>"
  (cl:format cl:nil "# Response~%bool success  # 是否成功~%string message  # 反馈信息~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'GraspTeach-response)))
  "Returns full string definition for message of type 'GraspTeach-response"
  (cl:format cl:nil "# Response~%bool success  # 是否成功~%string message  # 反馈信息~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <GraspTeach-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <GraspTeach-response>))
  "Converts a ROS message object to a list"
  (cl:list 'GraspTeach-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'GraspTeach)))
  'GraspTeach-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'GraspTeach)))
  'GraspTeach-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GraspTeach)))
  "Returns string type for a service object of type '<GraspTeach>"
  "manipulation/GraspTeach")