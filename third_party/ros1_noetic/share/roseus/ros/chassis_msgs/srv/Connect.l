;; Auto-generated. Do not edit!


(when (boundp 'chassis_msgs::Connect)
  (if (not (find-package "CHASSIS_MSGS"))
    (make-package "CHASSIS_MSGS"))
  (shadow 'Connect (find-package "CHASSIS_MSGS")))
(unless (find-package "CHASSIS_MSGS::CONNECT")
  (make-package "CHASSIS_MSGS::CONNECT"))
(unless (find-package "CHASSIS_MSGS::CONNECTREQUEST")
  (make-package "CHASSIS_MSGS::CONNECTREQUEST"))
(unless (find-package "CHASSIS_MSGS::CONNECTRESPONSE")
  (make-package "CHASSIS_MSGS::CONNECTRESPONSE"))

(in-package "ROS")





(defclass chassis_msgs::ConnectRequest
  :super ros::object
  :slots (_host _port ))

(defmethod chassis_msgs::ConnectRequest
  (:init
   (&key
    ((:host __host) "")
    ((:port __port) 0)
    )
   (send-super :init)
   (setq _host (string __host))
   (setq _port (round __port))
   self)
  (:host
   (&optional __host)
   (if __host (setq _host __host)) _host)
  (:port
   (&optional __port)
   (if __port (setq _port __port)) _port)
  (:serialization-length
   ()
   (+
    ;; string _host
    4 (length _host)
    ;; int32 _port
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _host
       (write-long (length _host) s) (princ _host s)
     ;; int32 _port
       (write-long _port s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _host
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _host (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; int32 _port
     (setq _port (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass chassis_msgs::ConnectResponse
  :super ros::object
  :slots (_success _message ))

(defmethod chassis_msgs::ConnectResponse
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

(defclass chassis_msgs::Connect
  :super ros::object
  :slots ())

(setf (get chassis_msgs::Connect :md5sum-) "7da91a8519e2916283e6ab39ed46a3b4")
(setf (get chassis_msgs::Connect :datatype-) "chassis_msgs/Connect")
(setf (get chassis_msgs::Connect :request) chassis_msgs::ConnectRequest)
(setf (get chassis_msgs::Connect :response) chassis_msgs::ConnectResponse)

(defmethod chassis_msgs::ConnectRequest
  (:response () (instance chassis_msgs::ConnectResponse :init)))

(setf (get chassis_msgs::ConnectRequest :md5sum-) "7da91a8519e2916283e6ab39ed46a3b4")
(setf (get chassis_msgs::ConnectRequest :datatype-) "chassis_msgs/ConnectRequest")
(setf (get chassis_msgs::ConnectRequest :definition-)
      "string host
int32 port
---
bool success
string message
")

(setf (get chassis_msgs::ConnectResponse :md5sum-) "7da91a8519e2916283e6ab39ed46a3b4")
(setf (get chassis_msgs::ConnectResponse :datatype-) "chassis_msgs/ConnectResponse")
(setf (get chassis_msgs::ConnectResponse :definition-)
      "string host
int32 port
---
bool success
string message
")



(provide :chassis_msgs/Connect "7da91a8519e2916283e6ab39ed46a3b4")


