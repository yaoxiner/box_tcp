;; Auto-generated. Do not edit!


(when (boundp 'chassis_msgs::ChargeControl)
  (if (not (find-package "CHASSIS_MSGS"))
    (make-package "CHASSIS_MSGS"))
  (shadow 'ChargeControl (find-package "CHASSIS_MSGS")))
(unless (find-package "CHASSIS_MSGS::CHARGECONTROL")
  (make-package "CHASSIS_MSGS::CHARGECONTROL"))
(unless (find-package "CHASSIS_MSGS::CHARGECONTROLREQUEST")
  (make-package "CHASSIS_MSGS::CHARGECONTROLREQUEST"))
(unless (find-package "CHASSIS_MSGS::CHARGECONTROLRESPONSE")
  (make-package "CHASSIS_MSGS::CHARGECONTROLRESPONSE"))

(in-package "ROS")





(defclass chassis_msgs::ChargeControlRequest
  :super ros::object
  :slots (_enable ))

(defmethod chassis_msgs::ChargeControlRequest
  (:init
   (&key
    ((:enable __enable) nil)
    )
   (send-super :init)
   (setq _enable __enable)
   self)
  (:enable
   (&optional (__enable :null))
   (if (not (eq __enable :null)) (setq _enable __enable)) _enable)
  (:serialization-length
   ()
   (+
    ;; bool _enable
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _enable
       (if _enable (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _enable
     (setq _enable (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass chassis_msgs::ChargeControlResponse
  :super ros::object
  :slots (_success _message ))

(defmethod chassis_msgs::ChargeControlResponse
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

(defclass chassis_msgs::ChargeControl
  :super ros::object
  :slots ())

(setf (get chassis_msgs::ChargeControl :md5sum-) "66bc8d9da0bd59298d38df02f3ee7f7f")
(setf (get chassis_msgs::ChargeControl :datatype-) "chassis_msgs/ChargeControl")
(setf (get chassis_msgs::ChargeControl :request) chassis_msgs::ChargeControlRequest)
(setf (get chassis_msgs::ChargeControl :response) chassis_msgs::ChargeControlResponse)

(defmethod chassis_msgs::ChargeControlRequest
  (:response () (instance chassis_msgs::ChargeControlResponse :init)))

(setf (get chassis_msgs::ChargeControlRequest :md5sum-) "66bc8d9da0bd59298d38df02f3ee7f7f")
(setf (get chassis_msgs::ChargeControlRequest :datatype-) "chassis_msgs/ChargeControlRequest")
(setf (get chassis_msgs::ChargeControlRequest :definition-)
      "#充电控制
bool enable  # true=开启充电, false=关闭充电
---
bool success
string message
")

(setf (get chassis_msgs::ChargeControlResponse :md5sum-) "66bc8d9da0bd59298d38df02f3ee7f7f")
(setf (get chassis_msgs::ChargeControlResponse :datatype-) "chassis_msgs/ChargeControlResponse")
(setf (get chassis_msgs::ChargeControlResponse :definition-)
      "#充电控制
bool enable  # true=开启充电, false=关闭充电
---
bool success
string message
")



(provide :chassis_msgs/ChargeControl "66bc8d9da0bd59298d38df02f3ee7f7f")


