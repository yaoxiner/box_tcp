; Auto-generated. Do not edit!


(cl:in-package manipulation-srv)


;//! \htmlinclude SceneUpdate-request.msg.html

(cl:defclass <SceneUpdate-request> (roslisp-msg-protocol:ros-message)
  ((obstacle_names
    :reader obstacle_names
    :initarg :obstacle_names
    :type (cl:vector cl:string)
   :initform (cl:make-array 0 :element-type 'cl:string :initial-element "")))
)

(cl:defclass SceneUpdate-request (<SceneUpdate-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SceneUpdate-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SceneUpdate-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-srv:<SceneUpdate-request> is deprecated: use manipulation-srv:SceneUpdate-request instead.")))

(cl:ensure-generic-function 'obstacle_names-val :lambda-list '(m))
(cl:defmethod obstacle_names-val ((m <SceneUpdate-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:obstacle_names-val is deprecated.  Use manipulation-srv:obstacle_names instead.")
  (obstacle_names m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SceneUpdate-request>) ostream)
  "Serializes a message object of type '<SceneUpdate-request>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'obstacle_names))))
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
   (cl:slot-value msg 'obstacle_names))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SceneUpdate-request>) istream)
  "Deserializes a message object of type '<SceneUpdate-request>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'obstacle_names) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'obstacle_names)))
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SceneUpdate-request>)))
  "Returns string type for a service object of type '<SceneUpdate-request>"
  "manipulation/SceneUpdateRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SceneUpdate-request)))
  "Returns string type for a service object of type 'SceneUpdate-request"
  "manipulation/SceneUpdateRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SceneUpdate-request>)))
  "Returns md5sum for a message object of type '<SceneUpdate-request>"
  "03aeff3ca4be6a5b5cefae0d182dedd9")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SceneUpdate-request)))
  "Returns md5sum for a message object of type 'SceneUpdate-request"
  "03aeff3ca4be6a5b5cefae0d182dedd9")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SceneUpdate-request>)))
  "Returns full string definition for message of type '<SceneUpdate-request>"
  (cl:format cl:nil "# Request~%string[] obstacle_names  # 加载的模型名称~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SceneUpdate-request)))
  "Returns full string definition for message of type 'SceneUpdate-request"
  (cl:format cl:nil "# Request~%string[] obstacle_names  # 加载的模型名称~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SceneUpdate-request>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'obstacle_names) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4 (cl:length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SceneUpdate-request>))
  "Converts a ROS message object to a list"
  (cl:list 'SceneUpdate-request
    (cl:cons ':obstacle_names (obstacle_names msg))
))
;//! \htmlinclude SceneUpdate-response.msg.html

(cl:defclass <SceneUpdate-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass SceneUpdate-response (<SceneUpdate-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SceneUpdate-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SceneUpdate-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-srv:<SceneUpdate-response> is deprecated: use manipulation-srv:SceneUpdate-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <SceneUpdate-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:success-val is deprecated.  Use manipulation-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <SceneUpdate-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:message-val is deprecated.  Use manipulation-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SceneUpdate-response>) ostream)
  "Serializes a message object of type '<SceneUpdate-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SceneUpdate-response>) istream)
  "Deserializes a message object of type '<SceneUpdate-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SceneUpdate-response>)))
  "Returns string type for a service object of type '<SceneUpdate-response>"
  "manipulation/SceneUpdateResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SceneUpdate-response)))
  "Returns string type for a service object of type 'SceneUpdate-response"
  "manipulation/SceneUpdateResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SceneUpdate-response>)))
  "Returns md5sum for a message object of type '<SceneUpdate-response>"
  "03aeff3ca4be6a5b5cefae0d182dedd9")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SceneUpdate-response)))
  "Returns md5sum for a message object of type 'SceneUpdate-response"
  "03aeff3ca4be6a5b5cefae0d182dedd9")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SceneUpdate-response>)))
  "Returns full string definition for message of type '<SceneUpdate-response>"
  (cl:format cl:nil "# Response~%bool success  # 是否成功~%string message  # 反馈信息~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SceneUpdate-response)))
  "Returns full string definition for message of type 'SceneUpdate-response"
  (cl:format cl:nil "# Response~%bool success  # 是否成功~%string message  # 反馈信息~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SceneUpdate-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SceneUpdate-response>))
  "Converts a ROS message object to a list"
  (cl:list 'SceneUpdate-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'SceneUpdate)))
  'SceneUpdate-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'SceneUpdate)))
  'SceneUpdate-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SceneUpdate)))
  "Returns string type for a service object of type '<SceneUpdate>"
  "manipulation/SceneUpdate")