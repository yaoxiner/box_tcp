;; Auto-generated. Do not edit!


(when (boundp 'audio::ASRResult)
  (if (not (find-package "AUDIO"))
    (make-package "AUDIO"))
  (shadow 'ASRResult (find-package "AUDIO")))
(unless (find-package "AUDIO::ASRRESULT")
  (make-package "AUDIO::ASRRESULT"))

(in-package "ROS")
;;//! \htmlinclude ASRResult.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass audio::ASRResult
  :super ros::object
  :slots (_header _session_id _text _lid_lang _language _is_final _source_topic ))

(defmethod audio::ASRResult
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:session_id __session_id) "")
    ((:text __text) "")
    ((:lid_lang __lid_lang) "")
    ((:language __language) "")
    ((:is_final __is_final) nil)
    ((:source_topic __source_topic) "")
    )
   (send-super :init)
   (setq _header __header)
   (setq _session_id (string __session_id))
   (setq _text (string __text))
   (setq _lid_lang (string __lid_lang))
   (setq _language (string __language))
   (setq _is_final __is_final)
   (setq _source_topic (string __source_topic))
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
  (:text
   (&optional __text)
   (if __text (setq _text __text)) _text)
  (:lid_lang
   (&optional __lid_lang)
   (if __lid_lang (setq _lid_lang __lid_lang)) _lid_lang)
  (:language
   (&optional __language)
   (if __language (setq _language __language)) _language)
  (:is_final
   (&optional (__is_final :null))
   (if (not (eq __is_final :null)) (setq _is_final __is_final)) _is_final)
  (:source_topic
   (&optional __source_topic)
   (if __source_topic (setq _source_topic __source_topic)) _source_topic)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; string _session_id
    4 (length _session_id)
    ;; string _text
    4 (length _text)
    ;; string _lid_lang
    4 (length _lid_lang)
    ;; string _language
    4 (length _language)
    ;; bool _is_final
    1
    ;; string _source_topic
    4 (length _source_topic)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; string _session_id
       (write-long (length _session_id) s) (princ _session_id s)
     ;; string _text
       (write-long (length _text) s) (princ _text s)
     ;; string _lid_lang
       (write-long (length _lid_lang) s) (princ _lid_lang s)
     ;; string _language
       (write-long (length _language) s) (princ _language s)
     ;; bool _is_final
       (if _is_final (write-byte -1 s) (write-byte 0 s))
     ;; string _source_topic
       (write-long (length _source_topic) s) (princ _source_topic s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; string _session_id
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _session_id (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _text
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _text (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _lid_lang
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _lid_lang (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _language
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _language (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; bool _is_final
     (setq _is_final (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _source_topic
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _source_topic (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get audio::ASRResult :md5sum-) "2a0522a20c060af03f7c239851ed01d8")
(setf (get audio::ASRResult :datatype-) "audio/ASRResult")
(setf (get audio::ASRResult :definition-)
      "# 结构化 ASR 最终结果
std_msgs/Header header
string session_id
string text
string lid_lang
string language
bool is_final
string source_topic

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



(provide :audio/ASRResult "2a0522a20c060af03f7c239851ed01d8")


