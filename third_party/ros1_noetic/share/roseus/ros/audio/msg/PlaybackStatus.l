;; Auto-generated. Do not edit!


(when (boundp 'audio::PlaybackStatus)
  (if (not (find-package "AUDIO"))
    (make-package "AUDIO"))
  (shadow 'PlaybackStatus (find-package "AUDIO")))
(unless (find-package "AUDIO::PLAYBACKSTATUS")
  (make-package "AUDIO::PLAYBACKSTATUS"))

(in-package "ROS")
;;//! \htmlinclude PlaybackStatus.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(intern "*IDLE*" (find-package "AUDIO::PLAYBACKSTATUS"))
(shadow '*IDLE* (find-package "AUDIO::PLAYBACKSTATUS"))
(defconstant audio::PlaybackStatus::*IDLE* 0)
(intern "*PLAYING*" (find-package "AUDIO::PLAYBACKSTATUS"))
(shadow '*PLAYING* (find-package "AUDIO::PLAYBACKSTATUS"))
(defconstant audio::PlaybackStatus::*PLAYING* 1)
(intern "*STOPPED*" (find-package "AUDIO::PLAYBACKSTATUS"))
(shadow '*STOPPED* (find-package "AUDIO::PLAYBACKSTATUS"))
(defconstant audio::PlaybackStatus::*STOPPED* 2)

(defun audio::PlaybackStatus-to-symbol (const)
  (cond
        ((= const 0) 'audio::PlaybackStatus::*IDLE*)
        ((= const 1) 'audio::PlaybackStatus::*PLAYING*)
        ((= const 2) 'audio::PlaybackStatus::*STOPPED*)
        (t nil)))

(defclass audio::PlaybackStatus
  :super ros::object
  :slots (_header _status _source ))

(defmethod audio::PlaybackStatus
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:status __status) 0)
    ((:source __source) "")
    )
   (send-super :init)
   (setq _header __header)
   (setq _status (round __status))
   (setq _source (string __source))
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:status
   (&optional __status)
   (if __status (setq _status __status)) _status)
  (:source
   (&optional __source)
   (if __source (setq _source __source)) _source)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; uint8 _status
    1
    ;; string _source
    4 (length _source)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; uint8 _status
       (write-byte _status s)
     ;; string _source
       (write-long (length _source) s) (princ _source s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; uint8 _status
     (setq _status (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; string _source
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _source (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get audio::PlaybackStatus :md5sum-) "0c7d313fd56b0cf3197f1937ced5c078")
(setf (get audio::PlaybackStatus :datatype-) "audio/PlaybackStatus")
(setf (get audio::PlaybackStatus :definition-)
      "# 播放状态通知
# 仅在状态变化时发布，上游订阅即可感知播放完成/被打断

std_msgs/Header header
uint8 status              # 播放状态
string source             # 播放源: \"stream\" / \"file\" / \"\"

uint8 IDLE=0              # 空闲 (播放自然结束)
uint8 PLAYING=1           # 正在播放
uint8 STOPPED=2           # 被打断 (stop service 调用)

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



(provide :audio/PlaybackStatus "0c7d313fd56b0cf3197f1937ced5c078")


