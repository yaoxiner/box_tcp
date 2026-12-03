;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::PayLoad)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'PayLoad (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::PAYLOAD")
  (make-package "UPPERLIMB::PAYLOAD"))

(in-package "ROS")
;;//! \htmlinclude PayLoad.msg.html
(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))


(defclass upperlimb::PayLoad
  :super ros::object
  :slots (_mass _cog ))

(defmethod upperlimb::PayLoad
  (:init
   (&key
    ((:mass __mass) 0.0)
    ((:cog __cog) (instance geometry_msgs::Point :init))
    )
   (send-super :init)
   (setq _mass (float __mass))
   (setq _cog __cog)
   self)
  (:mass
   (&optional __mass)
   (if __mass (setq _mass __mass)) _mass)
  (:cog
   (&rest __cog)
   (if (keywordp (car __cog))
       (send* _cog __cog)
     (progn
       (if __cog (setq _cog (car __cog)))
       _cog)))
  (:serialization-length
   ()
   (+
    ;; float64 _mass
    8
    ;; geometry_msgs/Point _cog
    (send _cog :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _mass
       (sys::poke _mass (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; geometry_msgs/Point _cog
       (send _cog :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _mass
     (setq _mass (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; geometry_msgs/Point _cog
     (send _cog :deserialize buf ptr-) (incf ptr- (send _cog :serialization-length))
   ;;
   self)
  )

(setf (get upperlimb::PayLoad :md5sum-) "fde12f64b501c7056ce44267651223db")
(setf (get upperlimb::PayLoad :datatype-) "upperlimb/PayLoad")
(setf (get upperlimb::PayLoad :definition-)
      "float64 mass              # 负载质量  unit:kg
geometry_msgs/Point cog   # 负载质心位置（x,y,z）（末端坐标系为参考） unit:m
================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

")



(provide :upperlimb/PayLoad "fde12f64b501c7056ce44267651223db")


