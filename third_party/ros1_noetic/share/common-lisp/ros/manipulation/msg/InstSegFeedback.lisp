; Auto-generated. Do not edit!


(cl:in-package manipulation-msg)


;//! \htmlinclude InstSegFeedback.msg.html

(cl:defclass <InstSegFeedback> (roslisp-msg-protocol:ros-message)
  ((status
    :reader status
    :initarg :status
    :type cl:integer
    :initform 0)
   (color_image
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

(cl:defclass InstSegFeedback (<InstSegFeedback>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <InstSegFeedback>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'InstSegFeedback)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-msg:<InstSegFeedback> is deprecated: use manipulation-msg:InstSegFeedback instead.")))

(cl:ensure-generic-function 'status-val :lambda-list '(m))
(cl:defmethod status-val ((m <InstSegFeedback>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-msg:status-val is deprecated.  Use manipulation-msg:status instead.")
  (status m))

(cl:ensure-generic-function 'color_image-val :lambda-list '(m))
(cl:defmethod color_image-val ((m <InstSegFeedback>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-msg:color_image-val is deprecated.  Use manipulation-msg:color_image instead.")
  (color_image m))

(cl:ensure-generic-function 'depth_image-val :lambda-list '(m))
(cl:defmethod depth_image-val ((m <InstSegFeedback>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-msg:depth_image-val is deprecated.  Use manipulation-msg:depth_image instead.")
  (depth_image m))

(cl:ensure-generic-function 'items-val :lambda-list '(m))
(cl:defmethod items-val ((m <InstSegFeedback>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-msg:items-val is deprecated.  Use manipulation-msg:items instead.")
  (items m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <InstSegFeedback>) ostream)
  "Serializes a message object of type '<InstSegFeedback>"
  (cl:let* ((signed (cl:slot-value msg 'status)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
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
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <InstSegFeedback>) istream)
  "Deserializes a message object of type '<InstSegFeedback>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'status) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<InstSegFeedback>)))
  "Returns string type for a message object of type '<InstSegFeedback>"
  "manipulation/InstSegFeedback")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'InstSegFeedback)))
  "Returns string type for a message object of type 'InstSegFeedback"
  "manipulation/InstSegFeedback")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<InstSegFeedback>)))
  "Returns md5sum for a message object of type '<InstSegFeedback>"
  "2a35e9dac93bd1846566d0d99b12a4da")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'InstSegFeedback)))
  "Returns md5sum for a message object of type 'InstSegFeedback"
  "2a35e9dac93bd1846566d0d99b12a4da")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<InstSegFeedback>)))
  "Returns full string definition for message of type '<InstSegFeedback>"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%# Feedback~%int32 status  # 状态~%sensor_msgs/Image color_image    # 彩色图像~%sensor_msgs/Image depth_image   # 深度图像~%manipulation/DetItem[] items    # 检测到的物品~%~%================================================================================~%MSG: sensor_msgs/Image~%# This message contains an uncompressed image~%# (0, 0) is at top-left corner of image~%#~%~%Header header        # Header timestamp should be acquisition time of image~%                     # Header frame_id should be optical frame of camera~%                     # origin of frame should be optical center of camera~%                     # +x should point to the right in the image~%                     # +y should point down in the image~%                     # +z should point into to plane of the image~%                     # If the frame_id here and the frame_id of the CameraInfo~%                     # message associated with the image conflict~%                     # the behavior is undefined~%~%uint32 height         # image height, that is, number of rows~%uint32 width          # image width, that is, number of columns~%~%# The legal values for encoding are in file src/image_encodings.cpp~%# If you want to standardize a new string format, join~%# ros-users@lists.sourceforge.net and send an email proposing a new encoding.~%~%string encoding       # Encoding of pixels -- channel meaning, ordering, size~%                      # taken from the list of strings in include/sensor_msgs/image_encodings.h~%~%uint8 is_bigendian    # is this data bigendian?~%uint32 step           # Full row length in bytes~%uint8[] data          # actual matrix data, size is (step * rows)~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: manipulation/DetItem~%# ros message for one detect result~%~%string label   # 搜索到的物品名称~%float32 confidence   # 检测置信度~%int16[4] bbox   # 检测边界框, [x1, y1, x2, y2]~%sensor_msgs/Image mask   # 掩码图像~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'InstSegFeedback)))
  "Returns full string definition for message of type 'InstSegFeedback"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%# Feedback~%int32 status  # 状态~%sensor_msgs/Image color_image    # 彩色图像~%sensor_msgs/Image depth_image   # 深度图像~%manipulation/DetItem[] items    # 检测到的物品~%~%================================================================================~%MSG: sensor_msgs/Image~%# This message contains an uncompressed image~%# (0, 0) is at top-left corner of image~%#~%~%Header header        # Header timestamp should be acquisition time of image~%                     # Header frame_id should be optical frame of camera~%                     # origin of frame should be optical center of camera~%                     # +x should point to the right in the image~%                     # +y should point down in the image~%                     # +z should point into to plane of the image~%                     # If the frame_id here and the frame_id of the CameraInfo~%                     # message associated with the image conflict~%                     # the behavior is undefined~%~%uint32 height         # image height, that is, number of rows~%uint32 width          # image width, that is, number of columns~%~%# The legal values for encoding are in file src/image_encodings.cpp~%# If you want to standardize a new string format, join~%# ros-users@lists.sourceforge.net and send an email proposing a new encoding.~%~%string encoding       # Encoding of pixels -- channel meaning, ordering, size~%                      # taken from the list of strings in include/sensor_msgs/image_encodings.h~%~%uint8 is_bigendian    # is this data bigendian?~%uint32 step           # Full row length in bytes~%uint8[] data          # actual matrix data, size is (step * rows)~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: manipulation/DetItem~%# ros message for one detect result~%~%string label   # 搜索到的物品名称~%float32 confidence   # 检测置信度~%int16[4] bbox   # 检测边界框, [x1, y1, x2, y2]~%sensor_msgs/Image mask   # 掩码图像~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <InstSegFeedback>))
  (cl:+ 0
     4
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'color_image))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'depth_image))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'items) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <InstSegFeedback>))
  "Converts a ROS message object to a list"
  (cl:list 'InstSegFeedback
    (cl:cons ':status (status msg))
    (cl:cons ':color_image (color_image msg))
    (cl:cons ':depth_image (depth_image msg))
    (cl:cons ':items (items msg))
))
