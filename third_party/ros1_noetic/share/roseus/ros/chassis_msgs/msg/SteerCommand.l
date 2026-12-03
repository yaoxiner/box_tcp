;; Auto-generated. Do not edit!


(when (boundp 'chassis_msgs::SteerCommand)
  (if (not (find-package "CHASSIS_MSGS"))
    (make-package "CHASSIS_MSGS"))
  (shadow 'SteerCommand (find-package "CHASSIS_MSGS")))
(unless (find-package "CHASSIS_MSGS::STEERCOMMAND")
  (make-package "CHASSIS_MSGS::STEERCOMMAND"))

(in-package "ROS")
;;//! \htmlinclude SteerCommand.msg.html


(defclass chassis_msgs::SteerCommand
  :super ros::object
  :slots (_front_speed _front_angle _rear_speed _rear_angle ))

(defmethod chassis_msgs::SteerCommand
  (:init
   (&key
    ((:front_speed __front_speed) 0.0)
    ((:front_angle __front_angle) 0.0)
    ((:rear_speed __rear_speed) 0.0)
    ((:rear_angle __rear_angle) 0.0)
    )
   (send-super :init)
   (setq _front_speed (float __front_speed))
   (setq _front_angle (float __front_angle))
   (setq _rear_speed (float __rear_speed))
   (setq _rear_angle (float __rear_angle))
   self)
  (:front_speed
   (&optional __front_speed)
   (if __front_speed (setq _front_speed __front_speed)) _front_speed)
  (:front_angle
   (&optional __front_angle)
   (if __front_angle (setq _front_angle __front_angle)) _front_angle)
  (:rear_speed
   (&optional __rear_speed)
   (if __rear_speed (setq _rear_speed __rear_speed)) _rear_speed)
  (:rear_angle
   (&optional __rear_angle)
   (if __rear_angle (setq _rear_angle __rear_angle)) _rear_angle)
  (:serialization-length
   ()
   (+
    ;; float64 _front_speed
    8
    ;; float64 _front_angle
    8
    ;; float64 _rear_speed
    8
    ;; float64 _rear_angle
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _front_speed
       (sys::poke _front_speed (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _front_angle
       (sys::poke _front_angle (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _rear_speed
       (sys::poke _rear_speed (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _rear_angle
       (sys::poke _rear_angle (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _front_speed
     (setq _front_speed (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _front_angle
     (setq _front_angle (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _rear_speed
     (setq _rear_speed (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _rear_angle
     (setq _rear_angle (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get chassis_msgs::SteerCommand :md5sum-) "7093483dfc2936c25a01d86b8dfa313e")
(setf (get chassis_msgs::SteerCommand :datatype-) "chassis_msgs/SteerCommand")
(setf (get chassis_msgs::SteerCommand :definition-)
      "#舵轮控制命令
float64 front_speed
float64 front_angle  # 单位：度
float64 rear_speed
float64 rear_angle   # 单位：度
")



(provide :chassis_msgs/SteerCommand "7093483dfc2936c25a01d86b8dfa313e")


