; Auto-generated. Do not edit!


(cl:in-package manipulation-srv)


;//! \htmlinclude GetScenePose-request.msg.html

(cl:defclass <GetScenePose-request> (roslisp-msg-protocol:ros-message)
  ((scene_id
    :reader scene_id
    :initarg :scene_id
    :type cl:fixnum
    :initform 0))
)

(cl:defclass GetScenePose-request (<GetScenePose-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <GetScenePose-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'GetScenePose-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-srv:<GetScenePose-request> is deprecated: use manipulation-srv:GetScenePose-request instead.")))

(cl:ensure-generic-function 'scene_id-val :lambda-list '(m))
(cl:defmethod scene_id-val ((m <GetScenePose-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:scene_id-val is deprecated.  Use manipulation-srv:scene_id instead.")
  (scene_id m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <GetScenePose-request>) ostream)
  "Serializes a message object of type '<GetScenePose-request>"
  (cl:let* ((signed (cl:slot-value msg 'scene_id)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 65536) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <GetScenePose-request>) istream)
  "Deserializes a message object of type '<GetScenePose-request>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'scene_id) (cl:if (cl:< unsigned 32768) unsigned (cl:- unsigned 65536))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<GetScenePose-request>)))
  "Returns string type for a service object of type '<GetScenePose-request>"
  "manipulation/GetScenePoseRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetScenePose-request)))
  "Returns string type for a service object of type 'GetScenePose-request"
  "manipulation/GetScenePoseRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<GetScenePose-request>)))
  "Returns md5sum for a message object of type '<GetScenePose-request>"
  "aee211f28cd13321c7ad1ed9423cc369")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'GetScenePose-request)))
  "Returns md5sum for a message object of type 'GetScenePose-request"
  "aee211f28cd13321c7ad1ed9423cc369")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<GetScenePose-request>)))
  "Returns full string definition for message of type '<GetScenePose-request>"
  (cl:format cl:nil "# Request~%int16 scene_id  # 场景ID~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'GetScenePose-request)))
  "Returns full string definition for message of type 'GetScenePose-request"
  (cl:format cl:nil "# Request~%int16 scene_id  # 场景ID~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <GetScenePose-request>))
  (cl:+ 0
     2
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <GetScenePose-request>))
  "Converts a ROS message object to a list"
  (cl:list 'GetScenePose-request
    (cl:cons ':scene_id (scene_id msg))
))
;//! \htmlinclude GetScenePose-response.msg.html

(cl:defclass <GetScenePose-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type (cl:vector cl:boolean)
   :initform (cl:make-array 0 :element-type 'cl:boolean :initial-element cl:nil))
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform "")
   (which_scene
    :reader which_scene
    :initarg :which_scene
    :type cl:string
    :initform "")
   (scene_poses
    :reader scene_poses
    :initarg :scene_poses
    :type (cl:vector geometry_msgs-msg:Pose)
   :initform (cl:make-array 0 :element-type 'geometry_msgs-msg:Pose :initial-element (cl:make-instance 'geometry_msgs-msg:Pose))))
)

(cl:defclass GetScenePose-response (<GetScenePose-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <GetScenePose-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'GetScenePose-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-srv:<GetScenePose-response> is deprecated: use manipulation-srv:GetScenePose-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <GetScenePose-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:success-val is deprecated.  Use manipulation-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <GetScenePose-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:message-val is deprecated.  Use manipulation-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'which_scene-val :lambda-list '(m))
(cl:defmethod which_scene-val ((m <GetScenePose-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:which_scene-val is deprecated.  Use manipulation-srv:which_scene instead.")
  (which_scene m))

(cl:ensure-generic-function 'scene_poses-val :lambda-list '(m))
(cl:defmethod scene_poses-val ((m <GetScenePose-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:scene_poses-val is deprecated.  Use manipulation-srv:scene_poses instead.")
  (scene_poses m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <GetScenePose-response>) ostream)
  "Serializes a message object of type '<GetScenePose-response>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'success))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if ele 1 0)) ostream))
   (cl:slot-value msg 'success))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'which_scene))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'which_scene))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'scene_poses))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'scene_poses))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <GetScenePose-response>) istream)
  "Deserializes a message object of type '<GetScenePose-response>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'success) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'success)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:not (cl:zerop (cl:read-byte istream)))))))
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
      (cl:setf (cl:slot-value msg 'which_scene) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'which_scene) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'scene_poses) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'scene_poses)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'geometry_msgs-msg:Pose))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<GetScenePose-response>)))
  "Returns string type for a service object of type '<GetScenePose-response>"
  "manipulation/GetScenePoseResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetScenePose-response)))
  "Returns string type for a service object of type 'GetScenePose-response"
  "manipulation/GetScenePoseResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<GetScenePose-response>)))
  "Returns md5sum for a message object of type '<GetScenePose-response>"
  "aee211f28cd13321c7ad1ed9423cc369")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'GetScenePose-response)))
  "Returns md5sum for a message object of type 'GetScenePose-response"
  "aee211f28cd13321c7ad1ed9423cc369")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<GetScenePose-response>)))
  "Returns full string definition for message of type '<GetScenePose-response>"
  (cl:format cl:nil "# Response~%bool[] success  # 是否成功~%string message  # 反馈信息~%string which_scene  # 场景名称~%geometry_msgs/Pose[] scene_poses  # 场景位姿~%~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'GetScenePose-response)))
  "Returns full string definition for message of type 'GetScenePose-response"
  (cl:format cl:nil "# Response~%bool[] success  # 是否成功~%string message  # 反馈信息~%string which_scene  # 场景名称~%geometry_msgs/Pose[] scene_poses  # 场景位姿~%~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <GetScenePose-response>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'success) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 1)))
     4 (cl:length (cl:slot-value msg 'message))
     4 (cl:length (cl:slot-value msg 'which_scene))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'scene_poses) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <GetScenePose-response>))
  "Converts a ROS message object to a list"
  (cl:list 'GetScenePose-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':which_scene (which_scene msg))
    (cl:cons ':scene_poses (scene_poses msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'GetScenePose)))
  'GetScenePose-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'GetScenePose)))
  'GetScenePose-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetScenePose)))
  "Returns string type for a service object of type '<GetScenePose>"
  "manipulation/GetScenePose")