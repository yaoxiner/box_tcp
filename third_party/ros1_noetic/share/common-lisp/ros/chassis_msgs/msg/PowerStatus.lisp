; Auto-generated. Do not edit!


(cl:in-package chassis_msgs-msg)


;//! \htmlinclude PowerStatus.msg.html

(cl:defclass <PowerStatus> (roslisp-msg-protocol:ros-message)
  ((power_rail_enable_bits
    :reader power_rail_enable_bits
    :initarg :power_rail_enable_bits
    :type cl:string
    :initform "")
   (power_rail_except_bits
    :reader power_rail_except_bits
    :initarg :power_rail_except_bits
    :type cl:string
    :initform "")
   (power_rail_voltage
    :reader power_rail_voltage
    :initarg :power_rail_voltage
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0))
   (charge_port_open
    :reader charge_port_open
    :initarg :charge_port_open
    :type cl:boolean
    :initform cl:nil)
   (charge_port_connected
    :reader charge_port_connected
    :initarg :charge_port_connected
    :type cl:boolean
    :initform cl:nil)
   (battery_charging_status
    :reader battery_charging_status
    :initarg :battery_charging_status
    :type cl:integer
    :initform 0)
   (battery_voltage
    :reader battery_voltage
    :initarg :battery_voltage
    :type cl:float
    :initform 0.0)
   (battery_current
    :reader battery_current
    :initarg :battery_current
    :type cl:float
    :initform 0.0)
   (battery_quantity
    :reader battery_quantity
    :initarg :battery_quantity
    :type cl:float
    :initform 0.0)
   (power_box_temperature
    :reader power_box_temperature
    :initarg :power_box_temperature
    :type (cl:vector cl:integer)
   :initform (cl:make-array 0 :element-type 'cl:integer :initial-element 0))
   (power_manager_error_code
    :reader power_manager_error_code
    :initarg :power_manager_error_code
    :type cl:integer
    :initform 0))
)

(cl:defclass PowerStatus (<PowerStatus>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <PowerStatus>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'PowerStatus)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name chassis_msgs-msg:<PowerStatus> is deprecated: use chassis_msgs-msg:PowerStatus instead.")))

(cl:ensure-generic-function 'power_rail_enable_bits-val :lambda-list '(m))
(cl:defmethod power_rail_enable_bits-val ((m <PowerStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:power_rail_enable_bits-val is deprecated.  Use chassis_msgs-msg:power_rail_enable_bits instead.")
  (power_rail_enable_bits m))

(cl:ensure-generic-function 'power_rail_except_bits-val :lambda-list '(m))
(cl:defmethod power_rail_except_bits-val ((m <PowerStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:power_rail_except_bits-val is deprecated.  Use chassis_msgs-msg:power_rail_except_bits instead.")
  (power_rail_except_bits m))

(cl:ensure-generic-function 'power_rail_voltage-val :lambda-list '(m))
(cl:defmethod power_rail_voltage-val ((m <PowerStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:power_rail_voltage-val is deprecated.  Use chassis_msgs-msg:power_rail_voltage instead.")
  (power_rail_voltage m))

(cl:ensure-generic-function 'charge_port_open-val :lambda-list '(m))
(cl:defmethod charge_port_open-val ((m <PowerStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:charge_port_open-val is deprecated.  Use chassis_msgs-msg:charge_port_open instead.")
  (charge_port_open m))

(cl:ensure-generic-function 'charge_port_connected-val :lambda-list '(m))
(cl:defmethod charge_port_connected-val ((m <PowerStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:charge_port_connected-val is deprecated.  Use chassis_msgs-msg:charge_port_connected instead.")
  (charge_port_connected m))

(cl:ensure-generic-function 'battery_charging_status-val :lambda-list '(m))
(cl:defmethod battery_charging_status-val ((m <PowerStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:battery_charging_status-val is deprecated.  Use chassis_msgs-msg:battery_charging_status instead.")
  (battery_charging_status m))

(cl:ensure-generic-function 'battery_voltage-val :lambda-list '(m))
(cl:defmethod battery_voltage-val ((m <PowerStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:battery_voltage-val is deprecated.  Use chassis_msgs-msg:battery_voltage instead.")
  (battery_voltage m))

(cl:ensure-generic-function 'battery_current-val :lambda-list '(m))
(cl:defmethod battery_current-val ((m <PowerStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:battery_current-val is deprecated.  Use chassis_msgs-msg:battery_current instead.")
  (battery_current m))

(cl:ensure-generic-function 'battery_quantity-val :lambda-list '(m))
(cl:defmethod battery_quantity-val ((m <PowerStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:battery_quantity-val is deprecated.  Use chassis_msgs-msg:battery_quantity instead.")
  (battery_quantity m))

(cl:ensure-generic-function 'power_box_temperature-val :lambda-list '(m))
(cl:defmethod power_box_temperature-val ((m <PowerStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:power_box_temperature-val is deprecated.  Use chassis_msgs-msg:power_box_temperature instead.")
  (power_box_temperature m))

(cl:ensure-generic-function 'power_manager_error_code-val :lambda-list '(m))
(cl:defmethod power_manager_error_code-val ((m <PowerStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:power_manager_error_code-val is deprecated.  Use chassis_msgs-msg:power_manager_error_code instead.")
  (power_manager_error_code m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <PowerStatus>) ostream)
  "Serializes a message object of type '<PowerStatus>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'power_rail_enable_bits))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'power_rail_enable_bits))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'power_rail_except_bits))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'power_rail_except_bits))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'power_rail_voltage))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-double-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream)))
   (cl:slot-value msg 'power_rail_voltage))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'charge_port_open) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'charge_port_connected) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'battery_charging_status)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'battery_charging_status)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'battery_charging_status)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'battery_charging_status)) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'battery_voltage))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'battery_current))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'battery_quantity))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'power_box_temperature))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let* ((signed ele) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    ))
   (cl:slot-value msg 'power_box_temperature))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'power_manager_error_code)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'power_manager_error_code)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'power_manager_error_code)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'power_manager_error_code)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <PowerStatus>) istream)
  "Deserializes a message object of type '<PowerStatus>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'power_rail_enable_bits) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'power_rail_enable_bits) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'power_rail_except_bits) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'power_rail_except_bits) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'power_rail_voltage) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'power_rail_voltage)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-double-float-bits bits))))))
    (cl:setf (cl:slot-value msg 'charge_port_open) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'charge_port_connected) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'battery_charging_status)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'battery_charging_status)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'battery_charging_status)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'battery_charging_status)) (cl:read-byte istream))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'battery_voltage) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'battery_current) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'battery_quantity) (roslisp-utils:decode-single-float-bits bits)))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'power_box_temperature) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'power_box_temperature)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:aref vals i) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296)))))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'power_manager_error_code)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'power_manager_error_code)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'power_manager_error_code)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'power_manager_error_code)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<PowerStatus>)))
  "Returns string type for a message object of type '<PowerStatus>"
  "chassis_msgs/PowerStatus")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PowerStatus)))
  "Returns string type for a message object of type 'PowerStatus"
  "chassis_msgs/PowerStatus")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<PowerStatus>)))
  "Returns md5sum for a message object of type '<PowerStatus>"
  "eeb8bfaecc8cb62278609190d60d1d53")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'PowerStatus)))
  "Returns md5sum for a message object of type 'PowerStatus"
  "eeb8bfaecc8cb62278609190d60d1d53")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<PowerStatus>)))
  "Returns full string definition for message of type '<PowerStatus>"
  (cl:format cl:nil "# PowerStatus.msg：电源状态核心数据（被 PowerStatusStamped 嵌套）~%~%# 电源轨使能位（字符串格式，如 \"0b1111\" 或自定义编码）~%string power_rail_enable_bits~%# 电源轨异常位（字符串格式，如 \"0b0000\" 或自定义编码）~%string power_rail_except_bits~%# 各电源轨电压值（数组，单位：V）~%float64[] power_rail_voltage~%~%# 充电口状态~%bool charge_port_open        # 充电口打开状态（true=打开，false=关闭）~%bool charge_port_connected   # 充电桩连接状态（true=已连接，false=未连接）~%~%# 电池状态~%uint32 battery_charging_status  # 充电状态：0=未充电，1=正在充电，2=充电完成~%float32 battery_voltage         # 电池电压（单位：V）~%float32 battery_current         # 电池电流（单位：A；放电为正，充电为负）~%float32 battery_quantity        # 剩余电量百分比（0.0~~1.0 对应 0%~~100%）~%~%# 电控盒温度（数组，单位：℃；支持多个温度传感器）~%int32[] power_box_temperature~%~%# 电源管理模块错误码（0=无错误，非0=对应错误类型）~%uint32 power_manager_error_code~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'PowerStatus)))
  "Returns full string definition for message of type 'PowerStatus"
  (cl:format cl:nil "# PowerStatus.msg：电源状态核心数据（被 PowerStatusStamped 嵌套）~%~%# 电源轨使能位（字符串格式，如 \"0b1111\" 或自定义编码）~%string power_rail_enable_bits~%# 电源轨异常位（字符串格式，如 \"0b0000\" 或自定义编码）~%string power_rail_except_bits~%# 各电源轨电压值（数组，单位：V）~%float64[] power_rail_voltage~%~%# 充电口状态~%bool charge_port_open        # 充电口打开状态（true=打开，false=关闭）~%bool charge_port_connected   # 充电桩连接状态（true=已连接，false=未连接）~%~%# 电池状态~%uint32 battery_charging_status  # 充电状态：0=未充电，1=正在充电，2=充电完成~%float32 battery_voltage         # 电池电压（单位：V）~%float32 battery_current         # 电池电流（单位：A；放电为正，充电为负）~%float32 battery_quantity        # 剩余电量百分比（0.0~~1.0 对应 0%~~100%）~%~%# 电控盒温度（数组，单位：℃；支持多个温度传感器）~%int32[] power_box_temperature~%~%# 电源管理模块错误码（0=无错误，非0=对应错误类型）~%uint32 power_manager_error_code~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <PowerStatus>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'power_rail_enable_bits))
     4 (cl:length (cl:slot-value msg 'power_rail_except_bits))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'power_rail_voltage) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 8)))
     1
     1
     4
     4
     4
     4
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'power_box_temperature) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <PowerStatus>))
  "Converts a ROS message object to a list"
  (cl:list 'PowerStatus
    (cl:cons ':power_rail_enable_bits (power_rail_enable_bits msg))
    (cl:cons ':power_rail_except_bits (power_rail_except_bits msg))
    (cl:cons ':power_rail_voltage (power_rail_voltage msg))
    (cl:cons ':charge_port_open (charge_port_open msg))
    (cl:cons ':charge_port_connected (charge_port_connected msg))
    (cl:cons ':battery_charging_status (battery_charging_status msg))
    (cl:cons ':battery_voltage (battery_voltage msg))
    (cl:cons ':battery_current (battery_current msg))
    (cl:cons ':battery_quantity (battery_quantity msg))
    (cl:cons ':power_box_temperature (power_box_temperature msg))
    (cl:cons ':power_manager_error_code (power_manager_error_code msg))
))
