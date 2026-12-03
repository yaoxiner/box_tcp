; Auto-generated. Do not edit!


(cl:in-package upperlimb-msg)


;//! \htmlinclude PayLoad.msg.html

(cl:defclass <PayLoad> (roslisp-msg-protocol:ros-message)
  ((mass
    :reader mass
    :initarg :mass
    :type cl:float
    :initform 0.0)
   (cog
    :reader cog
    :initarg :cog
    :type geometry_msgs-msg:Point
    :initform (cl:make-instance 'geometry_msgs-msg:Point)))
)

(cl:defclass PayLoad (<PayLoad>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <PayLoad>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'PayLoad)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-msg:<PayLoad> is deprecated: use upperlimb-msg:PayLoad instead.")))

(cl:ensure-generic-function 'mass-val :lambda-list '(m))
(cl:defmethod mass-val ((m <PayLoad>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:mass-val is deprecated.  Use upperlimb-msg:mass instead.")
  (mass m))

(cl:ensure-generic-function 'cog-val :lambda-list '(m))
(cl:defmethod cog-val ((m <PayLoad>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:cog-val is deprecated.  Use upperlimb-msg:cog instead.")
  (cog m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <PayLoad>) ostream)
  "Serializes a message object of type '<PayLoad>"
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'mass))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'cog) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <PayLoad>) istream)
  "Deserializes a message object of type '<PayLoad>"
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'mass) (roslisp-utils:decode-double-float-bits bits)))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'cog) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<PayLoad>)))
  "Returns string type for a message object of type '<PayLoad>"
  "upperlimb/PayLoad")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PayLoad)))
  "Returns string type for a message object of type 'PayLoad"
  "upperlimb/PayLoad")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<PayLoad>)))
  "Returns md5sum for a message object of type '<PayLoad>"
  "fde12f64b501c7056ce44267651223db")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'PayLoad)))
  "Returns md5sum for a message object of type 'PayLoad"
  "fde12f64b501c7056ce44267651223db")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<PayLoad>)))
  "Returns full string definition for message of type '<PayLoad>"
  (cl:format cl:nil "float64 mass              # 负载质量  unit:kg~%geometry_msgs/Point cog   # 负载质心位置（x,y,z）（末端坐标系为参考） unit:m~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'PayLoad)))
  "Returns full string definition for message of type 'PayLoad"
  (cl:format cl:nil "float64 mass              # 负载质量  unit:kg~%geometry_msgs/Point cog   # 负载质心位置（x,y,z）（末端坐标系为参考） unit:m~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <PayLoad>))
  (cl:+ 0
     8
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'cog))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <PayLoad>))
  "Converts a ROS message object to a list"
  (cl:list 'PayLoad
    (cl:cons ':mass (mass msg))
    (cl:cons ':cog (cog msg))
))
