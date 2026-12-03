; Auto-generated. Do not edit!


(cl:in-package hand-srv)


;//! \htmlinclude HandJoint-request.msg.html

(cl:defclass <HandJoint-request> (roslisp-msg-protocol:ros-message)
  ((q
    :reader q
    :initarg :q
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0)))
)

(cl:defclass HandJoint-request (<HandJoint-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <HandJoint-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'HandJoint-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand-srv:<HandJoint-request> is deprecated: use hand-srv:HandJoint-request instead.")))

(cl:ensure-generic-function 'q-val :lambda-list '(m))
(cl:defmethod q-val ((m <HandJoint-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand-srv:q-val is deprecated.  Use hand-srv:q instead.")
  (q m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <HandJoint-request>) ostream)
  "Serializes a message object of type '<HandJoint-request>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'q))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'q))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <HandJoint-request>) istream)
  "Deserializes a message object of type '<HandJoint-request>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'q) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'q)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits))))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<HandJoint-request>)))
  "Returns string type for a service object of type '<HandJoint-request>"
  "hand/HandJointRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'HandJoint-request)))
  "Returns string type for a service object of type 'HandJoint-request"
  "hand/HandJointRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<HandJoint-request>)))
  "Returns md5sum for a message object of type '<HandJoint-request>"
  "d6116c7998e307d9561f60a2bb5e512b")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'HandJoint-request)))
  "Returns md5sum for a message object of type 'HandJoint-request"
  "d6116c7998e307d9561f60a2bb5e512b")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<HandJoint-request>)))
  "Returns full string definition for message of type '<HandJoint-request>"
  (cl:format cl:nil "float32[] q    # 关节数组;     [拇指弯曲,拇指摆动,食指弯曲,中指弯曲,无名指弯曲,小指弯曲] 单位:弧度 当使用双手~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'HandJoint-request)))
  "Returns full string definition for message of type 'HandJoint-request"
  (cl:format cl:nil "float32[] q    # 关节数组;     [拇指弯曲,拇指摆动,食指弯曲,中指弯曲,无名指弯曲,小指弯曲] 单位:弧度 当使用双手~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <HandJoint-request>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'q) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <HandJoint-request>))
  "Converts a ROS message object to a list"
  (cl:list 'HandJoint-request
    (cl:cons ':q (q msg))
))
;//! \htmlinclude HandJoint-response.msg.html

(cl:defclass <HandJoint-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass HandJoint-response (<HandJoint-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <HandJoint-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'HandJoint-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand-srv:<HandJoint-response> is deprecated: use hand-srv:HandJoint-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <HandJoint-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand-srv:success-val is deprecated.  Use hand-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <HandJoint-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand-srv:message-val is deprecated.  Use hand-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <HandJoint-response>) ostream)
  "Serializes a message object of type '<HandJoint-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <HandJoint-response>) istream)
  "Deserializes a message object of type '<HandJoint-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<HandJoint-response>)))
  "Returns string type for a service object of type '<HandJoint-response>"
  "hand/HandJointResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'HandJoint-response)))
  "Returns string type for a service object of type 'HandJoint-response"
  "hand/HandJointResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<HandJoint-response>)))
  "Returns md5sum for a message object of type '<HandJoint-response>"
  "d6116c7998e307d9561f60a2bb5e512b")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'HandJoint-response)))
  "Returns md5sum for a message object of type 'HandJoint-response"
  "d6116c7998e307d9561f60a2bb5e512b")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<HandJoint-response>)))
  "Returns full string definition for message of type '<HandJoint-response>"
  (cl:format cl:nil "bool success   # indicate successful run of triggered service~%string message # informational~%~%~%~%~%~%~%~%~%~%~%~%~%~%# -----------------------------------------------------------------~%# 手掌关节角度限位,如果发送超过关节角度限位的数据会被限制到限位内,并进行提示~%# -----------------------------------------------------------------~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'HandJoint-response)))
  "Returns full string definition for message of type 'HandJoint-response"
  (cl:format cl:nil "bool success   # indicate successful run of triggered service~%string message # informational~%~%~%~%~%~%~%~%~%~%~%~%~%~%# -----------------------------------------------------------------~%# 手掌关节角度限位,如果发送超过关节角度限位的数据会被限制到限位内,并进行提示~%# -----------------------------------------------------------------~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <HandJoint-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <HandJoint-response>))
  "Converts a ROS message object to a list"
  (cl:list 'HandJoint-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'HandJoint)))
  'HandJoint-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'HandJoint)))
  'HandJoint-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'HandJoint)))
  "Returns string type for a service object of type '<HandJoint>"
  "hand/HandJoint")