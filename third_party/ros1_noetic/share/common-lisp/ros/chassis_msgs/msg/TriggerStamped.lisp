; Auto-generated. Do not edit!


(cl:in-package chassis_msgs-msg)


;//! \htmlinclude TriggerStamped.msg.html

(cl:defclass <TriggerStamped> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (trigger
    :reader trigger
    :initarg :trigger
    :type chassis_msgs-msg:Trigger
    :initform (cl:make-instance 'chassis_msgs-msg:Trigger)))
)

(cl:defclass TriggerStamped (<TriggerStamped>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <TriggerStamped>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'TriggerStamped)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name chassis_msgs-msg:<TriggerStamped> is deprecated: use chassis_msgs-msg:TriggerStamped instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <TriggerStamped>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:header-val is deprecated.  Use chassis_msgs-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'trigger-val :lambda-list '(m))
(cl:defmethod trigger-val ((m <TriggerStamped>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:trigger-val is deprecated.  Use chassis_msgs-msg:trigger instead.")
  (trigger m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <TriggerStamped>) ostream)
  "Serializes a message object of type '<TriggerStamped>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'trigger) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <TriggerStamped>) istream)
  "Deserializes a message object of type '<TriggerStamped>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'trigger) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<TriggerStamped>)))
  "Returns string type for a message object of type '<TriggerStamped>"
  "chassis_msgs/TriggerStamped")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'TriggerStamped)))
  "Returns string type for a message object of type 'TriggerStamped"
  "chassis_msgs/TriggerStamped")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<TriggerStamped>)))
  "Returns md5sum for a message object of type '<TriggerStamped>"
  "319dd2bc33b6e5be7bde9786bebf3aaf")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'TriggerStamped)))
  "Returns md5sum for a message object of type 'TriggerStamped"
  "319dd2bc33b6e5be7bde9786bebf3aaf")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<TriggerStamped>)))
  "Returns full string definition for message of type '<TriggerStamped>"
  (cl:format cl:nil "# TriggerStamped.msg：带时间戳和坐标系的急停触发消息~%# 用于 ROS 话题发布，包含标准头部和核心急停数据~%~%# 标准消息头部（必选：包含序号、时间戳、坐标系）~%std_msgs/Header header~%~%# 核心急停数据（嵌套 Trigger 消息）~%chassis_msgs/Trigger trigger~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: chassis_msgs/Trigger~%# Trigger.msg：急停触发核心数据（被 TriggerStamped 嵌套）~%~%bool trigger          # 车体急停触发状态（true=触发急停，false=正常）~%string trigger_type   # 急停触发类型（如 \"manual\"=手动急停、\"fault\"=故障急停、\"remote\"=远程急停）~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'TriggerStamped)))
  "Returns full string definition for message of type 'TriggerStamped"
  (cl:format cl:nil "# TriggerStamped.msg：带时间戳和坐标系的急停触发消息~%# 用于 ROS 话题发布，包含标准头部和核心急停数据~%~%# 标准消息头部（必选：包含序号、时间戳、坐标系）~%std_msgs/Header header~%~%# 核心急停数据（嵌套 Trigger 消息）~%chassis_msgs/Trigger trigger~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: chassis_msgs/Trigger~%# Trigger.msg：急停触发核心数据（被 TriggerStamped 嵌套）~%~%bool trigger          # 车体急停触发状态（true=触发急停，false=正常）~%string trigger_type   # 急停触发类型（如 \"manual\"=手动急停、\"fault\"=故障急停、\"remote\"=远程急停）~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <TriggerStamped>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'trigger))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <TriggerStamped>))
  "Converts a ROS message object to a list"
  (cl:list 'TriggerStamped
    (cl:cons ':header (header msg))
    (cl:cons ':trigger (trigger msg))
))
