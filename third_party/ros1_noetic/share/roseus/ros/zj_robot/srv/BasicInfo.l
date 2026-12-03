;; Auto-generated. Do not edit!


(when (boundp 'zj_robot::BasicInfo)
  (if (not (find-package "ZJ_ROBOT"))
    (make-package "ZJ_ROBOT"))
  (shadow 'BasicInfo (find-package "ZJ_ROBOT")))
(unless (find-package "ZJ_ROBOT::BASICINFO")
  (make-package "ZJ_ROBOT::BASICINFO"))
(unless (find-package "ZJ_ROBOT::BASICINFOREQUEST")
  (make-package "ZJ_ROBOT::BASICINFOREQUEST"))
(unless (find-package "ZJ_ROBOT::BASICINFORESPONSE")
  (make-package "ZJ_ROBOT::BASICINFORESPONSE"))

(in-package "ROS")





(defclass zj_robot::BasicInfoRequest
  :super ros::object
  :slots ())

(defmethod zj_robot::BasicInfoRequest
  (:init
   (&key
    )
   (send-super :init)
   self)
  (:serialization-length
   ()
   (+
    0
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;;
   self)
  )

(defclass zj_robot::BasicInfoResponse
  :super ros::object
  :slots (_success _message _robot_version _hardware_version _software_version _ip_addr ))

(defmethod zj_robot::BasicInfoResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:robot_version __robot_version) "")
    ((:hardware_version __hardware_version) "")
    ((:software_version __software_version) "")
    ((:ip_addr __ip_addr) "")
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _robot_version (string __robot_version))
   (setq _hardware_version (string __hardware_version))
   (setq _software_version (string __software_version))
   (setq _ip_addr (string __ip_addr))
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:robot_version
   (&optional __robot_version)
   (if __robot_version (setq _robot_version __robot_version)) _robot_version)
  (:hardware_version
   (&optional __hardware_version)
   (if __hardware_version (setq _hardware_version __hardware_version)) _hardware_version)
  (:software_version
   (&optional __software_version)
   (if __software_version (setq _software_version __software_version)) _software_version)
  (:ip_addr
   (&optional __ip_addr)
   (if __ip_addr (setq _ip_addr __ip_addr)) _ip_addr)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; string _robot_version
    4 (length _robot_version)
    ;; string _hardware_version
    4 (length _hardware_version)
    ;; string _software_version
    4 (length _software_version)
    ;; string _ip_addr
    4 (length _ip_addr)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; string _robot_version
       (write-long (length _robot_version) s) (princ _robot_version s)
     ;; string _hardware_version
       (write-long (length _hardware_version) s) (princ _hardware_version s)
     ;; string _software_version
       (write-long (length _software_version) s) (princ _software_version s)
     ;; string _ip_addr
       (write-long (length _ip_addr) s) (princ _ip_addr s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _robot_version
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _robot_version (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _hardware_version
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _hardware_version (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _software_version
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _software_version (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _ip_addr
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _ip_addr (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass zj_robot::BasicInfo
  :super ros::object
  :slots ())

(setf (get zj_robot::BasicInfo :md5sum-) "1c7d3965793a8b517a1b249bef79d9ca")
(setf (get zj_robot::BasicInfo :datatype-) "zj_robot/BasicInfo")
(setf (get zj_robot::BasicInfo :request) zj_robot::BasicInfoRequest)
(setf (get zj_robot::BasicInfo :response) zj_robot::BasicInfoResponse)

(defmethod zj_robot::BasicInfoRequest
  (:response () (instance zj_robot::BasicInfoResponse :init)))

(setf (get zj_robot::BasicInfoRequest :md5sum-) "1c7d3965793a8b517a1b249bef79d9ca")
(setf (get zj_robot::BasicInfoRequest :datatype-) "zj_robot/BasicInfoRequest")
(setf (get zj_robot::BasicInfoRequest :definition-)
      "---
bool success             # 是否成功
string message           # 返回消息（如成功或失败的原因）
string robot_version     # 机器人版本
string hardware_version  # 硬件版本
string software_version  # 软件版本
string ip_addr           # IP地址
")

(setf (get zj_robot::BasicInfoResponse :md5sum-) "1c7d3965793a8b517a1b249bef79d9ca")
(setf (get zj_robot::BasicInfoResponse :datatype-) "zj_robot/BasicInfoResponse")
(setf (get zj_robot::BasicInfoResponse :definition-)
      "---
bool success             # 是否成功
string message           # 返回消息（如成功或失败的原因）
string robot_version     # 机器人版本
string hardware_version  # 硬件版本
string software_version  # 软件版本
string ip_addr           # IP地址
")



(provide :zj_robot/BasicInfo "1c7d3965793a8b517a1b249bef79d9ca")


