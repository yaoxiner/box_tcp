; Auto-generated. Do not edit!


(cl:in-package navigation-msg)


;//! \htmlinclude LocalMapData.msg.html

(cl:defclass <LocalMapData> (roslisp-msg-protocol:ros-message)
  ((occupancy
    :reader occupancy
    :initarg :occupancy
    :type cl:boolean
    :initform cl:nil)
   (semantic
    :reader semantic
    :initarg :semantic
    :type cl:fixnum
    :initform 0)
   (dynamic
    :reader dynamic
    :initarg :dynamic
    :type cl:boolean
    :initform cl:nil)
   (speed
    :reader speed
    :initarg :speed
    :type cl:float
    :initform 0.0)
   (direction
    :reader direction
    :initarg :direction
    :type cl:float
    :initform 0.0))
)

(cl:defclass LocalMapData (<LocalMapData>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LocalMapData>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LocalMapData)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name navigation-msg:<LocalMapData> is deprecated: use navigation-msg:LocalMapData instead.")))

(cl:ensure-generic-function 'occupancy-val :lambda-list '(m))
(cl:defmethod occupancy-val ((m <LocalMapData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:occupancy-val is deprecated.  Use navigation-msg:occupancy instead.")
  (occupancy m))

(cl:ensure-generic-function 'semantic-val :lambda-list '(m))
(cl:defmethod semantic-val ((m <LocalMapData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:semantic-val is deprecated.  Use navigation-msg:semantic instead.")
  (semantic m))

(cl:ensure-generic-function 'dynamic-val :lambda-list '(m))
(cl:defmethod dynamic-val ((m <LocalMapData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:dynamic-val is deprecated.  Use navigation-msg:dynamic instead.")
  (dynamic m))

(cl:ensure-generic-function 'speed-val :lambda-list '(m))
(cl:defmethod speed-val ((m <LocalMapData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:speed-val is deprecated.  Use navigation-msg:speed instead.")
  (speed m))

(cl:ensure-generic-function 'direction-val :lambda-list '(m))
(cl:defmethod direction-val ((m <LocalMapData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:direction-val is deprecated.  Use navigation-msg:direction instead.")
  (direction m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LocalMapData>) ostream)
  "Serializes a message object of type '<LocalMapData>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'occupancy) 1 0)) ostream)
  (cl:let* ((signed (cl:slot-value msg 'semantic)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'dynamic) 1 0)) ostream)
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'speed))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'direction))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LocalMapData>) istream)
  "Deserializes a message object of type '<LocalMapData>"
    (cl:setf (cl:slot-value msg 'occupancy) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'semantic) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:setf (cl:slot-value msg 'dynamic) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'speed) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'direction) (roslisp-utils:decode-double-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LocalMapData>)))
  "Returns string type for a message object of type '<LocalMapData>"
  "navigation/LocalMapData")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LocalMapData)))
  "Returns string type for a message object of type 'LocalMapData"
  "navigation/LocalMapData")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LocalMapData>)))
  "Returns md5sum for a message object of type '<LocalMapData>"
  "fe3bd89d39d4b3a87d34b221dc809de9")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LocalMapData)))
  "Returns md5sum for a message object of type 'LocalMapData"
  "fe3bd89d39d4b3a87d34b221dc809de9")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LocalMapData>)))
  "Returns full string definition for message of type '<LocalMapData>"
  (cl:format cl:nil "# LocalMapData.msg~%~%bool occupancy      # 是否占用~%int8 semantic       # 语义~%bool dynamic        # 是否是动态~%float64 speed       # 移动速度 m/s~%float64 direction   # 移动方向 [-pi, pi]~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LocalMapData)))
  "Returns full string definition for message of type 'LocalMapData"
  (cl:format cl:nil "# LocalMapData.msg~%~%bool occupancy      # 是否占用~%int8 semantic       # 语义~%bool dynamic        # 是否是动态~%float64 speed       # 移动速度 m/s~%float64 direction   # 移动方向 [-pi, pi]~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LocalMapData>))
  (cl:+ 0
     1
     1
     1
     8
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LocalMapData>))
  "Converts a ROS message object to a list"
  (cl:list 'LocalMapData
    (cl:cons ':occupancy (occupancy msg))
    (cl:cons ':semantic (semantic msg))
    (cl:cons ':dynamic (dynamic msg))
    (cl:cons ':speed (speed msg))
    (cl:cons ':direction (direction msg))
))
