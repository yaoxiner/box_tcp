;; Auto-generated. Do not edit!


(when (boundp 'audio::GetDeviceList)
  (if (not (find-package "AUDIO"))
    (make-package "AUDIO"))
  (shadow 'GetDeviceList (find-package "AUDIO")))
(unless (find-package "AUDIO::GETDEVICELIST")
  (make-package "AUDIO::GETDEVICELIST"))
(unless (find-package "AUDIO::GETDEVICELISTREQUEST")
  (make-package "AUDIO::GETDEVICELISTREQUEST"))
(unless (find-package "AUDIO::GETDEVICELISTRESPONSE")
  (make-package "AUDIO::GETDEVICELISTRESPONSE"))

(in-package "ROS")





(defclass audio::GetDeviceListRequest
  :super ros::object
  :slots ())

(defmethod audio::GetDeviceListRequest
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

(defclass audio::GetDeviceListResponse
  :super ros::object
  :slots (_success _message _status _devicelist ))

(defmethod audio::GetDeviceListResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:status __status) 0)
    ((:devicelist __devicelist) (let (r) (dotimes (i 0) (push "" r)) r))
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _status (round __status))
   (setq _devicelist __devicelist)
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
  (:devicelist
   (&optional __devicelist)
   (if __devicelist (setq _devicelist __devicelist)) _devicelist)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; int32 _status
    4
    ;; string[] _devicelist
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _devicelist)) 4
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
     ;; string[] _devicelist
     (write-long (length _devicelist) s)
     (dolist (elem _devicelist)
       (write-long (length elem) s) (princ elem s)
       )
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
   ;; string[] _devicelist
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _devicelist (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _devicelist i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;;
   self)
  )

(defclass audio::GetDeviceList
  :super ros::object
  :slots ())

(setf (get audio::GetDeviceList :md5sum-) "4c1338c7d1faf1ad82375977cf457a26")
(setf (get audio::GetDeviceList :datatype-) "audio/GetDeviceList")
(setf (get audio::GetDeviceList :request) audio::GetDeviceListRequest)
(setf (get audio::GetDeviceList :response) audio::GetDeviceListResponse)

(defmethod audio::GetDeviceListRequest
  (:response () (instance audio::GetDeviceListResponse :init)))

(setf (get audio::GetDeviceListRequest :md5sum-) "4c1338c7d1faf1ad82375977cf457a26")
(setf (get audio::GetDeviceListRequest :datatype-) "audio/GetDeviceListRequest")
(setf (get audio::GetDeviceListRequest :definition-)
      "# 获取设备列表服务
# 用于麦克风设备列表: /zj_humanoid/audio/microphone/get_devices_list
# 用于扬声器设备列表: /zj_humanoid/audio/speaker/get_devices_list

# Request
# 无请求参数

---

# Response
bool success              # 执行是否成功
string message            # 返回消息
int32 status              # 状态码
string[] devicelist       # 设备列表

")

(setf (get audio::GetDeviceListResponse :md5sum-) "4c1338c7d1faf1ad82375977cf457a26")
(setf (get audio::GetDeviceListResponse :datatype-) "audio/GetDeviceListResponse")
(setf (get audio::GetDeviceListResponse :definition-)
      "# 获取设备列表服务
# 用于麦克风设备列表: /zj_humanoid/audio/microphone/get_devices_list
# 用于扬声器设备列表: /zj_humanoid/audio/speaker/get_devices_list

# Request
# 无请求参数

---

# Response
bool success              # 执行是否成功
string message            # 返回消息
int32 status              # 状态码
string[] devicelist       # 设备列表

")



(provide :audio/GetDeviceList "4c1338c7d1faf1ad82375977cf457a26")


