;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::SpeedL)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'SpeedL (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::SPEEDL")
  (make-package "UPPERLIMB::SPEEDL"))

(in-package "ROS")
;;//! \htmlinclude SpeedL.msg.html


(defclass upperlimb::SpeedL
  :super ros::object
  :slots (_tcp_speed _acc _arm_type ))

(defmethod upperlimb::SpeedL
  (:init
   (&key
    ((:tcp_speed __tcp_speed) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:acc __acc) 0.0)
    ((:arm_type __arm_type) 0)
    )
   (send-super :init)
   (setq _tcp_speed __tcp_speed)
   (setq _acc (float __acc))
   (setq _arm_type (round __arm_type))
   self)
  (:tcp_speed
   (&optional __tcp_speed)
   (if __tcp_speed (setq _tcp_speed __tcp_speed)) _tcp_speed)
  (:acc
   (&optional __acc)
   (if __acc (setq _acc __acc)) _acc)
  (:arm_type
   (&optional __arm_type)
   (if __arm_type (setq _arm_type __arm_type)) _arm_type)
  (:serialization-length
   ()
   (+
    ;; float64[] _tcp_speed
    (* 8    (length _tcp_speed)) 4
    ;; float64 _acc
    8
    ;; int8 _arm_type
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64[] _tcp_speed
     (write-long (length _tcp_speed) s)
     (dotimes (i (length _tcp_speed))
       (sys::poke (elt _tcp_speed i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64 _acc
       (sys::poke _acc (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; int8 _arm_type
       (write-byte _arm_type s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64[] _tcp_speed
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _tcp_speed (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _tcp_speed i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;; float64 _acc
     (setq _acc (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; int8 _arm_type
     (setq _arm_type (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _arm_type 127) (setq _arm_type (- _arm_type 256)))
   ;;
   self)
  )

(setf (get upperlimb::SpeedL :md5sum-) "d0fe3e57a3b59b8984615479f601e641")
(setf (get upperlimb::SpeedL :datatype-) "upperlimb/SpeedL")
(setf (get upperlimb::SpeedL :definition-)
      "float64[] tcp_speed    # 目标末端速度，末端平动速度[m/s]，末端转动角速度[rad/s]
float64 acc            # 最大加速度     [m/s^2]
int8 arm_type          # 机器人身体部位 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+



# vx1, vy1, vz1, vrx1, vry1, vrz1
# vx2, vy2, vz2, vrx2, vry2, vrz2
# vx1, vy1, vz1, vrx1, vry1, vrz1, vx2, vy2, vz2, vrx2, vry2, vrz2
")



(provide :upperlimb/SpeedL "d0fe3e57a3b59b8984615479f601e641")


