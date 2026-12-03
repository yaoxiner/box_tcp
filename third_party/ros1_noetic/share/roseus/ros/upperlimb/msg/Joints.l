;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::Joints)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'Joints (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::JOINTS")
  (make-package "UPPERLIMB::JOINTS"))

(in-package "ROS")
;;//! \htmlinclude Joints.msg.html


(defclass upperlimb::Joints
  :super ros::object
  :slots (_joint ))

(defmethod upperlimb::Joints
  (:init
   (&key
    ((:joint __joint) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _joint __joint)
   self)
  (:joint
   (&optional __joint)
   (if __joint (setq _joint __joint)) _joint)
  (:serialization-length
   ()
   (+
    ;; float64[] _joint
    (* 8    (length _joint)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64[] _joint
     (write-long (length _joint) s)
     (dotimes (i (length _joint))
       (sys::poke (elt _joint i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64[] _joint
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _joint (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _joint i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;;
   self)
  )

(setf (get upperlimb::Joints :md5sum-) "2d98f45f5f7d408b6a0d45a64e4813c5")
(setf (get upperlimb::Joints :datatype-) "upperlimb/Joints")
(setf (get upperlimb::Joints :definition-)
      "float64[] joint         # 关节数据. 不同机型不同type对应的数据长度见下表     单位:[rad]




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



(provide :upperlimb/Joints "2d98f45f5f7d408b6a0d45a64e4813c5")


