; Auto-generated. Do not edit!


(cl:in-package map_server_msgs-srv)


;//! \htmlinclude GetCurMapInfo-request.msg.html

(cl:defclass <GetCurMapInfo-request> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass GetCurMapInfo-request (<GetCurMapInfo-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <GetCurMapInfo-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'GetCurMapInfo-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name map_server_msgs-srv:<GetCurMapInfo-request> is deprecated: use map_server_msgs-srv:GetCurMapInfo-request instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <GetCurMapInfo-request>) ostream)
  "Serializes a message object of type '<GetCurMapInfo-request>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <GetCurMapInfo-request>) istream)
  "Deserializes a message object of type '<GetCurMapInfo-request>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<GetCurMapInfo-request>)))
  "Returns string type for a service object of type '<GetCurMapInfo-request>"
  "map_server_msgs/GetCurMapInfoRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetCurMapInfo-request)))
  "Returns string type for a service object of type 'GetCurMapInfo-request"
  "map_server_msgs/GetCurMapInfoRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<GetCurMapInfo-request>)))
  "Returns md5sum for a message object of type '<GetCurMapInfo-request>"
  "d00dc8340401c4b515c716e92417f277")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'GetCurMapInfo-request)))
  "Returns md5sum for a message object of type 'GetCurMapInfo-request"
  "d00dc8340401c4b515c716e92417f277")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<GetCurMapInfo-request>)))
  "Returns full string definition for message of type '<GetCurMapInfo-request>"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'GetCurMapInfo-request)))
  "Returns full string definition for message of type 'GetCurMapInfo-request"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <GetCurMapInfo-request>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <GetCurMapInfo-request>))
  "Converts a ROS message object to a list"
  (cl:list 'GetCurMapInfo-request
))
;//! \htmlinclude GetCurMapInfo-response.msg.html

(cl:defclass <GetCurMapInfo-response> (roslisp-msg-protocol:ros-message)
  ((code
    :reader code
    :initarg :code
    :type cl:integer
    :initform 0)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform "")
   (map_info
    :reader map_info
    :initarg :map_info
    :type map_server_msgs-msg:MapInfo
    :initform (cl:make-instance 'map_server_msgs-msg:MapInfo)))
)

(cl:defclass GetCurMapInfo-response (<GetCurMapInfo-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <GetCurMapInfo-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'GetCurMapInfo-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name map_server_msgs-srv:<GetCurMapInfo-response> is deprecated: use map_server_msgs-srv:GetCurMapInfo-response instead.")))

(cl:ensure-generic-function 'code-val :lambda-list '(m))
(cl:defmethod code-val ((m <GetCurMapInfo-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader map_server_msgs-srv:code-val is deprecated.  Use map_server_msgs-srv:code instead.")
  (code m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <GetCurMapInfo-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader map_server_msgs-srv:message-val is deprecated.  Use map_server_msgs-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'map_info-val :lambda-list '(m))
(cl:defmethod map_info-val ((m <GetCurMapInfo-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader map_server_msgs-srv:map_info-val is deprecated.  Use map_server_msgs-srv:map_info instead.")
  (map_info m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <GetCurMapInfo-response>) ostream)
  "Serializes a message object of type '<GetCurMapInfo-response>"
  (cl:let* ((signed (cl:slot-value msg 'code)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'map_info) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <GetCurMapInfo-response>) istream)
  "Deserializes a message object of type '<GetCurMapInfo-response>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'code) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'map_info) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<GetCurMapInfo-response>)))
  "Returns string type for a service object of type '<GetCurMapInfo-response>"
  "map_server_msgs/GetCurMapInfoResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetCurMapInfo-response)))
  "Returns string type for a service object of type 'GetCurMapInfo-response"
  "map_server_msgs/GetCurMapInfoResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<GetCurMapInfo-response>)))
  "Returns md5sum for a message object of type '<GetCurMapInfo-response>"
  "d00dc8340401c4b515c716e92417f277")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'GetCurMapInfo-response)))
  "Returns md5sum for a message object of type 'GetCurMapInfo-response"
  "d00dc8340401c4b515c716e92417f277")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<GetCurMapInfo-response>)))
  "Returns full string definition for message of type '<GetCurMapInfo-response>"
  (cl:format cl:nil "int32 code~%string message~%MapInfo map_info~%~%================================================================================~%MSG: map_server_msgs/MapInfo~%string map_name          ~%nav_msgs/MapMetaData map_metadata~%================================================================================~%MSG: nav_msgs/MapMetaData~%# This hold basic information about the characterists of the OccupancyGrid~%~%# The time at which the map was loaded~%time map_load_time~%# The map resolution [m/cell]~%float32 resolution~%# Map width [cells]~%uint32 width~%# Map height [cells]~%uint32 height~%# The origin of the map [m, m, rad].  This is the real-world pose of the~%# cell (0,0) in the map.~%geometry_msgs/Pose origin~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'GetCurMapInfo-response)))
  "Returns full string definition for message of type 'GetCurMapInfo-response"
  (cl:format cl:nil "int32 code~%string message~%MapInfo map_info~%~%================================================================================~%MSG: map_server_msgs/MapInfo~%string map_name          ~%nav_msgs/MapMetaData map_metadata~%================================================================================~%MSG: nav_msgs/MapMetaData~%# This hold basic information about the characterists of the OccupancyGrid~%~%# The time at which the map was loaded~%time map_load_time~%# The map resolution [m/cell]~%float32 resolution~%# Map width [cells]~%uint32 width~%# Map height [cells]~%uint32 height~%# The origin of the map [m, m, rad].  This is the real-world pose of the~%# cell (0,0) in the map.~%geometry_msgs/Pose origin~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <GetCurMapInfo-response>))
  (cl:+ 0
     4
     4 (cl:length (cl:slot-value msg 'message))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'map_info))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <GetCurMapInfo-response>))
  "Converts a ROS message object to a list"
  (cl:list 'GetCurMapInfo-response
    (cl:cons ':code (code msg))
    (cl:cons ':message (message msg))
    (cl:cons ':map_info (map_info msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'GetCurMapInfo)))
  'GetCurMapInfo-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'GetCurMapInfo)))
  'GetCurMapInfo-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetCurMapInfo)))
  "Returns string type for a service object of type '<GetCurMapInfo>"
  "map_server_msgs/GetCurMapInfo")