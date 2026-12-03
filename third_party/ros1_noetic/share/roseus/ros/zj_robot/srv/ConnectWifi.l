;; Auto-generated. Do not edit!


(when (boundp 'zj_robot::ConnectWifi)
  (if (not (find-package "ZJ_ROBOT"))
    (make-package "ZJ_ROBOT"))
  (shadow 'ConnectWifi (find-package "ZJ_ROBOT")))
(unless (find-package "ZJ_ROBOT::CONNECTWIFI")
  (make-package "ZJ_ROBOT::CONNECTWIFI"))
(unless (find-package "ZJ_ROBOT::CONNECTWIFIREQUEST")
  (make-package "ZJ_ROBOT::CONNECTWIFIREQUEST"))
(unless (find-package "ZJ_ROBOT::CONNECTWIFIRESPONSE")
  (make-package "ZJ_ROBOT::CONNECTWIFIRESPONSE"))

(in-package "ROS")





(defclass zj_robot::ConnectWifiRequest
  :super ros::object
  :slots (_wifi_name _wifi_password ))

(defmethod zj_robot::ConnectWifiRequest
  (:init
   (&key
    ((:wifi_name __wifi_name) "")
    ((:wifi_password __wifi_password) "")
    )
   (send-super :init)
   (setq _wifi_name (string __wifi_name))
   (setq _wifi_password (string __wifi_password))
   self)
  (:wifi_name
   (&optional __wifi_name)
   (if __wifi_name (setq _wifi_name __wifi_name)) _wifi_name)
  (:wifi_password
   (&optional __wifi_password)
   (if __wifi_password (setq _wifi_password __wifi_password)) _wifi_password)
  (:serialization-length
   ()
   (+
    ;; string _wifi_name
    4 (length _wifi_name)
    ;; string _wifi_password
    4 (length _wifi_password)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _wifi_name
       (write-long (length _wifi_name) s) (princ _wifi_name s)
     ;; string _wifi_password
       (write-long (length _wifi_password) s) (princ _wifi_password s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _wifi_name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _wifi_name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _wifi_password
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _wifi_password (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass zj_robot::ConnectWifiResponse
  :super ros::object
  :slots (_success _message ))

(defmethod zj_robot::ConnectWifiResponse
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

(defclass zj_robot::ConnectWifi
  :super ros::object
  :slots ())

(setf (get zj_robot::ConnectWifi :md5sum-) "3535ef3fe2793b397e21609340913701")
(setf (get zj_robot::ConnectWifi :datatype-) "zj_robot/ConnectWifi")
(setf (get zj_robot::ConnectWifi :request) zj_robot::ConnectWifiRequest)
(setf (get zj_robot::ConnectWifi :response) zj_robot::ConnectWifiResponse)

(defmethod zj_robot::ConnectWifiRequest
  (:response () (instance zj_robot::ConnectWifiResponse :init)))

(setf (get zj_robot::ConnectWifiRequest :md5sum-) "3535ef3fe2793b397e21609340913701")
(setf (get zj_robot::ConnectWifiRequest :datatype-) "zj_robot/ConnectWifiRequest")
(setf (get zj_robot::ConnectWifiRequest :definition-)
      "string wifi_name
string wifi_password
---
bool success
string message
")

(setf (get zj_robot::ConnectWifiResponse :md5sum-) "3535ef3fe2793b397e21609340913701")
(setf (get zj_robot::ConnectWifiResponse :datatype-) "zj_robot/ConnectWifiResponse")
(setf (get zj_robot::ConnectWifiResponse :definition-)
      "string wifi_name
string wifi_password
---
bool success
string message
")



(provide :zj_robot/ConnectWifi "3535ef3fe2793b397e21609340913701")


