;; Auto-generated. Do not edit!


(when (boundp 'audio::SpeakerStop)
  (if (not (find-package "AUDIO"))
    (make-package "AUDIO"))
  (shadow 'SpeakerStop (find-package "AUDIO")))
(unless (find-package "AUDIO::SPEAKERSTOP")
  (make-package "AUDIO::SPEAKERSTOP"))
(unless (find-package "AUDIO::SPEAKERSTOPREQUEST")
  (make-package "AUDIO::SPEAKERSTOPREQUEST"))
(unless (find-package "AUDIO::SPEAKERSTOPRESPONSE")
  (make-package "AUDIO::SPEAKERSTOPRESPONSE"))

(in-package "ROS")





(defclass audio::SpeakerStopRequest
  :super ros::object
  :slots ())

(defmethod audio::SpeakerStopRequest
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

(defclass audio::SpeakerStopResponse
  :super ros::object
  :slots (_success _message ))

(defmethod audio::SpeakerStopResponse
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

(defclass audio::SpeakerStop
  :super ros::object
  :slots ())

(setf (get audio::SpeakerStop :md5sum-) "937c9679a518e3a18d831e57125ea522")
(setf (get audio::SpeakerStop :datatype-) "audio/SpeakerStop")
(setf (get audio::SpeakerStop :request) audio::SpeakerStopRequest)
(setf (get audio::SpeakerStop :response) audio::SpeakerStopResponse)

(defmethod audio::SpeakerStopRequest
  (:response () (instance audio::SpeakerStopResponse :init)))

(setf (get audio::SpeakerStopRequest :md5sum-) "937c9679a518e3a18d831e57125ea522")
(setf (get audio::SpeakerStopRequest :datatype-) "audio/SpeakerStopRequest")
(setf (get audio::SpeakerStopRequest :definition-)
      "# 停止播放服务 - 清空播放队列并停止当前播放
# 服务名: /zj_humanoid/audio/speaker/stop
# 用途: TTS等上游在发送新一轮音频前调用，实现打断式播放

# Request (空)

---

# Response
bool success              # 执行是否成功
string message            # 返回消息

")

(setf (get audio::SpeakerStopResponse :md5sum-) "937c9679a518e3a18d831e57125ea522")
(setf (get audio::SpeakerStopResponse :datatype-) "audio/SpeakerStopResponse")
(setf (get audio::SpeakerStopResponse :definition-)
      "# 停止播放服务 - 清空播放队列并停止当前播放
# 服务名: /zj_humanoid/audio/speaker/stop
# 用途: TTS等上游在发送新一轮音频前调用，实现打断式播放

# Request (空)

---

# Response
bool success              # 执行是否成功
string message            # 返回消息

")



(provide :audio/SpeakerStop "937c9679a518e3a18d831e57125ea522")


