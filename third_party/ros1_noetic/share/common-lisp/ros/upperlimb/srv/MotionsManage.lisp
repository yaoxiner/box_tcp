; Auto-generated. Do not edit!


(cl:in-package upperlimb-srv)


;//! \htmlinclude MotionsManage-request.msg.html

(cl:defclass <MotionsManage-request> (roslisp-msg-protocol:ros-message)
  ((filename
    :reader filename
    :initarg :filename
    :type cl:string
    :initform "")
   (alias
    :reader alias
    :initarg :alias
    :type cl:string
    :initform ""))
)

(cl:defclass MotionsManage-request (<MotionsManage-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MotionsManage-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MotionsManage-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<MotionsManage-request> is deprecated: use upperlimb-srv:MotionsManage-request instead.")))

(cl:ensure-generic-function 'filename-val :lambda-list '(m))
(cl:defmethod filename-val ((m <MotionsManage-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:filename-val is deprecated.  Use upperlimb-srv:filename instead.")
  (filename m))

(cl:ensure-generic-function 'alias-val :lambda-list '(m))
(cl:defmethod alias-val ((m <MotionsManage-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:alias-val is deprecated.  Use upperlimb-srv:alias instead.")
  (alias m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MotionsManage-request>) ostream)
  "Serializes a message object of type '<MotionsManage-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'filename))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'filename))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'alias))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'alias))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MotionsManage-request>) istream)
  "Deserializes a message object of type '<MotionsManage-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'filename) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'filename) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'alias) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'alias) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MotionsManage-request>)))
  "Returns string type for a service object of type '<MotionsManage-request>"
  "upperlimb/MotionsManageRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MotionsManage-request)))
  "Returns string type for a service object of type 'MotionsManage-request"
  "upperlimb/MotionsManageRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MotionsManage-request>)))
  "Returns md5sum for a message object of type '<MotionsManage-request>"
  "a24427f785f065c2e66be93208e1f832")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MotionsManage-request)))
  "Returns md5sum for a message object of type 'MotionsManage-request"
  "a24427f785f065c2e66be93208e1f832")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MotionsManage-request>)))
  "Returns full string definition for message of type '<MotionsManage-request>"
  (cl:format cl:nil "string filename              # 动作文件名称 (只检索后缀为.h5的文件,且符合内置规范的h5文件)~%string alias                 # 动作别名,如果为空,默认为动作文件名称~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MotionsManage-request)))
  "Returns full string definition for message of type 'MotionsManage-request"
  (cl:format cl:nil "string filename              # 动作文件名称 (只检索后缀为.h5的文件,且符合内置规范的h5文件)~%string alias                 # 动作别名,如果为空,默认为动作文件名称~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MotionsManage-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'filename))
     4 (cl:length (cl:slot-value msg 'alias))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MotionsManage-request>))
  "Converts a ROS message object to a list"
  (cl:list 'MotionsManage-request
    (cl:cons ':filename (filename msg))
    (cl:cons ':alias (alias msg))
))
;//! \htmlinclude MotionsManage-response.msg.html

(cl:defclass <MotionsManage-response> (roslisp-msg-protocol:ros-message)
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
   (info
    :reader info
    :initarg :info
    :type upperlimb-msg:MotionInfo
    :initform (cl:make-instance 'upperlimb-msg:MotionInfo)))
)

(cl:defclass MotionsManage-response (<MotionsManage-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MotionsManage-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MotionsManage-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<MotionsManage-response> is deprecated: use upperlimb-srv:MotionsManage-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <MotionsManage-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:success-val is deprecated.  Use upperlimb-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <MotionsManage-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:message-val is deprecated.  Use upperlimb-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'info-val :lambda-list '(m))
(cl:defmethod info-val ((m <MotionsManage-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:info-val is deprecated.  Use upperlimb-srv:info instead.")
  (info m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MotionsManage-response>) ostream)
  "Serializes a message object of type '<MotionsManage-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'info) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MotionsManage-response>) istream)
  "Deserializes a message object of type '<MotionsManage-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'info) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MotionsManage-response>)))
  "Returns string type for a service object of type '<MotionsManage-response>"
  "upperlimb/MotionsManageResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MotionsManage-response)))
  "Returns string type for a service object of type 'MotionsManage-response"
  "upperlimb/MotionsManageResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MotionsManage-response>)))
  "Returns md5sum for a message object of type '<MotionsManage-response>"
  "a24427f785f065c2e66be93208e1f832")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MotionsManage-response)))
  "Returns md5sum for a message object of type 'MotionsManage-response"
  "a24427f785f065c2e66be93208e1f832")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MotionsManage-response>)))
  "Returns full string definition for message of type '<MotionsManage-response>"
  (cl:format cl:nil "bool success~%string message~%upperlimb/MotionInfo info    # 如果成功加载,则为该动作的详细信息. (详细信息中会返回动作文件的第一个点数据,用户可利用该点数据自行运行到第一个点,然后再决定是否执行动作文件)~%~%~%~%# 当进行load时,alias可以为空,为空默认为动作文件名称~%# 当进行unload时,filename和alias可以只传一个,也可以都传,但是都传的话,需要确保两者是匹配的,否则会unload failed~%~%================================================================================~%MSG: upperlimb/MotionInfo~%string filename         # 动作文件名称~%string alias            # 别名~%int8 arm_type           # 关节类型~%float64[] joints        # 第一个点数据~%int64 number            # 点位数量             ~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MotionsManage-response)))
  "Returns full string definition for message of type 'MotionsManage-response"
  (cl:format cl:nil "bool success~%string message~%upperlimb/MotionInfo info    # 如果成功加载,则为该动作的详细信息. (详细信息中会返回动作文件的第一个点数据,用户可利用该点数据自行运行到第一个点,然后再决定是否执行动作文件)~%~%~%~%# 当进行load时,alias可以为空,为空默认为动作文件名称~%# 当进行unload时,filename和alias可以只传一个,也可以都传,但是都传的话,需要确保两者是匹配的,否则会unload failed~%~%================================================================================~%MSG: upperlimb/MotionInfo~%string filename         # 动作文件名称~%string alias            # 别名~%int8 arm_type           # 关节类型~%float64[] joints        # 第一个点数据~%int64 number            # 点位数量             ~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MotionsManage-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'info))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MotionsManage-response>))
  "Converts a ROS message object to a list"
  (cl:list 'MotionsManage-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':info (info msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'MotionsManage)))
  'MotionsManage-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'MotionsManage)))
  'MotionsManage-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MotionsManage)))
  "Returns string type for a service object of type '<MotionsManage>"
  "upperlimb/MotionsManage")