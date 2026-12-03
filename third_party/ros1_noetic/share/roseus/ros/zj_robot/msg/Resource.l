;; Auto-generated. Do not edit!


(when (boundp 'zj_robot::Resource)
  (if (not (find-package "ZJ_ROBOT"))
    (make-package "ZJ_ROBOT"))
  (shadow 'Resource (find-package "ZJ_ROBOT")))
(unless (find-package "ZJ_ROBOT::RESOURCE")
  (make-package "ZJ_ROBOT::RESOURCE"))

(in-package "ROS")
;;//! \htmlinclude Resource.msg.html


(defclass zj_robot::Resource
  :super ros::object
  :slots (_cpu_usage _temperature _memory_usage _disk_usage ))

(defmethod zj_robot::Resource
  (:init
   (&key
    ((:cpu_usage __cpu_usage) 0.0)
    ((:temperature __temperature) 0.0)
    ((:memory_usage __memory_usage) 0.0)
    ((:disk_usage __disk_usage) 0.0)
    )
   (send-super :init)
   (setq _cpu_usage (float __cpu_usage))
   (setq _temperature (float __temperature))
   (setq _memory_usage (float __memory_usage))
   (setq _disk_usage (float __disk_usage))
   self)
  (:cpu_usage
   (&optional __cpu_usage)
   (if __cpu_usage (setq _cpu_usage __cpu_usage)) _cpu_usage)
  (:temperature
   (&optional __temperature)
   (if __temperature (setq _temperature __temperature)) _temperature)
  (:memory_usage
   (&optional __memory_usage)
   (if __memory_usage (setq _memory_usage __memory_usage)) _memory_usage)
  (:disk_usage
   (&optional __disk_usage)
   (if __disk_usage (setq _disk_usage __disk_usage)) _disk_usage)
  (:serialization-length
   ()
   (+
    ;; float32 _cpu_usage
    4
    ;; float32 _temperature
    4
    ;; float32 _memory_usage
    4
    ;; float32 _disk_usage
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float32 _cpu_usage
       (sys::poke _cpu_usage (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _temperature
       (sys::poke _temperature (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _memory_usage
       (sys::poke _memory_usage (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _disk_usage
       (sys::poke _disk_usage (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float32 _cpu_usage
     (setq _cpu_usage (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _temperature
     (setq _temperature (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _memory_usage
     (setq _memory_usage (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _disk_usage
     (setq _disk_usage (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get zj_robot::Resource :md5sum-) "b3212227871f0123f615f27532386c2d")
(setf (get zj_robot::Resource :datatype-) "zj_robot/Resource")
(setf (get zj_robot::Resource :definition-)
      "float32 cpu_usage
float32 temperature
float32 memory_usage
float32 disk_usage
")



(provide :zj_robot/Resource "b3212227871f0123f615f27532386c2d")


