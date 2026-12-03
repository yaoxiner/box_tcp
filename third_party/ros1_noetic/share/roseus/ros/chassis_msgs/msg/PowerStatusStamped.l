;; Auto-generated. Do not edit!


(when (boundp 'chassis_msgs::PowerStatusStamped)
  (if (not (find-package "CHASSIS_MSGS"))
    (make-package "CHASSIS_MSGS"))
  (shadow 'PowerStatusStamped (find-package "CHASSIS_MSGS")))
(unless (find-package "CHASSIS_MSGS::POWERSTATUSSTAMPED")
  (make-package "CHASSIS_MSGS::POWERSTATUSSTAMPED"))

(in-package "ROS")
;;//! \htmlinclude PowerStatusStamped.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass chassis_msgs::PowerStatusStamped
  :super ros::object
  :slots (_header _status ))

(defmethod chassis_msgs::PowerStatusStamped
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:status __status) (instance chassis_msgs::PowerStatus :init))
    )
   (send-super :init)
   (setq _header __header)
   (setq _status __status)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:status
   (&rest __status)
   (if (keywordp (car __status))
       (send* _status __status)
     (progn
       (if __status (setq _status (car __status)))
       _status)))
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; chassis_msgs/PowerStatus _status
    (send _status :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; chassis_msgs/PowerStatus _status
       (send _status :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; chassis_msgs/PowerStatus _status
     (send _status :deserialize buf ptr-) (incf ptr- (send _status :serialization-length))
   ;;
   self)
  )

(setf (get chassis_msgs::PowerStatusStamped :md5sum-) "fb39d0c45530528fb3987f20786902ef")
(setf (get chassis_msgs::PowerStatusStamped :datatype-) "chassis_msgs/PowerStatusStamped")
(setf (get chassis_msgs::PowerStatusStamped :definition-)
      "# PowerStatusStamped.msg：带时间戳和坐标系的电源状态消息
# 用于ROS话题发布，包含标准头部和核心电源状态数据

# 标准消息头部（必选，包含 seq 序号、stamp 时间戳、frame_id 坐标系）
std_msgs/Header header

# 核心电源状态数据（嵌套 PowerStatus 消息）
chassis_msgs/PowerStatus status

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

================================================================================
MSG: chassis_msgs/PowerStatus
# PowerStatus.msg：电源状态核心数据（被 PowerStatusStamped 嵌套）

# 电源轨使能位（字符串格式，如 \"0b1111\" 或自定义编码）
string power_rail_enable_bits
# 电源轨异常位（字符串格式，如 \"0b0000\" 或自定义编码）
string power_rail_except_bits
# 各电源轨电压值（数组，单位：V）
float64[] power_rail_voltage

# 充电口状态
bool charge_port_open        # 充电口打开状态（true=打开，false=关闭）
bool charge_port_connected   # 充电桩连接状态（true=已连接，false=未连接）

# 电池状态
uint32 battery_charging_status  # 充电状态：0=未充电，1=正在充电，2=充电完成
float32 battery_voltage         # 电池电压（单位：V）
float32 battery_current         # 电池电流（单位：A；放电为正，充电为负）
float32 battery_quantity        # 剩余电量百分比（0.0~1.0 对应 0%~100%）

# 电控盒温度（数组，单位：℃；支持多个温度传感器）
int32[] power_box_temperature

# 电源管理模块错误码（0=无错误，非0=对应错误类型）
uint32 power_manager_error_code
")



(provide :chassis_msgs/PowerStatusStamped "fb39d0c45530528fb3987f20786902ef")


