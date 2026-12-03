; Auto-generated. Do not edit!


(cl:in-package navigation-msg)


;//! \htmlinclude Translation.msg.html

(cl:defclass <Translation> (roslisp-msg-protocol:ros-message)
  ((enable
    :reader enable
    :initarg :enable
    :type cl:boolean
    :initform cl:nil)
   (heading
    :reader heading
    :initarg :heading
    :type cl:float
    :initform 0.0))
)

(cl:defclass Translation (<Translation>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Translation>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Translation)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name navigation-msg:<Translation> is deprecated: use navigation-msg:Translation instead.")))

(cl:ensure-generic-function 'enable-val :lambda-list '(m))
(cl:defmethod enable-val ((m <Translation>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:enable-val is deprecated.  Use navigation-msg:enable instead.")
  (enable m))

(cl:ensure-generic-function 'heading-val :lambda-list '(m))
(cl:defmethod heading-val ((m <Translation>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:heading-val is deprecated.  Use navigation-msg:heading instead.")
  (heading m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Translation>) ostream)
  "Serializes a message object of type '<Translation>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'enable) 1 0)) ostream)
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'heading))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Translation>) istream)
  "Deserializes a message object of type '<Translation>"
    (cl:setf (cl:slot-value msg 'enable) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'heading) (roslisp-utils:decode-double-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Translation>)))
  "Returns string type for a message object of type '<Translation>"
  "navigation/Translation")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Translation)))
  "Returns string type for a message object of type 'Translation"
  "navigation/Translation")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Translation>)))
  "Returns md5sum for a message object of type '<Translation>"
  "5f228a350198822f2ab821517ce3bbb4")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Translation)))
  "Returns md5sum for a message object of type 'Translation"
  "5f228a350198822f2ab821517ce3bbb4")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Translation>)))
  "Returns full string definition for message of type '<Translation>"
  (cl:format cl:nil "#Translation.msg~%~%bool enable       # 是否启用~%float64 heading   # 平移航向~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Translation)))
  "Returns full string definition for message of type 'Translation"
  (cl:format cl:nil "#Translation.msg~%~%bool enable       # 是否启用~%float64 heading   # 平移航向~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Translation>))
  (cl:+ 0
     1
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Translation>))
  "Converts a ROS message object to a list"
  (cl:list 'Translation
    (cl:cons ':enable (enable msg))
    (cl:cons ':heading (heading msg))
))
