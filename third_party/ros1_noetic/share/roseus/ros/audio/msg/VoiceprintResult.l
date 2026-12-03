;; Auto-generated. Do not edit!


(when (boundp 'audio::VoiceprintResult)
  (if (not (find-package "AUDIO"))
    (make-package "AUDIO"))
  (shadow 'VoiceprintResult (find-package "AUDIO")))
(unless (find-package "AUDIO::VOICEPRINTRESULT")
  (make-package "AUDIO::VOICEPRINTRESULT"))

(in-package "ROS")
;;//! \htmlinclude VoiceprintResult.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass audio::VoiceprintResult
  :super ros::object
  :slots (_header _recognized _user_id _confidence ))

(defmethod audio::VoiceprintResult
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:recognized __recognized) nil)
    ((:user_id __user_id) "")
    ((:confidence __confidence) 0.0)
    )
   (send-super :init)
   (setq _header __header)
   (setq _recognized __recognized)
   (setq _user_id (string __user_id))
   (setq _confidence (float __confidence))
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:recognized
   (&optional (__recognized :null))
   (if (not (eq __recognized :null)) (setq _recognized __recognized)) _recognized)
  (:user_id
   (&optional __user_id)
   (if __user_id (setq _user_id __user_id)) _user_id)
  (:confidence
   (&optional __confidence)
   (if __confidence (setq _confidence __confidence)) _confidence)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; bool _recognized
    1
    ;; string _user_id
    4 (length _user_id)
    ;; float32 _confidence
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; bool _recognized
       (if _recognized (write-byte -1 s) (write-byte 0 s))
     ;; string _user_id
       (write-long (length _user_id) s) (princ _user_id s)
     ;; float32 _confidence
       (sys::poke _confidence (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; bool _recognized
     (setq _recognized (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _user_id
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _user_id (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float32 _confidence
     (setq _confidence (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get audio::VoiceprintResult :md5sum-) "28df6798831f3bffb0248f71806113e9")
(setf (get audio::VoiceprintResult :datatype-) "audio/VoiceprintResult")
(setf (get audio::VoiceprintResult :definition-)
      "# 声纹识别结果，包含用户身份和偏好信息
std_msgs/Header header   # 标准ROS消息头
bool recognized          # 是否识别成功
string user_id           # 用户唯一标识
float32 confidence       # 识别置信度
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



(provide :audio/VoiceprintResult "28df6798831f3bffb0248f71806113e9")


