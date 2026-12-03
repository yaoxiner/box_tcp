; Auto-generated. Do not edit!


(cl:in-package navigation_dbg-msg)


;//! \htmlinclude StateStamped.msg.html

(cl:defclass <StateStamped> (roslisp-msg-protocol:ros-message)
  ((state
    :reader state
    :initarg :state
    :type navigation_dbg-msg:State
    :initform (cl:make-instance 'navigation_dbg-msg:State))
   (t
    :reader t
    :initarg :t
    :type cl:float
    :initform 0.0))
)

(cl:defclass StateStamped (<StateStamped>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <StateStamped>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'StateStamped)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name navigation_dbg-msg:<StateStamped> is deprecated: use navigation_dbg-msg:StateStamped instead.")))

(cl:ensure-generic-function 'state-val :lambda-list '(m))
(cl:defmethod state-val ((m <StateStamped>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:state-val is deprecated.  Use navigation_dbg-msg:state instead.")
  (state m))

(cl:ensure-generic-function 't-val :lambda-list '(m))
(cl:defmethod t-val ((m <StateStamped>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:t-val is deprecated.  Use navigation_dbg-msg:t instead.")
  (t m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <StateStamped>) ostream)
  "Serializes a message object of type '<StateStamped>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'state) ostream)
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 't))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <StateStamped>) istream)
  "Deserializes a message object of type '<StateStamped>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'state) istream)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 't) (roslisp-utils:decode-double-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<StateStamped>)))
  "Returns string type for a message object of type '<StateStamped>"
  "navigation_dbg/StateStamped")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'StateStamped)))
  "Returns string type for a message object of type 'StateStamped"
  "navigation_dbg/StateStamped")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<StateStamped>)))
  "Returns md5sum for a message object of type '<StateStamped>"
  "df6a578084deb366bd08ab65ed9517a6")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'StateStamped)))
  "Returns md5sum for a message object of type 'StateStamped"
  "df6a578084deb366bd08ab65ed9517a6")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<StateStamped>)))
  "Returns full string definition for message of type '<StateStamped>"
  (cl:format cl:nil "# StateStamped.msg~%~%State state~%float64 t~%================================================================================~%MSG: navigation_dbg/State~%# State.msg~%~%float64 x~%float64 y~%float64 phi~%float64 u~%float64 v~%float64 r~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'StateStamped)))
  "Returns full string definition for message of type 'StateStamped"
  (cl:format cl:nil "# StateStamped.msg~%~%State state~%float64 t~%================================================================================~%MSG: navigation_dbg/State~%# State.msg~%~%float64 x~%float64 y~%float64 phi~%float64 u~%float64 v~%float64 r~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <StateStamped>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'state))
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <StateStamped>))
  "Converts a ROS message object to a list"
  (cl:list 'StateStamped
    (cl:cons ':state (state msg))
    (cl:cons ':t (t msg))
))
