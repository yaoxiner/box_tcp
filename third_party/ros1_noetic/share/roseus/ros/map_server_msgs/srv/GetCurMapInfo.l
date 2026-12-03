;; Auto-generated. Do not edit!


(when (boundp 'map_server_msgs::GetCurMapInfo)
  (if (not (find-package "MAP_SERVER_MSGS"))
    (make-package "MAP_SERVER_MSGS"))
  (shadow 'GetCurMapInfo (find-package "MAP_SERVER_MSGS")))
(unless (find-package "MAP_SERVER_MSGS::GETCURMAPINFO")
  (make-package "MAP_SERVER_MSGS::GETCURMAPINFO"))
(unless (find-package "MAP_SERVER_MSGS::GETCURMAPINFOREQUEST")
  (make-package "MAP_SERVER_MSGS::GETCURMAPINFOREQUEST"))
(unless (find-package "MAP_SERVER_MSGS::GETCURMAPINFORESPONSE")
  (make-package "MAP_SERVER_MSGS::GETCURMAPINFORESPONSE"))

(in-package "ROS")





(defclass map_server_msgs::GetCurMapInfoRequest
  :super ros::object
  :slots ())

(defmethod map_server_msgs::GetCurMapInfoRequest
  (:init
   (&key
    )
   (send-super :init)
   self)
  (:serialization-length
   ()
   (+
    0
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;;
   self)
  )

(defclass map_server_msgs::GetCurMapInfoResponse
  :super ros::object
  :slots (_code _message _map_info ))

(defmethod map_server_msgs::GetCurMapInfoResponse
  (:init
   (&key
    ((:code __code) 0)
    ((:message __message) "")
    ((:map_info __map_info) (instance map_server_msgs::MapInfo :init))
    )
   (send-super :init)
   (setq _code (round __code))
   (setq _message (string __message))
   (setq _map_info __map_info)
   self)
  (:code
   (&optional __code)
   (if __code (setq _code __code)) _code)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:map_info
   (&rest __map_info)
   (if (keywordp (car __map_info))
       (send* _map_info __map_info)
     (progn
       (if __map_info (setq _map_info (car __map_info)))
       _map_info)))
  (:serialization-length
   ()
   (+
    ;; int32 _code
    4
    ;; string _message
    4 (length _message)
    ;; map_server_msgs/MapInfo _map_info
    (send _map_info :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _code
       (write-long _code s)
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; map_server_msgs/MapInfo _map_info
       (send _map_info :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _code
     (setq _code (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; map_server_msgs/MapInfo _map_info
     (send _map_info :deserialize buf ptr-) (incf ptr- (send _map_info :serialization-length))
   ;;
   self)
  )

(defclass map_server_msgs::GetCurMapInfo
  :super ros::object
  :slots ())

(setf (get map_server_msgs::GetCurMapInfo :md5sum-) "d00dc8340401c4b515c716e92417f277")
(setf (get map_server_msgs::GetCurMapInfo :datatype-) "map_server_msgs/GetCurMapInfo")
(setf (get map_server_msgs::GetCurMapInfo :request) map_server_msgs::GetCurMapInfoRequest)
(setf (get map_server_msgs::GetCurMapInfo :response) map_server_msgs::GetCurMapInfoResponse)

(defmethod map_server_msgs::GetCurMapInfoRequest
  (:response () (instance map_server_msgs::GetCurMapInfoResponse :init)))

(setf (get map_server_msgs::GetCurMapInfoRequest :md5sum-) "d00dc8340401c4b515c716e92417f277")
(setf (get map_server_msgs::GetCurMapInfoRequest :datatype-) "map_server_msgs/GetCurMapInfoRequest")
(setf (get map_server_msgs::GetCurMapInfoRequest :definition-)
      "---
int32 code
string message
MapInfo map_info

================================================================================
MSG: map_server_msgs/MapInfo
string map_name          
nav_msgs/MapMetaData map_metadata
================================================================================
MSG: nav_msgs/MapMetaData
# This hold basic information about the characterists of the OccupancyGrid

# The time at which the map was loaded
time map_load_time
# The map resolution [m/cell]
float32 resolution
# Map width [cells]
uint32 width
# Map height [cells]
uint32 height
# The origin of the map [m, m, rad].  This is the real-world pose of the
# cell (0,0) in the map.
geometry_msgs/Pose origin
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

(setf (get map_server_msgs::GetCurMapInfoResponse :md5sum-) "d00dc8340401c4b515c716e92417f277")
(setf (get map_server_msgs::GetCurMapInfoResponse :datatype-) "map_server_msgs/GetCurMapInfoResponse")
(setf (get map_server_msgs::GetCurMapInfoResponse :definition-)
      "---
int32 code
string message
MapInfo map_info

================================================================================
MSG: map_server_msgs/MapInfo
string map_name          
nav_msgs/MapMetaData map_metadata
================================================================================
MSG: nav_msgs/MapMetaData
# This hold basic information about the characterists of the OccupancyGrid

# The time at which the map was loaded
time map_load_time
# The map resolution [m/cell]
float32 resolution
# Map width [cells]
uint32 width
# Map height [cells]
uint32 height
# The origin of the map [m, m, rad].  This is the real-world pose of the
# cell (0,0) in the map.
geometry_msgs/Pose origin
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



(provide :map_server_msgs/GetCurMapInfo "d00dc8340401c4b515c716e92417f277")


