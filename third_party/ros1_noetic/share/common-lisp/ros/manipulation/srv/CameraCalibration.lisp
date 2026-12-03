; Auto-generated. Do not edit!


(cl:in-package manipulation-srv)


;//! \htmlinclude CameraCalibration-request.msg.html

(cl:defclass <CameraCalibration-request> (roslisp-msg-protocol:ros-message)
  ((camera_name
    :reader camera_name
    :initarg :camera_name
    :type cl:string
    :initform "")
   (purpose
    :reader purpose
    :initarg :purpose
    :type cl:string
    :initform "")
   (mode
    :reader mode
    :initarg :mode
    :type cl:string
    :initform ""))
)

(cl:defclass CameraCalibration-request (<CameraCalibration-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <CameraCalibration-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'CameraCalibration-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-srv:<CameraCalibration-request> is deprecated: use manipulation-srv:CameraCalibration-request instead.")))

(cl:ensure-generic-function 'camera_name-val :lambda-list '(m))
(cl:defmethod camera_name-val ((m <CameraCalibration-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:camera_name-val is deprecated.  Use manipulation-srv:camera_name instead.")
  (camera_name m))

(cl:ensure-generic-function 'purpose-val :lambda-list '(m))
(cl:defmethod purpose-val ((m <CameraCalibration-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:purpose-val is deprecated.  Use manipulation-srv:purpose instead.")
  (purpose m))

(cl:ensure-generic-function 'mode-val :lambda-list '(m))
(cl:defmethod mode-val ((m <CameraCalibration-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:mode-val is deprecated.  Use manipulation-srv:mode instead.")
  (mode m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <CameraCalibration-request>) ostream)
  "Serializes a message object of type '<CameraCalibration-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'camera_name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'camera_name))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'purpose))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'purpose))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'mode))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'mode))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <CameraCalibration-request>) istream)
  "Deserializes a message object of type '<CameraCalibration-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'camera_name) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'camera_name) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'purpose) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'purpose) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'mode) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'mode) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<CameraCalibration-request>)))
  "Returns string type for a service object of type '<CameraCalibration-request>"
  "manipulation/CameraCalibrationRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'CameraCalibration-request)))
  "Returns string type for a service object of type 'CameraCalibration-request"
  "manipulation/CameraCalibrationRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<CameraCalibration-request>)))
  "Returns md5sum for a message object of type '<CameraCalibration-request>"
  "108e5ebd7aec89bca57ffd16ddca0011")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'CameraCalibration-request)))
  "Returns md5sum for a message object of type 'CameraCalibration-request"
  "108e5ebd7aec89bca57ffd16ddca0011")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<CameraCalibration-request>)))
  "Returns full string definition for message of type '<CameraCalibration-request>"
  (cl:format cl:nil "# Request~%string camera_name  # 相机名称，可选值：[\"sacrum_to_hand\", \"left_in_hand\", \"right_in_hand\"]~%string purpose  # 目的，可选值：[\"extrinsic\", \"intrinsic\"]~%string mode  # 模式，可选值：[\"from_folder\", \"run_trajectory\"]~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'CameraCalibration-request)))
  "Returns full string definition for message of type 'CameraCalibration-request"
  (cl:format cl:nil "# Request~%string camera_name  # 相机名称，可选值：[\"sacrum_to_hand\", \"left_in_hand\", \"right_in_hand\"]~%string purpose  # 目的，可选值：[\"extrinsic\", \"intrinsic\"]~%string mode  # 模式，可选值：[\"from_folder\", \"run_trajectory\"]~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <CameraCalibration-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'camera_name))
     4 (cl:length (cl:slot-value msg 'purpose))
     4 (cl:length (cl:slot-value msg 'mode))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <CameraCalibration-request>))
  "Converts a ROS message object to a list"
  (cl:list 'CameraCalibration-request
    (cl:cons ':camera_name (camera_name msg))
    (cl:cons ':purpose (purpose msg))
    (cl:cons ':mode (mode msg))
))
;//! \htmlinclude CameraCalibration-response.msg.html

(cl:defclass <CameraCalibration-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass CameraCalibration-response (<CameraCalibration-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <CameraCalibration-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'CameraCalibration-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-srv:<CameraCalibration-response> is deprecated: use manipulation-srv:CameraCalibration-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <CameraCalibration-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:success-val is deprecated.  Use manipulation-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <CameraCalibration-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:message-val is deprecated.  Use manipulation-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <CameraCalibration-response>) ostream)
  "Serializes a message object of type '<CameraCalibration-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <CameraCalibration-response>) istream)
  "Deserializes a message object of type '<CameraCalibration-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<CameraCalibration-response>)))
  "Returns string type for a service object of type '<CameraCalibration-response>"
  "manipulation/CameraCalibrationResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'CameraCalibration-response)))
  "Returns string type for a service object of type 'CameraCalibration-response"
  "manipulation/CameraCalibrationResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<CameraCalibration-response>)))
  "Returns md5sum for a message object of type '<CameraCalibration-response>"
  "108e5ebd7aec89bca57ffd16ddca0011")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'CameraCalibration-response)))
  "Returns md5sum for a message object of type 'CameraCalibration-response"
  "108e5ebd7aec89bca57ffd16ddca0011")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<CameraCalibration-response>)))
  "Returns full string definition for message of type '<CameraCalibration-response>"
  (cl:format cl:nil "# Response~%bool success  # 是否成功~%string message  # 反馈信息~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'CameraCalibration-response)))
  "Returns full string definition for message of type 'CameraCalibration-response"
  (cl:format cl:nil "# Response~%bool success  # 是否成功~%string message  # 反馈信息~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <CameraCalibration-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <CameraCalibration-response>))
  "Converts a ROS message object to a list"
  (cl:list 'CameraCalibration-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'CameraCalibration)))
  'CameraCalibration-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'CameraCalibration)))
  'CameraCalibration-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'CameraCalibration)))
  "Returns string type for a service object of type '<CameraCalibration>"
  "manipulation/CameraCalibration")