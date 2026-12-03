;; Auto-generated. Do not edit!


(when (boundp 'chassis_msgs::SpeedControl)
  (if (not (find-package "CHASSIS_MSGS"))
    (make-package "CHASSIS_MSGS"))
  (shadow 'SpeedControl (find-package "CHASSIS_MSGS")))
(unless (find-package "CHASSIS_MSGS::SPEEDCONTROL")
  (make-package "CHASSIS_MSGS::SPEEDCONTROL"))
(unless (find-package "CHASSIS_MSGS::SPEEDCONTROLREQUEST")
  (make-package "CHASSIS_MSGS::SPEEDCONTROLREQUEST"))
(unless (find-package "CHASSIS_MSGS::SPEEDCONTROLRESPONSE")
  (make-package "CHASSIS_MSGS::SPEEDCONTROLRESPONSE"))

(in-package "ROS")





(defclass chassis_msgs::SpeedControlRequest
  :super ros::object
  :slots (_start _vx _vy _omega ))

(defmethod chassis_msgs::SpeedControlRequest
  (:init
   (&key
    ((:start __start) nil)
    ((:vx __vx) 0.0)
    ((:vy __vy) 0.0)
    ((:omega __omega) 0.0)
    )
   (send-super :init)
   (setq _start __start)
   (setq _vx (float __vx))
   (setq _vy (float __vy))
   (setq _omega (float __omega))
   self)
  (:start
   (&optional (__start :null))
   (if (not (eq __start :null)) (setq _start __start)) _start)
  (:vx
   (&optional __vx)
   (if __vx (setq _vx __vx)) _vx)
  (:vy
   (&optional __vy)
   (if __vy (setq _vy __vy)) _vy)
  (:omega
   (&optional __omega)
   (if __omega (setq _omega __omega)) _omega)
  (:serialization-length
   ()
   (+
    ;; bool _start
    1
    ;; float64 _vx
    8
    ;; float64 _vy
    8
    ;; float64 _omega
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _start
       (if _start (write-byte -1 s) (write-byte 0 s))
     ;; float64 _vx
       (sys::poke _vx (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _vy
       (sys::poke _vy (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _omega
       (sys::poke _omega (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _start
     (setq _start (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; float64 _vx
     (setq _vx (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _vy
     (setq _vy (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _omega
     (setq _omega (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(defclass chassis_msgs::SpeedControlResponse
  :super ros::object
  :slots (_success _message ))

(defmethod chassis_msgs::SpeedControlResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass chassis_msgs::SpeedControl
  :super ros::object
  :slots ())

(setf (get chassis_msgs::SpeedControl :md5sum-) "4ffaf51db8dca4ab1bc832f364986391")
(setf (get chassis_msgs::SpeedControl :datatype-) "chassis_msgs/SpeedControl")
(setf (get chassis_msgs::SpeedControl :request) chassis_msgs::SpeedControlRequest)
(setf (get chassis_msgs::SpeedControl :response) chassis_msgs::SpeedControlResponse)

(defmethod chassis_msgs::SpeedControlRequest
  (:response () (instance chassis_msgs::SpeedControlResponse :init)))

(setf (get chassis_msgs::SpeedControlRequest :md5sum-) "4ffaf51db8dca4ab1bc832f364986391")
(setf (get chassis_msgs::SpeedControlRequest :datatype-) "chassis_msgs/SpeedControlRequest")
(setf (get chassis_msgs::SpeedControlRequest :definition-)
      "#速度控制开关
bool start  # true=启动, false=停止
float64 vx
float64 vy
float64 omega
---
bool success
string message
")

(setf (get chassis_msgs::SpeedControlResponse :md5sum-) "4ffaf51db8dca4ab1bc832f364986391")
(setf (get chassis_msgs::SpeedControlResponse :datatype-) "chassis_msgs/SpeedControlResponse")
(setf (get chassis_msgs::SpeedControlResponse :definition-)
      "#速度控制开关
bool start  # true=启动, false=停止
float64 vx
float64 vy
float64 omega
---
bool success
string message
")



(provide :chassis_msgs/SpeedControl "4ffaf51db8dca4ab1bc832f364986391")


