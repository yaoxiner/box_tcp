;; Auto-generated. Do not edit!


(when (boundp 'chassis_msgs::AGVState)
  (if (not (find-package "CHASSIS_MSGS"))
    (make-package "CHASSIS_MSGS"))
  (shadow 'AGVState (find-package "CHASSIS_MSGS")))
(unless (find-package "CHASSIS_MSGS::AGVSTATE")
  (make-package "CHASSIS_MSGS::AGVSTATE"))

(in-package "ROS")
;;//! \htmlinclude AGVState.msg.html


(defclass chassis_msgs::AGVState
  :super ros::object
  :slots (_state _description _battery_voltage _battery_current _battery_percentage _x _y _theta _vx _vy _omega _steer_wheel_ids _steer_speeds _steer_angles ))

(defmethod chassis_msgs::AGVState
  (:init
   (&key
    ((:state __state) 0)
    ((:description __description) "")
    ((:battery_voltage __battery_voltage) 0.0)
    ((:battery_current __battery_current) 0.0)
    ((:battery_percentage __battery_percentage) 0.0)
    ((:x __x) 0.0)
    ((:y __y) 0.0)
    ((:theta __theta) 0.0)
    ((:vx __vx) 0.0)
    ((:vy __vy) 0.0)
    ((:omega __omega) 0.0)
    ((:steer_wheel_ids __steer_wheel_ids) (let (r) (dotimes (i 0) (push "" r)) r))
    ((:steer_speeds __steer_speeds) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:steer_angles __steer_angles) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _state (round __state))
   (setq _description (string __description))
   (setq _battery_voltage (float __battery_voltage))
   (setq _battery_current (float __battery_current))
   (setq _battery_percentage (float __battery_percentage))
   (setq _x (float __x))
   (setq _y (float __y))
   (setq _theta (float __theta))
   (setq _vx (float __vx))
   (setq _vy (float __vy))
   (setq _omega (float __omega))
   (setq _steer_wheel_ids __steer_wheel_ids)
   (setq _steer_speeds __steer_speeds)
   (setq _steer_angles __steer_angles)
   self)
  (:state
   (&optional __state)
   (if __state (setq _state __state)) _state)
  (:description
   (&optional __description)
   (if __description (setq _description __description)) _description)
  (:battery_voltage
   (&optional __battery_voltage)
   (if __battery_voltage (setq _battery_voltage __battery_voltage)) _battery_voltage)
  (:battery_current
   (&optional __battery_current)
   (if __battery_current (setq _battery_current __battery_current)) _battery_current)
  (:battery_percentage
   (&optional __battery_percentage)
   (if __battery_percentage (setq _battery_percentage __battery_percentage)) _battery_percentage)
  (:x
   (&optional __x)
   (if __x (setq _x __x)) _x)
  (:y
   (&optional __y)
   (if __y (setq _y __y)) _y)
  (:theta
   (&optional __theta)
   (if __theta (setq _theta __theta)) _theta)
  (:vx
   (&optional __vx)
   (if __vx (setq _vx __vx)) _vx)
  (:vy
   (&optional __vy)
   (if __vy (setq _vy __vy)) _vy)
  (:omega
   (&optional __omega)
   (if __omega (setq _omega __omega)) _omega)
  (:steer_wheel_ids
   (&optional __steer_wheel_ids)
   (if __steer_wheel_ids (setq _steer_wheel_ids __steer_wheel_ids)) _steer_wheel_ids)
  (:steer_speeds
   (&optional __steer_speeds)
   (if __steer_speeds (setq _steer_speeds __steer_speeds)) _steer_speeds)
  (:steer_angles
   (&optional __steer_angles)
   (if __steer_angles (setq _steer_angles __steer_angles)) _steer_angles)
  (:serialization-length
   ()
   (+
    ;; int32 _state
    4
    ;; string _description
    4 (length _description)
    ;; float64 _battery_voltage
    8
    ;; float64 _battery_current
    8
    ;; float64 _battery_percentage
    8
    ;; float64 _x
    8
    ;; float64 _y
    8
    ;; float64 _theta
    8
    ;; float64 _vx
    8
    ;; float64 _vy
    8
    ;; float64 _omega
    8
    ;; string[] _steer_wheel_ids
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _steer_wheel_ids)) 4
    ;; float64[] _steer_speeds
    (* 8    (length _steer_speeds)) 4
    ;; float64[] _steer_angles
    (* 8    (length _steer_angles)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _state
       (write-long _state s)
     ;; string _description
       (write-long (length _description) s) (princ _description s)
     ;; float64 _battery_voltage
       (sys::poke _battery_voltage (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _battery_current
       (sys::poke _battery_current (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _battery_percentage
       (sys::poke _battery_percentage (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _x
       (sys::poke _x (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _y
       (sys::poke _y (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _theta
       (sys::poke _theta (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _vx
       (sys::poke _vx (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _vy
       (sys::poke _vy (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _omega
       (sys::poke _omega (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; string[] _steer_wheel_ids
     (write-long (length _steer_wheel_ids) s)
     (dolist (elem _steer_wheel_ids)
       (write-long (length elem) s) (princ elem s)
       )
     ;; float64[] _steer_speeds
     (write-long (length _steer_speeds) s)
     (dotimes (i (length _steer_speeds))
       (sys::poke (elt _steer_speeds i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[] _steer_angles
     (write-long (length _steer_angles) s)
     (dotimes (i (length _steer_angles))
       (sys::poke (elt _steer_angles i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _state
     (setq _state (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; string _description
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _description (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float64 _battery_voltage
     (setq _battery_voltage (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _battery_current
     (setq _battery_current (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _battery_percentage
     (setq _battery_percentage (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _x
     (setq _x (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _y
     (setq _y (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _theta
     (setq _theta (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _vx
     (setq _vx (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _vy
     (setq _vy (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _omega
     (setq _omega (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; string[] _steer_wheel_ids
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _steer_wheel_ids (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _steer_wheel_ids i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;; float64[] _steer_speeds
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _steer_speeds (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _steer_speeds i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;; float64[] _steer_angles
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _steer_angles (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _steer_angles i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;;
   self)
  )

(setf (get chassis_msgs::AGVState :md5sum-) "d03011304e6acd4a2cdfb1177b9ad4c5")
(setf (get chassis_msgs::AGVState :datatype-) "chassis_msgs/AGVState")
(setf (get chassis_msgs::AGVState :definition-)
      "#AGV 状态信息
int32 state
string description
float64 battery_voltage
float64 battery_current
float64 battery_percentage
float64 x
float64 y
float64 theta
float64 vx
float64 vy
float64 omega
string[] steer_wheel_ids
float64[] steer_speeds
float64[] steer_angles  # 单位：弧度
")



(provide :chassis_msgs/AGVState "d03011304e6acd4a2cdfb1177b9ad4c5")


