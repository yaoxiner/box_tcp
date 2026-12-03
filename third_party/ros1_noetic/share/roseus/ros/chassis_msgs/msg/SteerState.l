;; Auto-generated. Do not edit!


(when (boundp 'chassis_msgs::SteerState)
  (if (not (find-package "CHASSIS_MSGS"))
    (make-package "CHASSIS_MSGS"))
  (shadow 'SteerState (find-package "CHASSIS_MSGS")))
(unless (find-package "CHASSIS_MSGS::STEERSTATE")
  (make-package "CHASSIS_MSGS::STEERSTATE"))

(in-package "ROS")
;;//! \htmlinclude SteerState.msg.html


(defclass chassis_msgs::SteerState
  :super ros::object
  :slots (_wheel_id _steering_angle _travel_speed ))

(defmethod chassis_msgs::SteerState
  (:init
   (&key
    ((:wheel_id __wheel_id) "")
    ((:steering_angle __steering_angle) 0.0)
    ((:travel_speed __travel_speed) 0.0)
    )
   (send-super :init)
   (setq _wheel_id (string __wheel_id))
   (setq _steering_angle (float __steering_angle))
   (setq _travel_speed (float __travel_speed))
   self)
  (:wheel_id
   (&optional __wheel_id)
   (if __wheel_id (setq _wheel_id __wheel_id)) _wheel_id)
  (:steering_angle
   (&optional __steering_angle)
   (if __steering_angle (setq _steering_angle __steering_angle)) _steering_angle)
  (:travel_speed
   (&optional __travel_speed)
   (if __travel_speed (setq _travel_speed __travel_speed)) _travel_speed)
  (:serialization-length
   ()
   (+
    ;; string _wheel_id
    4 (length _wheel_id)
    ;; float64 _steering_angle
    8
    ;; float64 _travel_speed
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _wheel_id
       (write-long (length _wheel_id) s) (princ _wheel_id s)
     ;; float64 _steering_angle
       (sys::poke _steering_angle (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _travel_speed
       (sys::poke _travel_speed (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _wheel_id
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _wheel_id (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float64 _steering_angle
     (setq _steering_angle (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _travel_speed
     (setq _travel_speed (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get chassis_msgs::SteerState :md5sum-) "c04ba3f657a26a50f40252db8bea28b1")
(setf (get chassis_msgs::SteerState :datatype-) "chassis_msgs/SteerState")
(setf (get chassis_msgs::SteerState :definition-)
      "# WheelStatus.msg
string wheel_id        # 车轮ID（如\"front\"/\"rear_left\"）
float64 steering_angle   # 转向角（rad）
float64 travel_speed     # 行驶速度（m/s）
")



(provide :chassis_msgs/SteerState "c04ba3f657a26a50f40252db8bea28b1")


