;; Auto-generated. Do not edit!


(when (boundp 'chassis_msgs::SteerControl)
  (if (not (find-package "CHASSIS_MSGS"))
    (make-package "CHASSIS_MSGS"))
  (shadow 'SteerControl (find-package "CHASSIS_MSGS")))
(unless (find-package "CHASSIS_MSGS::STEERCONTROL")
  (make-package "CHASSIS_MSGS::STEERCONTROL"))
(unless (find-package "CHASSIS_MSGS::STEERCONTROLREQUEST")
  (make-package "CHASSIS_MSGS::STEERCONTROLREQUEST"))
(unless (find-package "CHASSIS_MSGS::STEERCONTROLRESPONSE")
  (make-package "CHASSIS_MSGS::STEERCONTROLRESPONSE"))

(in-package "ROS")





(defclass chassis_msgs::SteerControlRequest
  :super ros::object
  :slots (_start _front_speed _front_angle _rear_speed _rear_angle ))

(defmethod chassis_msgs::SteerControlRequest
  (:init
   (&key
    ((:start __start) nil)
    ((:front_speed __front_speed) 0.0)
    ((:front_angle __front_angle) 0.0)
    ((:rear_speed __rear_speed) 0.0)
    ((:rear_angle __rear_angle) 0.0)
    )
   (send-super :init)
   (setq _start __start)
   (setq _front_speed (float __front_speed))
   (setq _front_angle (float __front_angle))
   (setq _rear_speed (float __rear_speed))
   (setq _rear_angle (float __rear_angle))
   self)
  (:start
   (&optional (__start :null))
   (if (not (eq __start :null)) (setq _start __start)) _start)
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
    ;; bool _start
    1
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
     ;; bool _start
       (if _start (write-byte -1 s) (write-byte 0 s))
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
   ;; bool _start
     (setq _start (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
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

(defclass chassis_msgs::SteerControlResponse
  :super ros::object
  :slots (_success _message ))

(defmethod chassis_msgs::SteerControlResponse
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

(defclass chassis_msgs::SteerControl
  :super ros::object
  :slots ())

(setf (get chassis_msgs::SteerControl :md5sum-) "4a9036d353576f1dbfddfad25dc26c39")
(setf (get chassis_msgs::SteerControl :datatype-) "chassis_msgs/SteerControl")
(setf (get chassis_msgs::SteerControl :request) chassis_msgs::SteerControlRequest)
(setf (get chassis_msgs::SteerControl :response) chassis_msgs::SteerControlResponse)

(defmethod chassis_msgs::SteerControlRequest
  (:response () (instance chassis_msgs::SteerControlResponse :init)))

(setf (get chassis_msgs::SteerControlRequest :md5sum-) "4a9036d353576f1dbfddfad25dc26c39")
(setf (get chassis_msgs::SteerControlRequest :datatype-) "chassis_msgs/SteerControlRequest")
(setf (get chassis_msgs::SteerControlRequest :definition-)
      "#舵轮控制开关
bool start  # true=启动, false=停止
float64 front_speed
float64 front_angle  # 单位：度
float64 rear_speed
float64 rear_angle   # 单位：度
---
bool success
string message
")

(setf (get chassis_msgs::SteerControlResponse :md5sum-) "4a9036d353576f1dbfddfad25dc26c39")
(setf (get chassis_msgs::SteerControlResponse :datatype-) "chassis_msgs/SteerControlResponse")
(setf (get chassis_msgs::SteerControlResponse :definition-)
      "#舵轮控制开关
bool start  # true=启动, false=停止
float64 front_speed
float64 front_angle  # 单位：度
float64 rear_speed
float64 rear_angle   # 单位：度
---
bool success
string message
")



(provide :chassis_msgs/SteerControl "4a9036d353576f1dbfddfad25dc26c39")


