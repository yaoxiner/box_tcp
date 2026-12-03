; Auto-generated. Do not edit!


(cl:in-package audio-msg)


;//! \htmlinclude AudioData.msg.html

(cl:defclass <AudioData> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (channels
    :reader channels
    :initarg :channels
    :type cl:integer
    :initform 0)
   (sample_rate
    :reader sample_rate
    :initarg :sample_rate
    :type cl:integer
    :initform 0)
   (audio_data
    :reader audio_data
    :initarg :audio_data
    :type (cl:vector cl:fixnum)
   :initform (cl:make-array 0 :element-type 'cl:fixnum :initial-element 0))
   (is_final
    :reader is_final
    :initarg :is_final
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass AudioData (<AudioData>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <AudioData>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'AudioData)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name audio-msg:<AudioData> is deprecated: use audio-msg:AudioData instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <AudioData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:header-val is deprecated.  Use audio-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'channels-val :lambda-list '(m))
(cl:defmethod channels-val ((m <AudioData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:channels-val is deprecated.  Use audio-msg:channels instead.")
  (channels m))

(cl:ensure-generic-function 'sample_rate-val :lambda-list '(m))
(cl:defmethod sample_rate-val ((m <AudioData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:sample_rate-val is deprecated.  Use audio-msg:sample_rate instead.")
  (sample_rate m))

(cl:ensure-generic-function 'audio_data-val :lambda-list '(m))
(cl:defmethod audio_data-val ((m <AudioData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:audio_data-val is deprecated.  Use audio-msg:audio_data instead.")
  (audio_data m))

(cl:ensure-generic-function 'is_final-val :lambda-list '(m))
(cl:defmethod is_final-val ((m <AudioData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:is_final-val is deprecated.  Use audio-msg:is_final instead.")
  (is_final m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <AudioData>) ostream)
  "Serializes a message object of type '<AudioData>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:let* ((signed (cl:slot-value msg 'channels)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'sample_rate)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'audio_data))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let* ((signed ele) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 65536) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    ))
   (cl:slot-value msg 'audio_data))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'is_final) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <AudioData>) istream)
  "Deserializes a message object of type '<AudioData>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'channels) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'sample_rate) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'audio_data) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'audio_data)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:aref vals i) (cl:if (cl:< unsigned 32768) unsigned (cl:- unsigned 65536)))))))
    (cl:setf (cl:slot-value msg 'is_final) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<AudioData>)))
  "Returns string type for a message object of type '<AudioData>"
  "audio/AudioData")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'AudioData)))
  "Returns string type for a message object of type 'AudioData"
  "audio/AudioData")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<AudioData>)))
  "Returns md5sum for a message object of type '<AudioData>"
  "760b4bb7a1b3c34cbb891be4a5144446")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'AudioData)))
  "Returns md5sum for a message object of type 'AudioData"
  "760b4bb7a1b3c34cbb891be4a5144446")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<AudioData>)))
  "Returns full string definition for message of type '<AudioData>"
  (cl:format cl:nil "# 音频数据流消息~%# 用于:~%#   - 麦克风原始音频: /zj_humanoid/audio/microphone/audio_data_raw~%#   - 前端处理后音频: /zj_humanoid/audio/microphone/processed_data~%#   - PCM播放数据流: /zj_humanoid/audio/speaker/pcm_play~%#   - 回采参考数据: /zj_humanoid/audio/speaker/ref_data (AEC用)~%~%std_msgs/Header header    # 标准ROS消息头，包含时间戳和frame_id~%int32 channels            # 声道数~%int32 sample_rate         # 采样率 (Hz)，默认16000，可配置24000~%int16[] audio_data        # 原始PCM音频数据 (16位有符号整数，小端格式)~%bool is_final             # 是否为最后一帧 (流式播放结束标记)~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'AudioData)))
  "Returns full string definition for message of type 'AudioData"
  (cl:format cl:nil "# 音频数据流消息~%# 用于:~%#   - 麦克风原始音频: /zj_humanoid/audio/microphone/audio_data_raw~%#   - 前端处理后音频: /zj_humanoid/audio/microphone/processed_data~%#   - PCM播放数据流: /zj_humanoid/audio/speaker/pcm_play~%#   - 回采参考数据: /zj_humanoid/audio/speaker/ref_data (AEC用)~%~%std_msgs/Header header    # 标准ROS消息头，包含时间戳和frame_id~%int32 channels            # 声道数~%int32 sample_rate         # 采样率 (Hz)，默认16000，可配置24000~%int16[] audio_data        # 原始PCM音频数据 (16位有符号整数，小端格式)~%bool is_final             # 是否为最后一帧 (流式播放结束标记)~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <AudioData>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     4
     4
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'audio_data) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 2)))
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <AudioData>))
  "Converts a ROS message object to a list"
  (cl:list 'AudioData
    (cl:cons ':header (header msg))
    (cl:cons ':channels (channels msg))
    (cl:cons ':sample_rate (sample_rate msg))
    (cl:cons ':audio_data (audio_data msg))
    (cl:cons ':is_final (is_final msg))
))
