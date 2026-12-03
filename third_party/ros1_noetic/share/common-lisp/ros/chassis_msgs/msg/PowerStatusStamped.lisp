; Auto-generated. Do not edit!


(cl:in-package chassis_msgs-msg)


;//! \htmlinclude PowerStatusStamped.msg.html

(cl:defclass <PowerStatusStamped> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (status
    :reader status
    :initarg :status
    :type chassis_msgs-msg:PowerStatus
    :initform (cl:make-instance 'chassis_msgs-msg:PowerStatus)))
)

(cl:defclass PowerStatusStamped (<PowerStatusStamped>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <PowerStatusStamped>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'PowerStatusStamped)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name chassis_msgs-msg:<PowerStatusStamped> is deprecated: use chassis_msgs-msg:PowerStatusStamped instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <PowerStatusStamped>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:header-val is deprecated.  Use chassis_msgs-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'status-val :lambda-list '(m))
(cl:defmethod status-val ((m <PowerStatusStamped>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:status-val is deprecated.  Use chassis_msgs-msg:status instead.")
  (status m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <PowerStatusStamped>) ostream)
  "Serializes a message object of type '<PowerStatusStamped>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'status) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <PowerStatusStamped>) istream)
  "Deserializes a message object of type '<PowerStatusStamped>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'status) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<PowerStatusStamped>)))
  "Returns string type for a message object of type '<PowerStatusStamped>"
  "chassis_msgs/PowerStatusStamped")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PowerStatusStamped)))
  "Returns string type for a message object of type 'PowerStatusStamped"
  "chassis_msgs/PowerStatusStamped")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<PowerStatusStamped>)))
  "Returns md5sum for a message object of type '<PowerStatusStamped>"
  "fb39d0c45530528fb3987f20786902ef")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'PowerStatusStamped)))
  "Returns md5sum for a message object of type 'PowerStatusStamped"
  "fb39d0c45530528fb3987f20786902ef")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<PowerStatusStamped>)))
  "Returns full string definition for message of type '<PowerStatusStamped>"
  (cl:format cl:nil "# PowerStatusStamped.msg：带时间戳和坐标系的电源状态消息~%# 用于ROS话题发布，包含标准头部和核心电源状态数据~%~%# 标准消息头部（必选，包含 seq 序号、stamp 时间戳、frame_id 坐标系）~%std_msgs/Header header~%~%# 核心电源状态数据（嵌套 PowerStatus 消息）~%chassis_msgs/PowerStatus status~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: chassis_msgs/PowerStatus~%# PowerStatus.msg：电源状态核心数据（被 PowerStatusStamped 嵌套）~%~%# 电源轨使能位（字符串格式，如 \"0b1111\" 或自定义编码）~%string power_rail_enable_bits~%# 电源轨异常位（字符串格式，如 \"0b0000\" 或自定义编码）~%string power_rail_except_bits~%# 各电源轨电压值（数组，单位：V）~%float64[] power_rail_voltage~%~%# 充电口状态~%bool charge_port_open        # 充电口打开状态（true=打开，false=关闭）~%bool charge_port_connected   # 充电桩连接状态（true=已连接，false=未连接）~%~%# 电池状态~%uint32 battery_charging_status  # 充电状态：0=未充电，1=正在充电，2=充电完成~%float32 battery_voltage         # 电池电压（单位：V）~%float32 battery_current         # 电池电流（单位：A；放电为正，充电为负）~%float32 battery_quantity        # 剩余电量百分比（0.0~~1.0 对应 0%~~100%）~%~%# 电控盒温度（数组，单位：℃；支持多个温度传感器）~%int32[] power_box_temperature~%~%# 电源管理模块错误码（0=无错误，非0=对应错误类型）~%uint32 power_manager_error_code~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'PowerStatusStamped)))
  "Returns full string definition for message of type 'PowerStatusStamped"
  (cl:format cl:nil "# PowerStatusStamped.msg：带时间戳和坐标系的电源状态消息~%# 用于ROS话题发布，包含标准头部和核心电源状态数据~%~%# 标准消息头部（必选，包含 seq 序号、stamp 时间戳、frame_id 坐标系）~%std_msgs/Header header~%~%# 核心电源状态数据（嵌套 PowerStatus 消息）~%chassis_msgs/PowerStatus status~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: chassis_msgs/PowerStatus~%# PowerStatus.msg：电源状态核心数据（被 PowerStatusStamped 嵌套）~%~%# 电源轨使能位（字符串格式，如 \"0b1111\" 或自定义编码）~%string power_rail_enable_bits~%# 电源轨异常位（字符串格式，如 \"0b0000\" 或自定义编码）~%string power_rail_except_bits~%# 各电源轨电压值（数组，单位：V）~%float64[] power_rail_voltage~%~%# 充电口状态~%bool charge_port_open        # 充电口打开状态（true=打开，false=关闭）~%bool charge_port_connected   # 充电桩连接状态（true=已连接，false=未连接）~%~%# 电池状态~%uint32 battery_charging_status  # 充电状态：0=未充电，1=正在充电，2=充电完成~%float32 battery_voltage         # 电池电压（单位：V）~%float32 battery_current         # 电池电流（单位：A；放电为正，充电为负）~%float32 battery_quantity        # 剩余电量百分比（0.0~~1.0 对应 0%~~100%）~%~%# 电控盒温度（数组，单位：℃；支持多个温度传感器）~%int32[] power_box_temperature~%~%# 电源管理模块错误码（0=无错误，非0=对应错误类型）~%uint32 power_manager_error_code~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <PowerStatusStamped>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'status))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <PowerStatusStamped>))
  "Converts a ROS message object to a list"
  (cl:list 'PowerStatusStamped
    (cl:cons ':header (header msg))
    (cl:cons ':status (status msg))
))
