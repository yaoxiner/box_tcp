; Auto-generated. Do not edit!


(cl:in-package upperlimb-srv)


;//! \htmlinclude CartesianPlanningParamsSet-request.msg.html

(cl:defclass <CartesianPlanningParamsSet-request> (roslisp-msg-protocol:ros-message)
  ((arm_type
    :reader arm_type
    :initarg :arm_type
    :type cl:fixnum
    :initform 0)
   (joint_mask
    :reader joint_mask
    :initarg :joint_mask
    :type (cl:vector cl:boolean)
   :initform (cl:make-array 0 :element-type 'cl:boolean :initial-element cl:nil)))
)

(cl:defclass CartesianPlanningParamsSet-request (<CartesianPlanningParamsSet-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <CartesianPlanningParamsSet-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'CartesianPlanningParamsSet-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<CartesianPlanningParamsSet-request> is deprecated: use upperlimb-srv:CartesianPlanningParamsSet-request instead.")))

(cl:ensure-generic-function 'arm_type-val :lambda-list '(m))
(cl:defmethod arm_type-val ((m <CartesianPlanningParamsSet-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:arm_type-val is deprecated.  Use upperlimb-srv:arm_type instead.")
  (arm_type m))

(cl:ensure-generic-function 'joint_mask-val :lambda-list '(m))
(cl:defmethod joint_mask-val ((m <CartesianPlanningParamsSet-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:joint_mask-val is deprecated.  Use upperlimb-srv:joint_mask instead.")
  (joint_mask m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <CartesianPlanningParamsSet-request>) ostream)
  "Serializes a message object of type '<CartesianPlanningParamsSet-request>"
  (cl:let* ((signed (cl:slot-value msg 'arm_type)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'joint_mask))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if ele 1 0)) ostream))
   (cl:slot-value msg 'joint_mask))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <CartesianPlanningParamsSet-request>) istream)
  "Deserializes a message object of type '<CartesianPlanningParamsSet-request>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'arm_type) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'joint_mask) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'joint_mask)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:not (cl:zerop (cl:read-byte istream)))))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<CartesianPlanningParamsSet-request>)))
  "Returns string type for a service object of type '<CartesianPlanningParamsSet-request>"
  "upperlimb/CartesianPlanningParamsSetRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'CartesianPlanningParamsSet-request)))
  "Returns string type for a service object of type 'CartesianPlanningParamsSet-request"
  "upperlimb/CartesianPlanningParamsSetRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<CartesianPlanningParamsSet-request>)))
  "Returns md5sum for a message object of type '<CartesianPlanningParamsSet-request>"
  "640f59bb7076dc0c825f991462aa1694")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'CartesianPlanningParamsSet-request)))
  "Returns md5sum for a message object of type 'CartesianPlanningParamsSet-request"
  "640f59bb7076dc0c825f991462aa1694")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<CartesianPlanningParamsSet-request>)))
  "Returns full string definition for message of type '<CartesianPlanningParamsSet-request>"
  (cl:format cl:nil "int8 arm_type                          # 机器人身体部位。 可以通过8421码进行叠加。参考 ArmTypeEnum.msg~%bool[] joint_mask                      # 指定部位参与笛卡尔空间规划的机器人身体部位关节开关数组. true为参与, false为不参与, 数组长度需要与arm_type对应的关节数量一致~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'CartesianPlanningParamsSet-request)))
  "Returns full string definition for message of type 'CartesianPlanningParamsSet-request"
  (cl:format cl:nil "int8 arm_type                          # 机器人身体部位。 可以通过8421码进行叠加。参考 ArmTypeEnum.msg~%bool[] joint_mask                      # 指定部位参与笛卡尔空间规划的机器人身体部位关节开关数组. true为参与, false为不参与, 数组长度需要与arm_type对应的关节数量一致~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <CartesianPlanningParamsSet-request>))
  (cl:+ 0
     1
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'joint_mask) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 1)))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <CartesianPlanningParamsSet-request>))
  "Converts a ROS message object to a list"
  (cl:list 'CartesianPlanningParamsSet-request
    (cl:cons ':arm_type (arm_type msg))
    (cl:cons ':joint_mask (joint_mask msg))
))
;//! \htmlinclude CartesianPlanningParamsSet-response.msg.html

(cl:defclass <CartesianPlanningParamsSet-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass CartesianPlanningParamsSet-response (<CartesianPlanningParamsSet-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <CartesianPlanningParamsSet-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'CartesianPlanningParamsSet-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<CartesianPlanningParamsSet-response> is deprecated: use upperlimb-srv:CartesianPlanningParamsSet-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <CartesianPlanningParamsSet-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:success-val is deprecated.  Use upperlimb-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <CartesianPlanningParamsSet-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:message-val is deprecated.  Use upperlimb-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <CartesianPlanningParamsSet-response>) ostream)
  "Serializes a message object of type '<CartesianPlanningParamsSet-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <CartesianPlanningParamsSet-response>) istream)
  "Deserializes a message object of type '<CartesianPlanningParamsSet-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<CartesianPlanningParamsSet-response>)))
  "Returns string type for a service object of type '<CartesianPlanningParamsSet-response>"
  "upperlimb/CartesianPlanningParamsSetResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'CartesianPlanningParamsSet-response)))
  "Returns string type for a service object of type 'CartesianPlanningParamsSet-response"
  "upperlimb/CartesianPlanningParamsSetResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<CartesianPlanningParamsSet-response>)))
  "Returns md5sum for a message object of type '<CartesianPlanningParamsSet-response>"
  "640f59bb7076dc0c825f991462aa1694")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'CartesianPlanningParamsSet-response)))
  "Returns md5sum for a message object of type 'CartesianPlanningParamsSet-response"
  "640f59bb7076dc0c825f991462aa1694")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<CartesianPlanningParamsSet-response>)))
  "Returns full string definition for message of type '<CartesianPlanningParamsSet-response>"
  (cl:format cl:nil "bool success~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'CartesianPlanningParamsSet-response)))
  "Returns full string definition for message of type 'CartesianPlanningParamsSet-response"
  (cl:format cl:nil "bool success~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <CartesianPlanningParamsSet-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <CartesianPlanningParamsSet-response>))
  "Converts a ROS message object to a list"
  (cl:list 'CartesianPlanningParamsSet-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'CartesianPlanningParamsSet)))
  'CartesianPlanningParamsSet-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'CartesianPlanningParamsSet)))
  'CartesianPlanningParamsSet-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'CartesianPlanningParamsSet)))
  "Returns string type for a service object of type '<CartesianPlanningParamsSet>"
  "upperlimb/CartesianPlanningParamsSet")