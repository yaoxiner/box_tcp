;; Auto-generated. Do not edit!


(when (boundp 'audio::StreamTTSCommand)
  (if (not (find-package "AUDIO"))
    (make-package "AUDIO"))
  (shadow 'StreamTTSCommand (find-package "AUDIO")))
(unless (find-package "AUDIO::STREAMTTSCOMMAND")
  (make-package "AUDIO::STREAMTTSCOMMAND"))

(in-package "ROS")
;;//! \htmlinclude StreamTTSCommand.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass audio::StreamTTSCommand
  :super ros::object
  :slots (_header _session_id _op _text _tts_profile ))

(defmethod audio::StreamTTSCommand
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:session_id __session_id) "")
    ((:op __op) "")
    ((:text __text) "")
    ((:tts_profile __tts_profile) "")
    )
   (send-super :init)
   (setq _header __header)
   (setq _session_id (string __session_id))
   (setq _op (string __op))
   (setq _text (string __text))
   (setq _tts_profile (string __tts_profile))
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:session_id
   (&optional __session_id)
   (if __session_id (setq _session_id __session_id)) _session_id)
  (:op
   (&optional __op)
   (if __op (setq _op __op)) _op)
  (:text
   (&optional __text)
   (if __text (setq _text __text)) _text)
  (:tts_profile
   (&optional __tts_profile)
   (if __tts_profile (setq _tts_profile __tts_profile)) _tts_profile)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; string _session_id
    4 (length _session_id)
    ;; string _op
    4 (length _op)
    ;; string _text
    4 (length _text)
    ;; string _tts_profile
    4 (length _tts_profile)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; string _session_id
       (write-long (length _session_id) s) (princ _session_id s)
     ;; string _op
       (write-long (length _op) s) (princ _op s)
     ;; string _text
       (write-long (length _text) s) (princ _text s)
     ;; string _tts_profile
       (write-long (length _tts_profile) s) (princ _tts_profile s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; string _session_id
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _session_id (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _op
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _op (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _text
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _text (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _tts_profile
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _tts_profile (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get audio::StreamTTSCommand :md5sum-) "0f3de241c13b2d48d06697c8a4ba48f1")
(setf (get audio::StreamTTSCommand :datatype-) "audio/StreamTTSCommand")
(setf (get audio::StreamTTSCommand :definition-)
      "# 流式 TTS 控制命令
std_msgs/Header header
string session_id
string op
string text
string tts_profile

================================================================================
MSG: std_msgs/Header
# Standard metadata for higher-level stamped data types.
# This is generally used to communicate timestamped data 
# in a particular coordinate frame.
# 
# sequence ID: consecutively increasing ID 
uint32 seq
#Two-integer timestamp that is expressed as:
# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')
# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')
# time-handling sugar is provided by the client library
time stamp
#Frame this data is associated with
string frame_id

")



(provide :audio/StreamTTSCommand "0f3de241c13b2d48d06697c8a4ba48f1")


