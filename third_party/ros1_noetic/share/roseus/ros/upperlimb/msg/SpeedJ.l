;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::SpeedJ)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'SpeedJ (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::SPEEDJ")
  (make-package "UPPERLIMB::SPEEDJ"))

(in-package "ROS")
;;//! \htmlinclude SpeedJ.msg.html


(defclass upperlimb::SpeedJ
  :super ros::object
  :slots (_joint_speed _acc _arm_type ))

(defmethod upperlimb::SpeedJ
  (:init
   (&key
    ((:joint_speed __joint_speed) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:acc __acc) 0.0)
    ((:arm_type __arm_type) 0)
    )
   (send-super :init)
   (setq _joint_speed __joint_speed)
   (setq _acc (float __acc))
   (setq _arm_type (round __arm_type))
   self)
  (:joint_speed
   (&optional __joint_speed)
   (if __joint_speed (setq _joint_speed __joint_speed)) _joint_speed)
  (:acc
   (&optional __acc)
   (if __acc (setq _acc __acc)) _acc)
  (:arm_type
   (&optional __arm_type)
   (if __arm_type (setq _arm_type __arm_type)) _arm_type)
  (:serialization-length
   ()
   (+
    ;; float64[] _joint_speed
    (* 8    (length _joint_speed)) 4
    ;; float64 _acc
    8
    ;; int8 _arm_type
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64[] _joint_speed
     (write-long (length _joint_speed) s)
     (dotimes (i (length _joint_speed))
       (sys::poke (elt _joint_speed i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64 _acc
       (sys::poke _acc (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; int8 _arm_type
       (write-byte _arm_type s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64[] _joint_speed
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _joint_speed (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _joint_speed i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;; float64 _acc
     (setq _acc (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; int8 _arm_type
     (setq _arm_type (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _arm_type 127) (setq _arm_type (- _arm_type 256)))
   ;;
   self)
  )

(setf (get upperlimb::SpeedJ :md5sum-) "99896ec8a882562e8d7fd1ef27647d61")
(setf (get upperlimb::SpeedJ :datatype-) "upperlimb/SpeedJ")
(setf (get upperlimb::SpeedJ :definition-)
      "float64[] joint_speed    # 目标关节速度         [rad/s]
float64 acc              # 最大加速度           [rad/s^2]
int8 arm_type            # 机器人身体部位







#* robot model - arm type joint data length
#* ------------------------------------------------
#* | ID | ArmType   | WA1 | U1 | I2 | WA2 |
#* ------------------------------------------------
#* | 1  | LEFT_ARM  |  7  | 7  | 7  |  8  |
#* | 2  | RIGHT_ARM |  7  | 7  | 7  |  8  |
#* | 4  | NECK      |  2  | 2  | 2  |  2  |
#* | 8  | WAIST     |  2  | 1  | 2  |  4  |
#* | 16 | LIFT      |  1  | 0  | 0  |  0  |
#* ------------------------------------------------
")



(provide :upperlimb/SpeedJ "99896ec8a882562e8d7fd1ef27647d61")


