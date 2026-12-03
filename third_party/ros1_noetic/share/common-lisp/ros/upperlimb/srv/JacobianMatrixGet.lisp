; Auto-generated. Do not edit!


(cl:in-package upperlimb-srv)


;//! \htmlinclude JacobianMatrixGet-request.msg.html

(cl:defclass <JacobianMatrixGet-request> (roslisp-msg-protocol:ros-message)
  ((arm_type
    :reader arm_type
    :initarg :arm_type
    :type cl:fixnum
    :initform 0))
)

(cl:defclass JacobianMatrixGet-request (<JacobianMatrixGet-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <JacobianMatrixGet-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'JacobianMatrixGet-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<JacobianMatrixGet-request> is deprecated: use upperlimb-srv:JacobianMatrixGet-request instead.")))

(cl:ensure-generic-function 'arm_type-val :lambda-list '(m))
(cl:defmethod arm_type-val ((m <JacobianMatrixGet-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:arm_type-val is deprecated.  Use upperlimb-srv:arm_type instead.")
  (arm_type m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <JacobianMatrixGet-request>) ostream)
  "Serializes a message object of type '<JacobianMatrixGet-request>"
  (cl:let* ((signed (cl:slot-value msg 'arm_type)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <JacobianMatrixGet-request>) istream)
  "Deserializes a message object of type '<JacobianMatrixGet-request>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'arm_type) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<JacobianMatrixGet-request>)))
  "Returns string type for a service object of type '<JacobianMatrixGet-request>"
  "upperlimb/JacobianMatrixGetRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'JacobianMatrixGet-request)))
  "Returns string type for a service object of type 'JacobianMatrixGet-request"
  "upperlimb/JacobianMatrixGetRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<JacobianMatrixGet-request>)))
  "Returns md5sum for a message object of type '<JacobianMatrixGet-request>"
  "151936197d1e69c9ac38b858781597a6")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'JacobianMatrixGet-request)))
  "Returns md5sum for a message object of type 'JacobianMatrixGet-request"
  "151936197d1e69c9ac38b858781597a6")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<JacobianMatrixGet-request>)))
  "Returns full string definition for message of type '<JacobianMatrixGet-request>"
  (cl:format cl:nil "int8 arm_type                               # 需要获取雅可比矩阵的机器人身体部位。参考 ArmTypeEnum.msg，通常为左臂或右臂~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'JacobianMatrixGet-request)))
  "Returns full string definition for message of type 'JacobianMatrixGet-request"
  (cl:format cl:nil "int8 arm_type                               # 需要获取雅可比矩阵的机器人身体部位。参考 ArmTypeEnum.msg，通常为左臂或右臂~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <JacobianMatrixGet-request>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <JacobianMatrixGet-request>))
  "Converts a ROS message object to a list"
  (cl:list 'JacobianMatrixGet-request
    (cl:cons ':arm_type (arm_type msg))
))
;//! \htmlinclude JacobianMatrixGet-response.msg.html

(cl:defclass <JacobianMatrixGet-response> (roslisp-msg-protocol:ros-message)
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
   (jacobian_matrix
    :reader jacobian_matrix
    :initarg :jacobian_matrix
    :type (cl:vector std_msgs-msg:Float64MultiArray)
   :initform (cl:make-array 2 :element-type 'std_msgs-msg:Float64MultiArray :initial-element (cl:make-instance 'std_msgs-msg:Float64MultiArray))))
)

(cl:defclass JacobianMatrixGet-response (<JacobianMatrixGet-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <JacobianMatrixGet-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'JacobianMatrixGet-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<JacobianMatrixGet-response> is deprecated: use upperlimb-srv:JacobianMatrixGet-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <JacobianMatrixGet-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:success-val is deprecated.  Use upperlimb-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <JacobianMatrixGet-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:message-val is deprecated.  Use upperlimb-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'jacobian_matrix-val :lambda-list '(m))
(cl:defmethod jacobian_matrix-val ((m <JacobianMatrixGet-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:jacobian_matrix-val is deprecated.  Use upperlimb-srv:jacobian_matrix instead.")
  (jacobian_matrix m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <JacobianMatrixGet-response>) ostream)
  "Serializes a message object of type '<JacobianMatrixGet-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'jacobian_matrix))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <JacobianMatrixGet-response>) istream)
  "Deserializes a message object of type '<JacobianMatrixGet-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (cl:setf (cl:slot-value msg 'jacobian_matrix) (cl:make-array 2))
  (cl:let ((vals (cl:slot-value msg 'jacobian_matrix)))
    (cl:dotimes (i 2)
    (cl:setf (cl:aref vals i) (cl:make-instance 'std_msgs-msg:Float64MultiArray))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<JacobianMatrixGet-response>)))
  "Returns string type for a service object of type '<JacobianMatrixGet-response>"
  "upperlimb/JacobianMatrixGetResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'JacobianMatrixGet-response)))
  "Returns string type for a service object of type 'JacobianMatrixGet-response"
  "upperlimb/JacobianMatrixGetResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<JacobianMatrixGet-response>)))
  "Returns md5sum for a message object of type '<JacobianMatrixGet-response>"
  "151936197d1e69c9ac38b858781597a6")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'JacobianMatrixGet-response)))
  "Returns md5sum for a message object of type 'JacobianMatrixGet-response"
  "151936197d1e69c9ac38b858781597a6")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<JacobianMatrixGet-response>)))
  "Returns full string definition for message of type '<JacobianMatrixGet-response>"
  (cl:format cl:nil "bool success~%string message~%std_msgs/Float64MultiArray[2] jacobian_matrix  # 指定身体部位对应的雅可比矩阵数据,0对应左臂, 1对应右臂~%~%~%================================================================================~%MSG: std_msgs/Float64MultiArray~%# Please look at the MultiArrayLayout message definition for~%# documentation on all multiarrays.~%~%MultiArrayLayout  layout        # specification of data layout~%float64[]         data          # array of data~%~%~%================================================================================~%MSG: std_msgs/MultiArrayLayout~%# The multiarray declares a generic multi-dimensional array of a~%# particular data type.  Dimensions are ordered from outer most~%# to inner most.~%~%MultiArrayDimension[] dim # Array of dimension properties~%uint32 data_offset        # padding elements at front of data~%~%# Accessors should ALWAYS be written in terms of dimension stride~%# and specified outer-most dimension first.~%# ~%# multiarray(i,j,k) = data[data_offset + dim_stride[1]*i + dim_stride[2]*j + k]~%#~%# A standard, 3-channel 640x480 image with interleaved color channels~%# would be specified as:~%#~%# dim[0].label  = \"height\"~%# dim[0].size   = 480~%# dim[0].stride = 3*640*480 = 921600  (note dim[0] stride is just size of image)~%# dim[1].label  = \"width\"~%# dim[1].size   = 640~%# dim[1].stride = 3*640 = 1920~%# dim[2].label  = \"channel\"~%# dim[2].size   = 3~%# dim[2].stride = 3~%#~%# multiarray(i,j,k) refers to the ith row, jth column, and kth channel.~%~%================================================================================~%MSG: std_msgs/MultiArrayDimension~%string label   # label of given dimension~%uint32 size    # size of given dimension (in type units)~%uint32 stride  # stride of given dimension~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'JacobianMatrixGet-response)))
  "Returns full string definition for message of type 'JacobianMatrixGet-response"
  (cl:format cl:nil "bool success~%string message~%std_msgs/Float64MultiArray[2] jacobian_matrix  # 指定身体部位对应的雅可比矩阵数据,0对应左臂, 1对应右臂~%~%~%================================================================================~%MSG: std_msgs/Float64MultiArray~%# Please look at the MultiArrayLayout message definition for~%# documentation on all multiarrays.~%~%MultiArrayLayout  layout        # specification of data layout~%float64[]         data          # array of data~%~%~%================================================================================~%MSG: std_msgs/MultiArrayLayout~%# The multiarray declares a generic multi-dimensional array of a~%# particular data type.  Dimensions are ordered from outer most~%# to inner most.~%~%MultiArrayDimension[] dim # Array of dimension properties~%uint32 data_offset        # padding elements at front of data~%~%# Accessors should ALWAYS be written in terms of dimension stride~%# and specified outer-most dimension first.~%# ~%# multiarray(i,j,k) = data[data_offset + dim_stride[1]*i + dim_stride[2]*j + k]~%#~%# A standard, 3-channel 640x480 image with interleaved color channels~%# would be specified as:~%#~%# dim[0].label  = \"height\"~%# dim[0].size   = 480~%# dim[0].stride = 3*640*480 = 921600  (note dim[0] stride is just size of image)~%# dim[1].label  = \"width\"~%# dim[1].size   = 640~%# dim[1].stride = 3*640 = 1920~%# dim[2].label  = \"channel\"~%# dim[2].size   = 3~%# dim[2].stride = 3~%#~%# multiarray(i,j,k) refers to the ith row, jth column, and kth channel.~%~%================================================================================~%MSG: std_msgs/MultiArrayDimension~%string label   # label of given dimension~%uint32 size    # size of given dimension (in type units)~%uint32 stride  # stride of given dimension~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <JacobianMatrixGet-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'jacobian_matrix) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <JacobianMatrixGet-response>))
  "Converts a ROS message object to a list"
  (cl:list 'JacobianMatrixGet-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':jacobian_matrix (jacobian_matrix msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'JacobianMatrixGet)))
  'JacobianMatrixGet-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'JacobianMatrixGet)))
  'JacobianMatrixGet-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'JacobianMatrixGet)))
  "Returns string type for a service object of type '<JacobianMatrixGet>"
  "upperlimb/JacobianMatrixGet")