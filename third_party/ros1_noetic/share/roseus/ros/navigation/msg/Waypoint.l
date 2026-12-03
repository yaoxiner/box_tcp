;; Auto-generated. Do not edit!


(when (boundp 'navigation::Waypoint)
  (if (not (find-package "NAVIGATION"))
    (make-package "NAVIGATION"))
  (shadow 'Waypoint (find-package "NAVIGATION")))
(unless (find-package "NAVIGATION::WAYPOINT")
  (make-package "NAVIGATION::WAYPOINT"))

(in-package "ROS")
;;//! \htmlinclude Waypoint.msg.html
(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))


(defclass navigation::Waypoint
  :super ros::object
  :slots (_pose _distance_tolerance _heading_tolerance ))

(defmethod navigation::Waypoint
  (:init
   (&key
    ((:pose __pose) (instance geometry_msgs::Pose :init))
    ((:distance_tolerance __distance_tolerance) 0.0)
    ((:heading_tolerance __heading_tolerance) 0.0)
    )
   (send-super :init)
   (setq _pose __pose)
   (setq _distance_tolerance (float __distance_tolerance))
   (setq _heading_tolerance (float __heading_tolerance))
   self)
  (:pose
   (&rest __pose)
   (if (keywordp (car __pose))
       (send* _pose __pose)
     (progn
       (if __pose (setq _pose (car __pose)))
       _pose)))
  (:distance_tolerance
   (&optional __distance_tolerance)
   (if __distance_tolerance (setq _distance_tolerance __distance_tolerance)) _distance_tolerance)
  (:heading_tolerance
   (&optional __heading_tolerance)
   (if __heading_tolerance (setq _heading_tolerance __heading_tolerance)) _heading_tolerance)
  (:serialization-length
   ()
   (+
    ;; geometry_msgs/Pose _pose
    (send _pose :serialization-length)
    ;; float64 _distance_tolerance
    8
    ;; float64 _heading_tolerance
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; geometry_msgs/Pose _pose
       (send _pose :serialize s)
     ;; float64 _distance_tolerance
       (sys::poke _distance_tolerance (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _heading_tolerance
       (sys::poke _heading_tolerance (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; geometry_msgs/Pose _pose
     (send _pose :deserialize buf ptr-) (incf ptr- (send _pose :serialization-length))
   ;; float64 _distance_tolerance
     (setq _distance_tolerance (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _heading_tolerance
     (setq _heading_tolerance (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get navigation::Waypoint :md5sum-) "833646c3fc8e227d032bff321ec14ca9")
(setf (get navigation::Waypoint :datatype-) "navigation/Waypoint")
(setf (get navigation::Waypoint :definition-)
      "# Waypoint.msg

geometry_msgs/Pose pose       # 位姿
float64 distance_tolerance    # 最大到达距离偏差(m)
float64 heading_tolerance     # 最大到达偏航偏差(rad)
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



(provide :navigation/Waypoint "833646c3fc8e227d032bff321ec14ca9")


