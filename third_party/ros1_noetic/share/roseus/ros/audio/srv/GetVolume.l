;; Auto-generated. Do not edit!


(when (boundp 'audio::GetVolume)
  (if (not (find-package "AUDIO"))
    (make-package "AUDIO"))
  (shadow 'GetVolume (find-package "AUDIO")))
(unless (find-package "AUDIO::GETVOLUME")
  (make-package "AUDIO::GETVOLUME"))
(unless (find-package "AUDIO::GETVOLUMEREQUEST")
  (make-package "AUDIO::GETVOLUMEREQUEST"))
(unless (find-package "AUDIO::GETVOLUMERESPONSE")
  (make-package "AUDIO::GETVOLUMERESPONSE"))

(in-package "ROS")





(defclass audio::GetVolumeRequest
  :super ros::object
  :slots ())

(defmethod audio::GetVolumeRequest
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

(defclass audio::GetVolumeResponse
  :super ros::object
  :slots (_success _message _status _volume ))

(defmethod audio::GetVolumeResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:status __status) 0)
    ((:volume __volume) 0)
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _status (round __status))
   (setq _volume (round __volume))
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
  (:volume
   (&optional __volume)
   (if __volume (setq _volume __volume)) _volume)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; int32 _status
    4
    ;; int32 _volume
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
     ;; int32 _volume
       (write-long _volume s)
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
   ;; int32 _volume
     (setq _volume (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass audio::GetVolume
  :super ros::object
  :slots ())

(setf (get audio::GetVolume :md5sum-) "cfa78608477ae5a28a40564394f8d50e")
(setf (get audio::GetVolume :datatype-) "audio/GetVolume")
(setf (get audio::GetVolume :request) audio::GetVolumeRequest)
(setf (get audio::GetVolume :response) audio::GetVolumeResponse)

(defmethod audio::GetVolumeRequest
  (:response () (instance audio::GetVolumeResponse :init)))

(setf (get audio::GetVolumeRequest :md5sum-) "cfa78608477ae5a28a40564394f8d50e")
(setf (get audio::GetVolumeRequest :datatype-) "audio/GetVolumeRequest")
(setf (get audio::GetVolumeRequest :definition-)
      "# 音量查询服务
# 服务名: /zj_humanoid/audio/speaker/get_volume

# Request
# 无请求参数

---

# Response
bool success              # 执行是否成功
string message            # 返回消息
int32 status              # 状态码
int32 volume              # 当前音量 (0-100)

")

(setf (get audio::GetVolumeResponse :md5sum-) "cfa78608477ae5a28a40564394f8d50e")
(setf (get audio::GetVolumeResponse :datatype-) "audio/GetVolumeResponse")
(setf (get audio::GetVolumeResponse :definition-)
      "# 音量查询服务
# 服务名: /zj_humanoid/audio/speaker/get_volume

# Request
# 无请求参数

---

# Response
bool success              # 执行是否成功
string message            # 返回消息
int32 status              # 状态码
int32 volume              # 当前音量 (0-100)

")



(provide :audio/GetVolume "cfa78608477ae5a28a40564394f8d50e")


