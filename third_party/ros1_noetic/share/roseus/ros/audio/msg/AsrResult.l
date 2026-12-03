;; Auto-generated. Do not edit!


(when (boundp 'audio::AsrResult)
  (if (not (find-package "AUDIO"))
    (make-package "AUDIO"))
  (shadow 'AsrResult (find-package "AUDIO")))
(unless (find-package "AUDIO::ASRRESULT")
  (make-package "AUDIO::ASRRESULT"))

(in-package "ROS")
;;//! \htmlinclude AsrResult.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass audio::AsrResult
  :super ros::object
  :slots (_header _text _is_final _confidence _language ))

(defmethod audio::AsrResult
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:text __text) "")
    ((:is_final __is_final) nil)
    ((:confidence __confidence) 0.0)
    ((:language __language) "")
    )
   (send-super :init)
   (setq _header __header)
   (setq _text (string __text))
   (setq _is_final __is_final)
   (setq _confidence (float __confidence))
   (setq _language (string __language))
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:text
   (&optional __text)
   (if __text (setq _text __text)) _text)
  (:is_final
   (&optional (__is_final :null))
   (if (not (eq __is_final :null)) (setq _is_final __is_final)) _is_final)
  (:confidence
   (&optional __confidence)
   (if __confidence (setq _confidence __confidence)) _confidence)
  (:language
   (&optional __language)
   (if __language (setq _language __language)) _language)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; string _text
    4 (length _text)
    ;; bool _is_final
    1
    ;; float32 _confidence
    4
    ;; string _language
    4 (length _language)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; string _text
       (write-long (length _text) s) (princ _text s)
     ;; bool _is_final
       (if _is_final (write-byte -1 s) (write-byte 0 s))
     ;; float32 _confidence
       (sys::poke _confidence (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; string _language
       (write-long (length _language) s) (princ _language s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; string _text
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _text (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; bool _is_final
     (setq _is_final (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; float32 _confidence
     (setq _confidence (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; string _language
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _language (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get audio::AsrResult :md5sum-) "ed4358b681fe5f81ba1a0e9dd265f13b")
(setf (get audio::AsrResult :datatype-) "audio/AsrResult")
(setf (get audio::AsrResult :definition-)
      "# 语音识别文本结果流
std_msgs/Header header   # 标准ROS消息头
string text              # 识别文本
bool is_final            # 是否为最后一帧           
float32 confidence       # 文本置信度
string language          # 检测到的语言(zh/en/yue/ja/ko)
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



(provide :audio/AsrResult "ed4358b681fe5f81ba1a0e9dd265f13b")


