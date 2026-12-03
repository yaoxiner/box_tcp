;; Auto-generated. Do not edit!


(when (boundp 'map_server_msgs::MapInfo)
  (if (not (find-package "MAP_SERVER_MSGS"))
    (make-package "MAP_SERVER_MSGS"))
  (shadow 'MapInfo (find-package "MAP_SERVER_MSGS")))
(unless (find-package "MAP_SERVER_MSGS::MAPINFO")
  (make-package "MAP_SERVER_MSGS::MAPINFO"))

(in-package "ROS")
;;//! \htmlinclude MapInfo.msg.html
(if (not (find-package "NAV_MSGS"))
  (ros::roseus-add-msgs "nav_msgs"))


(defclass map_server_msgs::MapInfo
  :super ros::object
  :slots (_map_name _map_metadata ))

(defmethod map_server_msgs::MapInfo
  (:init
   (&key
    ((:map_name __map_name) "")
    ((:map_metadata __map_metadata) (instance nav_msgs::MapMetaData :init))
    )
   (send-super :init)
   (setq _map_name (string __map_name))
   (setq _map_metadata __map_metadata)
   self)
  (:map_name
   (&optional __map_name)
   (if __map_name (setq _map_name __map_name)) _map_name)
  (:map_metadata
   (&rest __map_metadata)
   (if (keywordp (car __map_metadata))
       (send* _map_metadata __map_metadata)
     (progn
       (if __map_metadata (setq _map_metadata (car __map_metadata)))
       _map_metadata)))
  (:serialization-length
   ()
   (+
    ;; string _map_name
    4 (length _map_name)
    ;; nav_msgs/MapMetaData _map_metadata
    (send _map_metadata :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _map_name
       (write-long (length _map_name) s) (princ _map_name s)
     ;; nav_msgs/MapMetaData _map_metadata
       (send _map_metadata :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _map_name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _map_name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; nav_msgs/MapMetaData _map_metadata
     (send _map_metadata :deserialize buf ptr-) (incf ptr- (send _map_metadata :serialization-length))
   ;;
   self)
  )

(setf (get map_server_msgs::MapInfo :md5sum-) "70d461f0ff0e6eab6524e7e86f0ba844")
(setf (get map_server_msgs::MapInfo :datatype-) "map_server_msgs/MapInfo")
(setf (get map_server_msgs::MapInfo :definition-)
      "string map_name          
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



(provide :map_server_msgs/MapInfo "70d461f0ff0e6eab6524e7e86f0ba844")


