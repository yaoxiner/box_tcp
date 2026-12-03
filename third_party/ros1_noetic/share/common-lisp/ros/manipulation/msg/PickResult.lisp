; Auto-generated. Do not edit!


(cl:in-package manipulation-msg)


;//! \htmlinclude PickResult.msg.html

(cl:defclass <PickResult> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil)
   (hand
    :reader hand
    :initarg :hand
    :type cl:string
    :initform "")
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform ""))
)

(cl:defclass PickResult (<PickResult>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <PickResult>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'PickResult)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-msg:<PickResult> is deprecated: use manipulation-msg:PickResult instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <PickResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-msg:success-val is deprecated.  Use manipulation-msg:success instead.")
  (success m))

(cl:ensure-generic-function 'hand-val :lambda-list '(m))
(cl:defmethod hand-val ((m <PickResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-msg:hand-val is deprecated.  Use manipulation-msg:hand instead.")
  (hand m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <PickResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-msg:message-val is deprecated.  Use manipulation-msg:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <PickResult>) ostream)
  "Serializes a message object of type '<PickResult>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'hand))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'hand))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <PickResult>) istream)
  "Deserializes a message object of type '<PickResult>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'hand) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'hand) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<PickResult>)))
  "Returns string type for a message object of type '<PickResult>"
  "manipulation/PickResult")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PickResult)))
  "Returns string type for a message object of type 'PickResult"
  "manipulation/PickResult")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<PickResult>)))
  "Returns md5sum for a message object of type '<PickResult>"
  "a6449dfb289e324d28e852562b0c690a")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'PickResult)))
  "Returns md5sum for a message object of type 'PickResult"
  "a6449dfb289e324d28e852562b0c690a")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<PickResult>)))
  "Returns full string definition for message of type '<PickResult>"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%# Result~%bool success  # 是否成功~%string hand  # 哪只手抓取，right/left~%string message  # 反馈信息~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'PickResult)))
  "Returns full string definition for message of type 'PickResult"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%# Result~%bool success  # 是否成功~%string hand  # 哪只手抓取，right/left~%string message  # 反馈信息~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <PickResult>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'hand))
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <PickResult>))
  "Converts a ROS message object to a list"
  (cl:list 'PickResult
    (cl:cons ':success (success msg))
    (cl:cons ':hand (hand msg))
    (cl:cons ':message (message msg))
))
