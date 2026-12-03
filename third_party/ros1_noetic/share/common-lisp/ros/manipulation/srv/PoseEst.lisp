; Auto-generated. Do not edit!


(cl:in-package manipulation-srv)


;//! \htmlinclude PoseEst-request.msg.html

(cl:defclass <PoseEst-request> (roslisp-msg-protocol:ros-message)
  ((color_image
    :reader color_image
    :initarg :color_image
    :type sensor_msgs-msg:Image
    :initform (cl:make-instance 'sensor_msgs-msg:Image))
   (depth_image
    :reader depth_image
    :initarg :depth_image
    :type sensor_msgs-msg:Image
    :initform (cl:make-instance 'sensor_msgs-msg:Image))
   (items
    :reader items
    :initarg :items
    :type (cl:vector manipulation-msg:DetItem)
   :initform (cl:make-array 0 :element-type 'manipulation-msg:DetItem :initial-element (cl:make-instance 'manipulation-msg:DetItem))))
)

(cl:defclass PoseEst-request (<PoseEst-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <PoseEst-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'PoseEst-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-srv:<PoseEst-request> is deprecated: use manipulation-srv:PoseEst-request instead.")))

(cl:ensure-generic-function 'color_image-val :lambda-list '(m))
(cl:defmethod color_image-val ((m <PoseEst-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:color_image-val is deprecated.  Use manipulation-srv:color_image instead.")
  (color_image m))

(cl:ensure-generic-function 'depth_image-val :lambda-list '(m))
(cl:defmethod depth_image-val ((m <PoseEst-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:depth_image-val is deprecated.  Use manipulation-srv:depth_image instead.")
  (depth_image m))

(cl:ensure-generic-function 'items-val :lambda-list '(m))
(cl:defmethod items-val ((m <PoseEst-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:items-val is deprecated.  Use manipulation-srv:items instead.")
  (items m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <PoseEst-request>) ostream)
  "Serializes a message object of type '<PoseEst-request>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'color_image) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'depth_image) ostream)
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'items))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'items))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <PoseEst-request>) istream)
  "Deserializes a message object of type '<PoseEst-request>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'color_image) istream)
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'depth_image) istream)
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'items) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'items)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'manipulation-msg:DetItem))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<PoseEst-request>)))
  "Returns string type for a service object of type '<PoseEst-request>"
  "manipulation/PoseEstRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PoseEst-request)))
  "Returns string type for a service object of type 'PoseEst-request"
  "manipulation/PoseEstRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<PoseEst-request>)))
  "Returns md5sum for a message object of type '<PoseEst-request>"
  "9a62e23425a1f609ed893e77c4b8313b")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'PoseEst-request)))
  "Returns md5sum for a message object of type 'PoseEst-request"
  "9a62e23425a1f609ed893e77c4b8313b")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<PoseEst-request>)))
  "Returns full string definition for message of type '<PoseEst-request>"
  (cl:format cl:nil "# Request~%sensor_msgs/Image color_image   # 场景彩色图像~%sensor_msgs/Image depth_image   # 场景深度图像~%manipulation/DetItem[] items    # 分割消息，每个项目包括标签、置信度、边界框和掩码~%~%================================================================================~%MSG: sensor_msgs/Image~%# This message contains an uncompressed image~%# (0, 0) is at top-left corner of image~%#~%~%Header header        # Header timestamp should be acquisition time of image~%                     # Header frame_id should be optical frame of camera~%                     # origin of frame should be optical center of camera~%                     # +x should point to the right in the image~%                     # +y should point down in the image~%                     # +z should point into to plane of the image~%                     # If the frame_id here and the frame_id of the CameraInfo~%                     # message associated with the image conflict~%                     # the behavior is undefined~%~%uint32 height         # image height, that is, number of rows~%uint32 width          # image width, that is, number of columns~%~%# The legal values for encoding are in file src/image_encodings.cpp~%# If you want to standardize a new string format, join~%# ros-users@lists.sourceforge.net and send an email proposing a new encoding.~%~%string encoding       # Encoding of pixels -- channel meaning, ordering, size~%                      # taken from the list of strings in include/sensor_msgs/image_encodings.h~%~%uint8 is_bigendian    # is this data bigendian?~%uint32 step           # Full row length in bytes~%uint8[] data          # actual matrix data, size is (step * rows)~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: manipulation/DetItem~%# ros message for one detect result~%~%string label   # 搜索到的物品名称~%float32 confidence   # 检测置信度~%int16[4] bbox   # 检测边界框, [x1, y1, x2, y2]~%sensor_msgs/Image mask   # 掩码图像~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'PoseEst-request)))
  "Returns full string definition for message of type 'PoseEst-request"
  (cl:format cl:nil "# Request~%sensor_msgs/Image color_image   # 场景彩色图像~%sensor_msgs/Image depth_image   # 场景深度图像~%manipulation/DetItem[] items    # 分割消息，每个项目包括标签、置信度、边界框和掩码~%~%================================================================================~%MSG: sensor_msgs/Image~%# This message contains an uncompressed image~%# (0, 0) is at top-left corner of image~%#~%~%Header header        # Header timestamp should be acquisition time of image~%                     # Header frame_id should be optical frame of camera~%                     # origin of frame should be optical center of camera~%                     # +x should point to the right in the image~%                     # +y should point down in the image~%                     # +z should point into to plane of the image~%                     # If the frame_id here and the frame_id of the CameraInfo~%                     # message associated with the image conflict~%                     # the behavior is undefined~%~%uint32 height         # image height, that is, number of rows~%uint32 width          # image width, that is, number of columns~%~%# The legal values for encoding are in file src/image_encodings.cpp~%# If you want to standardize a new string format, join~%# ros-users@lists.sourceforge.net and send an email proposing a new encoding.~%~%string encoding       # Encoding of pixels -- channel meaning, ordering, size~%                      # taken from the list of strings in include/sensor_msgs/image_encodings.h~%~%uint8 is_bigendian    # is this data bigendian?~%uint32 step           # Full row length in bytes~%uint8[] data          # actual matrix data, size is (step * rows)~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: manipulation/DetItem~%# ros message for one detect result~%~%string label   # 搜索到的物品名称~%float32 confidence   # 检测置信度~%int16[4] bbox   # 检测边界框, [x1, y1, x2, y2]~%sensor_msgs/Image mask   # 掩码图像~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <PoseEst-request>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'color_image))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'depth_image))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'items) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <PoseEst-request>))
  "Converts a ROS message object to a list"
  (cl:list 'PoseEst-request
    (cl:cons ':color_image (color_image msg))
    (cl:cons ':depth_image (depth_image msg))
    (cl:cons ':items (items msg))
))
;//! \htmlinclude PoseEst-response.msg.html

(cl:defclass <PoseEst-response> (roslisp-msg-protocol:ros-message)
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
   (obj_poses
    :reader obj_poses
    :initarg :obj_poses
    :type (cl:vector manipulation-msg:ObjPose)
   :initform (cl:make-array 0 :element-type 'manipulation-msg:ObjPose :initial-element (cl:make-instance 'manipulation-msg:ObjPose))))
)

(cl:defclass PoseEst-response (<PoseEst-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <PoseEst-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'PoseEst-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-srv:<PoseEst-response> is deprecated: use manipulation-srv:PoseEst-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <PoseEst-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:success-val is deprecated.  Use manipulation-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <PoseEst-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:message-val is deprecated.  Use manipulation-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'obj_poses-val :lambda-list '(m))
(cl:defmethod obj_poses-val ((m <PoseEst-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:obj_poses-val is deprecated.  Use manipulation-srv:obj_poses instead.")
  (obj_poses m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <PoseEst-response>) ostream)
  "Serializes a message object of type '<PoseEst-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'obj_poses))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'obj_poses))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <PoseEst-response>) istream)
  "Deserializes a message object of type '<PoseEst-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'obj_poses) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'obj_poses)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'manipulation-msg:ObjPose))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<PoseEst-response>)))
  "Returns string type for a service object of type '<PoseEst-response>"
  "manipulation/PoseEstResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PoseEst-response)))
  "Returns string type for a service object of type 'PoseEst-response"
  "manipulation/PoseEstResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<PoseEst-response>)))
  "Returns md5sum for a message object of type '<PoseEst-response>"
  "9a62e23425a1f609ed893e77c4b8313b")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'PoseEst-response)))
  "Returns md5sum for a message object of type 'PoseEst-response"
  "9a62e23425a1f609ed893e77c4b8313b")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<PoseEst-response>)))
  "Returns full string definition for message of type '<PoseEst-response>"
  (cl:format cl:nil "# Response~%bool success  # 是否成功~%string message  # 反馈信息~%manipulation/ObjPose[] obj_poses   # 估计的物体位姿列表，包括物体标签和估计的位姿~%~%~%================================================================================~%MSG: manipulation/ObjPose~%# ros message for object pose ~%~%string label  # 物品名称~%geometry_msgs/Pose pose  # 物体位姿~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'PoseEst-response)))
  "Returns full string definition for message of type 'PoseEst-response"
  (cl:format cl:nil "# Response~%bool success  # 是否成功~%string message  # 反馈信息~%manipulation/ObjPose[] obj_poses   # 估计的物体位姿列表，包括物体标签和估计的位姿~%~%~%================================================================================~%MSG: manipulation/ObjPose~%# ros message for object pose ~%~%string label  # 物品名称~%geometry_msgs/Pose pose  # 物体位姿~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <PoseEst-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'obj_poses) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <PoseEst-response>))
  "Converts a ROS message object to a list"
  (cl:list 'PoseEst-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':obj_poses (obj_poses msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'PoseEst)))
  'PoseEst-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'PoseEst)))
  'PoseEst-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PoseEst)))
  "Returns string type for a service object of type '<PoseEst>"
  "manipulation/PoseEst")