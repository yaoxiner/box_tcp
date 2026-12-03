;; Auto-generated. Do not edit!


(when (boundp 'audio::SetDevice)
  (if (not (find-package "AUDIO"))
    (make-package "AUDIO"))
  (shadow 'SetDevice (find-package "AUDIO")))
(unless (find-package "AUDIO::SETDEVICE")
  (make-package "AUDIO::SETDEVICE"))
(unless (find-package "AUDIO::SETDEVICEREQUEST")
  (make-package "AUDIO::SETDEVICEREQUEST"))
(unless (find-package "AUDIO::SETDEVICERESPONSE")
  (make-package "AUDIO::SETDEVICERESPONSE"))

(in-package "ROS")





(defclass audio::SetDeviceRequest
  :super ros::object
  :slots (_name ))

(defmethod audio::SetDeviceRequest
  (:init
   (&key
    ((:name __name) "")
    )
   (send-super :init)
   (setq _name (string __name))
   self)
  (:name
   (&optional __name)
   (if __name (setq _name __name)) _name)
  (:serialization-length
   ()
   (+
    ;; string _name
    4 (length _name)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _name
       (write-long (length _name) s) (princ _name s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass audio::SetDeviceResponse
  :super ros::object
  :slots (_success _message _status ))

(defmethod audio::SetDeviceResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:status __status) 0)
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _status (round __status))
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:status
   (&optional __status)
   (if __status (setq _status __status)) _status)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; int32 _status
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; int32 _status
       (write-long _status s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; int32 _status
     (setq _status (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass audio::SetDevice
  :super ros::object
  :slots ())

(setf (get audio::SetDevice :md5sum-) "b186ee8e91d9946aa891b42b2df849ea")
(setf (get audio::SetDevice :datatype-) "audio/SetDevice")
(setf (get audio::SetDevice :request) audio::SetDeviceRequest)
(setf (get audio::SetDevice :response) audio::SetDeviceResponse)

(defmethod audio::SetDeviceRequest
  (:response () (instance audio::SetDeviceResponse :init)))

(setf (get audio::SetDeviceRequest :md5sum-) "b186ee8e91d9946aa891b42b2df849ea")
(setf (get audio::SetDeviceRequest :datatype-) "audio/SetDeviceRequest")
(setf (get audio::SetDeviceRequest :definition-)
      "# 设备选择服务
# 用于麦克风设备选择: /zj_humanoid/audio/microphone/select_device
# 用于扬声器设备选择: /zj_humanoid/audio/speaker/select_device

# Request
string name               # 设备名称

---

# Response
bool success              # 执行是否成功
string message            # 返回消息
int32 status              # 状态码 (200=OK, 400=Bad Request, 404=Not Found, 500=Internal Error)

")

(setf (get audio::SetDeviceResponse :md5sum-) "b186ee8e91d9946aa891b42b2df849ea")
(setf (get audio::SetDeviceResponse :datatype-) "audio/SetDeviceResponse")
(setf (get audio::SetDeviceResponse :definition-)
      "# 设备选择服务
# 用于麦克风设备选择: /zj_humanoid/audio/microphone/select_device
# 用于扬声器设备选择: /zj_humanoid/audio/speaker/select_device

# Request
string name               # 设备名称

---

# Response
bool success              # 执行是否成功
string message            # 返回消息
int32 status              # 状态码 (200=OK, 400=Bad Request, 404=Not Found, 500=Internal Error)

")



(provide :audio/SetDevice "b186ee8e91d9946aa891b42b2df849ea")


