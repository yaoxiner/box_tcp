; Auto-generated. Do not edit!


(cl:in-package sensor-srv)


;//! \htmlinclude CameraInfo-request.msg.html

(cl:defclass <CameraInfo-request> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass CameraInfo-request (<CameraInfo-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <CameraInfo-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'CameraInfo-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name sensor-srv:<CameraInfo-request> is deprecated: use sensor-srv:CameraInfo-request instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <CameraInfo-request>) ostream)
  "Serializes a message object of type '<CameraInfo-request>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <CameraInfo-request>) istream)
  "Deserializes a message object of type '<CameraInfo-request>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<CameraInfo-request>)))
  "Returns string type for a service object of type '<CameraInfo-request>"
  "sensor/CameraInfoRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'CameraInfo-request)))
  "Returns string type for a service object of type 'CameraInfo-request"
  "sensor/CameraInfoRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<CameraInfo-request>)))
  "Returns md5sum for a message object of type '<CameraInfo-request>"
  "0f2a9246811145d0564149ffa158c040")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'CameraInfo-request)))
  "Returns md5sum for a message object of type 'CameraInfo-request"
  "0f2a9246811145d0564149ffa158c040")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<CameraInfo-request>)))
  "Returns full string definition for message of type '<CameraInfo-request>"
  (cl:format cl:nil "# Request~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'CameraInfo-request)))
  "Returns full string definition for message of type 'CameraInfo-request"
  (cl:format cl:nil "# Request~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <CameraInfo-request>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <CameraInfo-request>))
  "Converts a ROS message object to a list"
  (cl:list 'CameraInfo-request
))
;//! \htmlinclude CameraInfo-response.msg.html

(cl:defclass <CameraInfo-response> (roslisp-msg-protocol:ros-message)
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
   (camera_name
    :reader camera_name
    :initarg :camera_name
    :type cl:string
    :initform "")
   (height
    :reader height
    :initarg :height
    :type cl:integer
    :initform 0)
   (width
    :reader width
    :initarg :width
    :type cl:integer
    :initform 0)
   (distortion_model
    :reader distortion_model
    :initarg :distortion_model
    :type cl:string
    :initform "")
   (D
    :reader D
    :initarg :D
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0))
   (K
    :reader K
    :initarg :K
    :type (cl:vector cl:float)
   :initform (cl:make-array 9 :element-type 'cl:float :initial-element 0.0))
   (T_cam_body
    :reader T_cam_body
    :initarg :T_cam_body
    :type geometry_msgs-msg:Transform
    :initform (cl:make-instance 'geometry_msgs-msg:Transform)))
)

(cl:defclass CameraInfo-response (<CameraInfo-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <CameraInfo-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'CameraInfo-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name sensor-srv:<CameraInfo-response> is deprecated: use sensor-srv:CameraInfo-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <CameraInfo-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader sensor-srv:success-val is deprecated.  Use sensor-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <CameraInfo-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader sensor-srv:message-val is deprecated.  Use sensor-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'camera_name-val :lambda-list '(m))
(cl:defmethod camera_name-val ((m <CameraInfo-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader sensor-srv:camera_name-val is deprecated.  Use sensor-srv:camera_name instead.")
  (camera_name m))

(cl:ensure-generic-function 'height-val :lambda-list '(m))
(cl:defmethod height-val ((m <CameraInfo-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader sensor-srv:height-val is deprecated.  Use sensor-srv:height instead.")
  (height m))

(cl:ensure-generic-function 'width-val :lambda-list '(m))
(cl:defmethod width-val ((m <CameraInfo-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader sensor-srv:width-val is deprecated.  Use sensor-srv:width instead.")
  (width m))

(cl:ensure-generic-function 'distortion_model-val :lambda-list '(m))
(cl:defmethod distortion_model-val ((m <CameraInfo-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader sensor-srv:distortion_model-val is deprecated.  Use sensor-srv:distortion_model instead.")
  (distortion_model m))

(cl:ensure-generic-function 'D-val :lambda-list '(m))
(cl:defmethod D-val ((m <CameraInfo-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader sensor-srv:D-val is deprecated.  Use sensor-srv:D instead.")
  (D m))

(cl:ensure-generic-function 'K-val :lambda-list '(m))
(cl:defmethod K-val ((m <CameraInfo-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader sensor-srv:K-val is deprecated.  Use sensor-srv:K instead.")
  (K m))

(cl:ensure-generic-function 'T_cam_body-val :lambda-list '(m))
(cl:defmethod T_cam_body-val ((m <CameraInfo-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader sensor-srv:T_cam_body-val is deprecated.  Use sensor-srv:T_cam_body instead.")
  (T_cam_body m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <CameraInfo-response>) ostream)
  "Serializes a message object of type '<CameraInfo-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'camera_name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'camera_name))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'height)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'height)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'height)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'height)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'width)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'width)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'width)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'width)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'distortion_model))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'distortion_model))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'D))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-double-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream)))
   (cl:slot-value msg 'D))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-double-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream)))
   (cl:slot-value msg 'K))
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'T_cam_body) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <CameraInfo-response>) istream)
  "Deserializes a message object of type '<CameraInfo-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'camera_name) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'camera_name) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'height)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'height)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'height)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'height)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'width)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'width)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'width)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'width)) (cl:read-byte istream))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'distortion_model) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'distortion_model) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'D) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'D)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-double-float-bits bits))))))
  (cl:setf (cl:slot-value msg 'K) (cl:make-array 9))
  (cl:let ((vals (cl:slot-value msg 'K)))
    (cl:dotimes (i 9)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-double-float-bits bits)))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'T_cam_body) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<CameraInfo-response>)))
  "Returns string type for a service object of type '<CameraInfo-response>"
  "sensor/CameraInfoResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'CameraInfo-response)))
  "Returns string type for a service object of type 'CameraInfo-response"
  "sensor/CameraInfoResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<CameraInfo-response>)))
  "Returns md5sum for a message object of type '<CameraInfo-response>"
  "0f2a9246811145d0564149ffa158c040")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'CameraInfo-response)))
  "Returns md5sum for a message object of type 'CameraInfo-response"
  "0f2a9246811145d0564149ffa158c040")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<CameraInfo-response>)))
  "Returns full string definition for message of type '<CameraInfo-response>"
  (cl:format cl:nil "# Response~%bool success   # 是否成功~%string message # 返回消息~%string camera_name  # 相机名称/ID, [\"CAM_A\", \"CAM_B\", \"CAM_C\", \"CAM_D\"]~%uint32 height  # 图像分辨率~%uint32 width   # 图像分辨率~%string distortion_model  # 失真模型, e.g., \"plumb_bob\", \"radtan\"~%float64[] D  # 失真系数 D (k1, k2, p1, p2, k3, ...)~%# [fx, 0,  cx]~%# [0,  fy, cy]~%# [0,  0,  1 ]~%float64[9] K  # 内参矩阵 K (3x3), 以行主序展开为9个元素的数组~%geometry_msgs/Transform T_cam_body  # 外参: 相机在机器人本体坐标系下的位姿 (T_cam_body: Transform from body frame to camera frame)~%~%================================================================================~%MSG: geometry_msgs/Transform~%# This represents the transform between two coordinate frames in free space.~%~%Vector3 translation~%Quaternion rotation~%~%================================================================================~%MSG: geometry_msgs/Vector3~%# This represents a vector in free space. ~%# It is only meant to represent a direction. Therefore, it does not~%# make sense to apply a translation to it (e.g., when applying a ~%# generic rigid transformation to a Vector3, tf2 will only apply the~%# rotation). If you want your data to be translatable too, use the~%# geometry_msgs/Point message instead.~%~%float64 x~%float64 y~%float64 z~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'CameraInfo-response)))
  "Returns full string definition for message of type 'CameraInfo-response"
  (cl:format cl:nil "# Response~%bool success   # 是否成功~%string message # 返回消息~%string camera_name  # 相机名称/ID, [\"CAM_A\", \"CAM_B\", \"CAM_C\", \"CAM_D\"]~%uint32 height  # 图像分辨率~%uint32 width   # 图像分辨率~%string distortion_model  # 失真模型, e.g., \"plumb_bob\", \"radtan\"~%float64[] D  # 失真系数 D (k1, k2, p1, p2, k3, ...)~%# [fx, 0,  cx]~%# [0,  fy, cy]~%# [0,  0,  1 ]~%float64[9] K  # 内参矩阵 K (3x3), 以行主序展开为9个元素的数组~%geometry_msgs/Transform T_cam_body  # 外参: 相机在机器人本体坐标系下的位姿 (T_cam_body: Transform from body frame to camera frame)~%~%================================================================================~%MSG: geometry_msgs/Transform~%# This represents the transform between two coordinate frames in free space.~%~%Vector3 translation~%Quaternion rotation~%~%================================================================================~%MSG: geometry_msgs/Vector3~%# This represents a vector in free space. ~%# It is only meant to represent a direction. Therefore, it does not~%# make sense to apply a translation to it (e.g., when applying a ~%# generic rigid transformation to a Vector3, tf2 will only apply the~%# rotation). If you want your data to be translatable too, use the~%# geometry_msgs/Point message instead.~%~%float64 x~%float64 y~%float64 z~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <CameraInfo-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     4 (cl:length (cl:slot-value msg 'camera_name))
     4
     4
     4 (cl:length (cl:slot-value msg 'distortion_model))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'D) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 8)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'K) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 8)))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'T_cam_body))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <CameraInfo-response>))
  "Converts a ROS message object to a list"
  (cl:list 'CameraInfo-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':camera_name (camera_name msg))
    (cl:cons ':height (height msg))
    (cl:cons ':width (width msg))
    (cl:cons ':distortion_model (distortion_model msg))
    (cl:cons ':D (D msg))
    (cl:cons ':K (K msg))
    (cl:cons ':T_cam_body (T_cam_body msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'CameraInfo)))
  'CameraInfo-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'CameraInfo)))
  'CameraInfo-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'CameraInfo)))
  "Returns string type for a service object of type '<CameraInfo>"
  "sensor/CameraInfo")