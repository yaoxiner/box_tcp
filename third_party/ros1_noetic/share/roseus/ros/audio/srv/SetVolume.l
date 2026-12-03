;; Auto-generated. Do not edit!


(when (boundp 'audio::SetVolume)
  (if (not (find-package "AUDIO"))
    (make-package "AUDIO"))
  (shadow 'SetVolume (find-package "AUDIO")))
(unless (find-package "AUDIO::SETVOLUME")
  (make-package "AUDIO::SETVOLUME"))
(unless (find-package "AUDIO::SETVOLUMEREQUEST")
  (make-package "AUDIO::SETVOLUMEREQUEST"))
(unless (find-package "AUDIO::SETVOLUMERESPONSE")
  (make-package "AUDIO::SETVOLUMERESPONSE"))

(in-package "ROS")





(defclass audio::SetVolumeRequest
  :super ros::object
  :slots (_volume ))

(defmethod audio::SetVolumeRequest
  (:init
   (&key
    ((:volume __volume) 0)
    )
   (send-super :init)
   (setq _volume (round __volume))
   self)
  (:volume
   (&optional __volume)
   (if __volume (setq _volume __volume)) _volume)
  (:serialization-length
   ()
   (+
    ;; int32 _volume
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _volume
       (write-long _volume s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _volume
     (setq _volume (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass audio::SetVolumeResponse
  :super ros::object
  :slots (_success _message _status ))

(defmethod audio::SetVolumeResponse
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

(defclass audio::SetVolume
  :super ros::object
  :slots ())

(setf (get audio::SetVolume :md5sum-) "3d5ec15a0eb4573be6eef0df51b55871")
(setf (get audio::SetVolume :datatype-) "audio/SetVolume")
(setf (get audio::SetVolume :request) audio::SetVolumeRequest)
(setf (get audio::SetVolume :response) audio::SetVolumeResponse)

(defmethod audio::SetVolumeRequest
  (:response () (instance audio::SetVolumeResponse :init)))

(setf (get audio::SetVolumeRequest :md5sum-) "3d5ec15a0eb4573be6eef0df51b55871")
(setf (get audio::SetVolumeRequest :datatype-) "audio/SetVolumeRequest")
(setf (get audio::SetVolumeRequest :definition-)
      "# 音量设置服务
# 服务名: /zj_humanoid/audio/speaker/set_volume

# Request
int32 volume              # 音量值 (0-100)

---

# Response
bool success              # 执行是否成功
string message            # 返回消息
int32 status              # 状态码

")

(setf (get audio::SetVolumeResponse :md5sum-) "3d5ec15a0eb4573be6eef0df51b55871")
(setf (get audio::SetVolumeResponse :datatype-) "audio/SetVolumeResponse")
(setf (get audio::SetVolumeResponse :definition-)
      "# 音量设置服务
# 服务名: /zj_humanoid/audio/speaker/set_volume

# Request
int32 volume              # 音量值 (0-100)

---

# Response
bool success              # 执行是否成功
string message            # 返回消息
int32 status              # 状态码

")



(provide :audio/SetVolume "3d5ec15a0eb4573be6eef0df51b55871")


