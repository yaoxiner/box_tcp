; Auto-generated. Do not edit!


(cl:in-package audio-msg)


;//! \htmlinclude LLMChatGoal.msg.html

(cl:defclass <LLMChatGoal> (roslisp-msg-protocol:ros-message)
  ((raw_input
    :reader raw_input
    :initarg :raw_input
    :type cl:string
    :initform "")
   (context_id
    :reader context_id
    :initarg :context_id
    :type cl:string
    :initform "")
   (enable_speaker
    :reader enable_speaker
    :initarg :enable_speaker
    :type cl:boolean
    :initform cl:nil)
   (llm_profile
    :reader llm_profile
    :initarg :llm_profile
    :type cl:string
    :initform ""))
)

(cl:defclass LLMChatGoal (<LLMChatGoal>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LLMChatGoal>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LLMChatGoal)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name audio-msg:<LLMChatGoal> is deprecated: use audio-msg:LLMChatGoal instead.")))

(cl:ensure-generic-function 'raw_input-val :lambda-list '(m))
(cl:defmethod raw_input-val ((m <LLMChatGoal>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:raw_input-val is deprecated.  Use audio-msg:raw_input instead.")
  (raw_input m))

(cl:ensure-generic-function 'context_id-val :lambda-list '(m))
(cl:defmethod context_id-val ((m <LLMChatGoal>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:context_id-val is deprecated.  Use audio-msg:context_id instead.")
  (context_id m))

(cl:ensure-generic-function 'enable_speaker-val :lambda-list '(m))
(cl:defmethod enable_speaker-val ((m <LLMChatGoal>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:enable_speaker-val is deprecated.  Use audio-msg:enable_speaker instead.")
  (enable_speaker m))

(cl:ensure-generic-function 'llm_profile-val :lambda-list '(m))
(cl:defmethod llm_profile-val ((m <LLMChatGoal>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:llm_profile-val is deprecated.  Use audio-msg:llm_profile instead.")
  (llm_profile m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LLMChatGoal>) ostream)
  "Serializes a message object of type '<LLMChatGoal>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'raw_input))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'raw_input))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'context_id))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'context_id))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'enable_speaker) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'llm_profile))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'llm_profile))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LLMChatGoal>) istream)
  "Deserializes a message object of type '<LLMChatGoal>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'raw_input) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'raw_input) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'context_id) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'context_id) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:setf (cl:slot-value msg 'enable_speaker) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'llm_profile) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'llm_profile) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LLMChatGoal>)))
  "Returns string type for a message object of type '<LLMChatGoal>"
  "audio/LLMChatGoal")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LLMChatGoal)))
  "Returns string type for a message object of type 'LLMChatGoal"
  "audio/LLMChatGoal")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LLMChatGoal>)))
  "Returns md5sum for a message object of type '<LLMChatGoal>"
  "953b4baec2b9e22d8030ff9dfabc33f2")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LLMChatGoal)))
  "Returns md5sum for a message object of type 'LLMChatGoal"
  "953b4baec2b9e22d8030ff9dfabc33f2")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LLMChatGoal>)))
  "Returns full string definition for message of type '<LLMChatGoal>"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%# Request~%string raw_input         # 原始输入文本~%string context_id        # 会话上下文ID~%bool enable_speaker      # 是否输出到喇叭~%string llm_profile       # 单轮LLM profile，可为空~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LLMChatGoal)))
  "Returns full string definition for message of type 'LLMChatGoal"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%# Request~%string raw_input         # 原始输入文本~%string context_id        # 会话上下文ID~%bool enable_speaker      # 是否输出到喇叭~%string llm_profile       # 单轮LLM profile，可为空~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LLMChatGoal>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'raw_input))
     4 (cl:length (cl:slot-value msg 'context_id))
     1
     4 (cl:length (cl:slot-value msg 'llm_profile))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LLMChatGoal>))
  "Converts a ROS message object to a list"
  (cl:list 'LLMChatGoal
    (cl:cons ':raw_input (raw_input msg))
    (cl:cons ':context_id (context_id msg))
    (cl:cons ':enable_speaker (enable_speaker msg))
    (cl:cons ':llm_profile (llm_profile msg))
))
