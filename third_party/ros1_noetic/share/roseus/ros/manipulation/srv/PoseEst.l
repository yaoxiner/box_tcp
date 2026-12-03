;; Auto-generated. Do not edit!


(when (boundp 'manipulation::PoseEst)
  (if (not (find-package "MANIPULATION"))
    (make-package "MANIPULATION"))
  (shadow 'PoseEst (find-package "MANIPULATION")))
(unless (find-package "MANIPULATION::POSEEST")
  (make-package "MANIPULATION::POSEEST"))
(unless (find-package "MANIPULATION::POSEESTREQUEST")
  (make-package "MANIPULATION::POSEESTREQUEST"))
(unless (find-package "MANIPULATION::POSEESTRESPONSE")
  (make-package "MANIPULATION::POSEESTRESPONSE"))

(in-package "ROS")

(if (not (find-package "SENSOR_MSGS"))
  (ros::roseus-add-msgs "sensor_msgs"))




(defclass manipulation::PoseEstRequest
  :super ros::object
  :slots (_color_image _depth_image _items ))

(defmethod manipulation::PoseEstRequest
  (:init
   (&key
    ((:color_image __color_image) (instance sensor_msgs::Image :init))
    ((:depth_image __depth_image) (instance sensor_msgs::Image :init))
    ((:items __items) ())
    )
   (send-super :init)
   (setq _color_image __color_image)
   (setq _depth_image __depth_image)
   (setq _items __items)
   self)
  (:color_image
   (&rest __color_image)
   (if (keywordp (car __color_image))
       (send* _color_image __color_image)
     (progn
       (if __color_image (setq _color_image (car __color_image)))
       _color_image)))
  (:depth_image
   (&rest __depth_image)
   (if (keywordp (car __depth_image))
       (send* _depth_image __depth_image)
     (progn
       (if __depth_image (setq _depth_image (car __depth_image)))
       _depth_image)))
  (:items
   (&rest __items)
   (if (keywordp (car __items))
       (send* _items __items)
     (progn
       (if __items (setq _items (car __items)))
       _items)))
  (:serialization-length
   ()
   (+
    ;; sensor_msgs/Image _color_image
    (send _color_image :serialization-length)
    ;; sensor_msgs/Image _depth_image
    (send _depth_image :serialization-length)
    ;; manipulation/DetItem[] _items
    (apply #'+ (send-all _items :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; sensor_msgs/Image _color_image
       (send _color_image :serialize s)
     ;; sensor_msgs/Image _depth_image
       (send _depth_image :serialize s)
     ;; manipulation/DetItem[] _items
     (write-long (length _items) s)
     (dolist (elem _items)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; sensor_msgs/Image _color_image
     (send _color_image :deserialize buf ptr-) (incf ptr- (send _color_image :serialization-length))
   ;; sensor_msgs/Image _depth_image
     (send _depth_image :deserialize buf ptr-) (incf ptr- (send _depth_image :serialization-length))
   ;; manipulation/DetItem[] _items
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _items (let (r) (dotimes (i n) (push (instance manipulation::DetItem :init) r)) r))
     (dolist (elem- _items)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(defclass manipulation::PoseEstResponse
  :super ros::object
  :slots (_success _message _obj_poses ))

(defmethod manipulation::PoseEstResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:obj_poses __obj_poses) ())
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _obj_poses __obj_poses)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:obj_poses
   (&rest __obj_poses)
   (if (keywordp (car __obj_poses))
       (send* _obj_poses __obj_poses)
     (progn
       (if __obj_poses (setq _obj_poses (car __obj_poses)))
       _obj_poses)))
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; manipulation/ObjPose[] _obj_poses
    (apply #'+ (send-all _obj_poses :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; manipulation/ObjPose[] _obj_poses
     (write-long (length _obj_poses) s)
     (dolist (elem _obj_poses)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; manipulation/ObjPose[] _obj_poses
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _obj_poses (let (r) (dotimes (i n) (push (instance manipulation::ObjPose :init) r)) r))
     (dolist (elem- _obj_poses)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(defclass manipulation::PoseEst
  :super ros::object
  :slots ())

(setf (get manipulation::PoseEst :md5sum-) "9a62e23425a1f609ed893e77c4b8313b")
(setf (get manipulation::PoseEst :datatype-) "manipulation/PoseEst")
(setf (get manipulation::PoseEst :request) manipulation::PoseEstRequest)
(setf (get manipulation::PoseEst :response) manipulation::PoseEstResponse)

(defmethod manipulation::PoseEstRequest
  (:response () (instance manipulation::PoseEstResponse :init)))

(setf (get manipulation::PoseEstRequest :md5sum-) "9a62e23425a1f609ed893e77c4b8313b")
(setf (get manipulation::PoseEstRequest :datatype-) "manipulation/PoseEstRequest")
(setf (get manipulation::PoseEstRequest :definition-)
      "# Request
sensor_msgs/Image color_image   # 场景彩色图像
sensor_msgs/Image depth_image   # 场景深度图像
manipulation/DetItem[] items    # 分割消息，每个项目包括标签、置信度、边界框和掩码

================================================================================
MSG: sensor_msgs/Image
# This message contains an uncompressed image
# (0, 0) is at top-left corner of image
#

Header header        # Header timestamp should be acquisition time of image
                     # Header frame_id should be optical frame of camera
                     # origin of frame should be optical center of camera
                     # +x should point to the right in the image
                     # +y should point down in the image
                     # +z should point into to plane of the image
                     # If the frame_id here and the frame_id of the CameraInfo
                     # message associated with the image conflict
                     # the behavior is undefined

uint32 height         # image height, that is, number of rows
uint32 width          # image width, that is, number of columns

# The legal values for encoding are in file src/image_encodings.cpp
# If you want to standardize a new string format, join
# ros-users@lists.sourceforge.net and send an email proposing a new encoding.

string encoding       # Encoding of pixels -- channel meaning, ordering, size
                      # taken from the list of strings in include/sensor_msgs/image_encodings.h

uint8 is_bigendian    # is this data bigendian?
uint32 step           # Full row length in bytes
uint8[] data          # actual matrix data, size is (step * rows)

================================================================================
MSG: std_msgs/Header
# Standard metadata for higher-level stamped data types.
# This is generally used to communicate timestamped data 
# in a particular coordinate frame.
# 
# sequence ID: consecutively increasing ID 
uint32 seq
#Two-integer timestamp that is expressed as:
# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')
# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')
# time-handling sugar is provided by the client library
time stamp
#Frame this data is associated with
string frame_id

================================================================================
MSG: manipulation/DetItem
# ros message for one detect result

string label   # 搜索到的物品名称
float32 confidence   # 检测置信度
int16[4] bbox   # 检测边界框, [x1, y1, x2, y2]
sensor_msgs/Image mask   # 掩码图像
---
# Response
bool success  # 是否成功
string message  # 反馈信息
manipulation/ObjPose[] obj_poses   # 估计的物体位姿列表，包括物体标签和估计的位姿


================================================================================
MSG: manipulation/ObjPose
# ros message for object pose 

string label  # 物品名称
geometry_msgs/Pose pose  # 物体位姿
================================================================================
MSG: geometry_msgs/Pose
# A representation of pose in free space, composed of position and orientation. 
Point position
Quaternion orientation

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

================================================================================
MSG: geometry_msgs/Quaternion
# This represents an orientation in free space in quaternion form.

float64 x
float64 y
float64 z
float64 w
")

(setf (get manipulation::PoseEstResponse :md5sum-) "9a62e23425a1f609ed893e77c4b8313b")
(setf (get manipulation::PoseEstResponse :datatype-) "manipulation/PoseEstResponse")
(setf (get manipulation::PoseEstResponse :definition-)
      "# Request
sensor_msgs/Image color_image   # 场景彩色图像
sensor_msgs/Image depth_image   # 场景深度图像
manipulation/DetItem[] items    # 分割消息，每个项目包括标签、置信度、边界框和掩码

================================================================================
MSG: sensor_msgs/Image
# This message contains an uncompressed image
# (0, 0) is at top-left corner of image
#

Header header        # Header timestamp should be acquisition time of image
                     # Header frame_id should be optical frame of camera
                     # origin of frame should be optical center of camera
                     # +x should point to the right in the image
                     # +y should point down in the image
                     # +z should point into to plane of the image
                     # If the frame_id here and the frame_id of the CameraInfo
                     # message associated with the image conflict
                     # the behavior is undefined

uint32 height         # image height, that is, number of rows
uint32 width          # image width, that is, number of columns

# The legal values for encoding are in file src/image_encodings.cpp
# If you want to standardize a new string format, join
# ros-users@lists.sourceforge.net and send an email proposing a new encoding.

string encoding       # Encoding of pixels -- channel meaning, ordering, size
                      # taken from the list of strings in include/sensor_msgs/image_encodings.h

uint8 is_bigendian    # is this data bigendian?
uint32 step           # Full row length in bytes
uint8[] data          # actual matrix data, size is (step * rows)

================================================================================
MSG: std_msgs/Header
# Standard metadata for higher-level stamped data types.
# This is generally used to communicate timestamped data 
# in a particular coordinate frame.
# 
# sequence ID: consecutively increasing ID 
uint32 seq
#Two-integer timestamp that is expressed as:
# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')
# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')
# time-handling sugar is provided by the client library
time stamp
#Frame this data is associated with
string frame_id

================================================================================
MSG: manipulation/DetItem
# ros message for one detect result

string label   # 搜索到的物品名称
float32 confidence   # 检测置信度
int16[4] bbox   # 检测边界框, [x1, y1, x2, y2]
sensor_msgs/Image mask   # 掩码图像
---
# Response
bool success  # 是否成功
string message  # 反馈信息
manipulation/ObjPose[] obj_poses   # 估计的物体位姿列表，包括物体标签和估计的位姿


================================================================================
MSG: manipulation/ObjPose
# ros message for object pose 

string label  # 物品名称
geometry_msgs/Pose pose  # 物体位姿
================================================================================
MSG: geometry_msgs/Pose
# A representation of pose in free space, composed of position and orientation. 
Point position
Quaternion orientation

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

================================================================================
MSG: geometry_msgs/Quaternion
# This represents an orientation in free space in quaternion form.

float64 x
float64 y
float64 z
float64 w
")



(provide :manipulation/PoseEst "9a62e23425a1f609ed893e77c4b8313b")


