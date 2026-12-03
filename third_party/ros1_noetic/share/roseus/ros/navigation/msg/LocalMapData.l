;; Auto-generated. Do not edit!


(when (boundp 'navigation::LocalMapData)
  (if (not (find-package "NAVIGATION"))
    (make-package "NAVIGATION"))
  (shadow 'LocalMapData (find-package "NAVIGATION")))
(unless (find-package "NAVIGATION::LOCALMAPDATA")
  (make-package "NAVIGATION::LOCALMAPDATA"))

(in-package "ROS")
;;//! \htmlinclude LocalMapData.msg.html


(defclass navigation::LocalMapData
  :super ros::object
  :slots (_occupancy _semantic _dynamic _speed _direction ))

(defmethod navigation::LocalMapData
  (:init
   (&key
    ((:occupancy __occupancy) nil)
    ((:semantic __semantic) 0)
    ((:dynamic __dynamic) nil)
    ((:speed __speed) 0.0)
    ((:direction __direction) 0.0)
    )
   (send-super :init)
   (setq _occupancy __occupancy)
   (setq _semantic (round __semantic))
   (setq _dynamic __dynamic)
   (setq _speed (float __speed))
   (setq _direction (float __direction))
   self)
  (:occupancy
   (&optional (__occupancy :null))
   (if (not (eq __occupancy :null)) (setq _occupancy __occupancy)) _occupancy)
  (:semantic
   (&optional __semantic)
   (if __semantic (setq _semantic __semantic)) _semantic)
  (:dynamic
   (&optional (__dynamic :null))
   (if (not (eq __dynamic :null)) (setq _dynamic __dynamic)) _dynamic)
  (:speed
   (&optional __speed)
   (if __speed (setq _speed __speed)) _speed)
  (:direction
   (&optional __direction)
   (if __direction (setq _direction __direction)) _direction)
  (:serialization-length
   ()
   (+
    ;; bool _occupancy
    1
    ;; int8 _semantic
    1
    ;; bool _dynamic
    1
    ;; float64 _speed
    8
    ;; float64 _direction
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _occupancy
       (if _occupancy (write-byte -1 s) (write-byte 0 s))
     ;; int8 _semantic
       (write-byte _semantic s)
     ;; bool _dynamic
       (if _dynamic (write-byte -1 s) (write-byte 0 s))
     ;; float64 _speed
       (sys::poke _speed (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _direction
       (sys::poke _direction (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _occupancy
     (setq _occupancy (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; int8 _semantic
     (setq _semantic (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _semantic 127) (setq _semantic (- _semantic 256)))
   ;; bool _dynamic
     (setq _dynamic (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; float64 _speed
     (setq _speed (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _direction
     (setq _direction (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get navigation::LocalMapData :md5sum-) "fe3bd89d39d4b3a87d34b221dc809de9")
(setf (get navigation::LocalMapData :datatype-) "navigation/LocalMapData")
(setf (get navigation::LocalMapData :definition-)
      "# LocalMapData.msg

bool occupancy      # 是否占用
int8 semantic       # 语义
bool dynamic        # 是否是动态
float64 speed       # 移动速度 m/s
float64 direction   # 移动方向 [-pi, pi]
")



(provide :navigation/LocalMapData "fe3bd89d39d4b3a87d34b221dc809de9")


