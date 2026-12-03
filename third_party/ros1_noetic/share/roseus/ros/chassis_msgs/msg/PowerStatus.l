;; Auto-generated. Do not edit!


(when (boundp 'chassis_msgs::PowerStatus)
  (if (not (find-package "CHASSIS_MSGS"))
    (make-package "CHASSIS_MSGS"))
  (shadow 'PowerStatus (find-package "CHASSIS_MSGS")))
(unless (find-package "CHASSIS_MSGS::POWERSTATUS")
  (make-package "CHASSIS_MSGS::POWERSTATUS"))

(in-package "ROS")
;;//! \htmlinclude PowerStatus.msg.html


(defclass chassis_msgs::PowerStatus
  :super ros::object
  :slots (_power_rail_enable_bits _power_rail_except_bits _power_rail_voltage _charge_port_open _charge_port_connected _battery_charging_status _battery_voltage _battery_current _battery_quantity _power_box_temperature _power_manager_error_code ))

(defmethod chassis_msgs::PowerStatus
  (:init
   (&key
    ((:power_rail_enable_bits __power_rail_enable_bits) "")
    ((:power_rail_except_bits __power_rail_except_bits) "")
    ((:power_rail_voltage __power_rail_voltage) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:charge_port_open __charge_port_open) nil)
    ((:charge_port_connected __charge_port_connected) nil)
    ((:battery_charging_status __battery_charging_status) 0)
    ((:battery_voltage __battery_voltage) 0.0)
    ((:battery_current __battery_current) 0.0)
    ((:battery_quantity __battery_quantity) 0.0)
    ((:power_box_temperature __power_box_temperature) (make-array 0 :initial-element 0 :element-type :integer))
    ((:power_manager_error_code __power_manager_error_code) 0)
    )
   (send-super :init)
   (setq _power_rail_enable_bits (string __power_rail_enable_bits))
   (setq _power_rail_except_bits (string __power_rail_except_bits))
   (setq _power_rail_voltage __power_rail_voltage)
   (setq _charge_port_open __charge_port_open)
   (setq _charge_port_connected __charge_port_connected)
   (setq _battery_charging_status (round __battery_charging_status))
   (setq _battery_voltage (float __battery_voltage))
   (setq _battery_current (float __battery_current))
   (setq _battery_quantity (float __battery_quantity))
   (setq _power_box_temperature __power_box_temperature)
   (setq _power_manager_error_code (round __power_manager_error_code))
   self)
  (:power_rail_enable_bits
   (&optional __power_rail_enable_bits)
   (if __power_rail_enable_bits (setq _power_rail_enable_bits __power_rail_enable_bits)) _power_rail_enable_bits)
  (:power_rail_except_bits
   (&optional __power_rail_except_bits)
   (if __power_rail_except_bits (setq _power_rail_except_bits __power_rail_except_bits)) _power_rail_except_bits)
  (:power_rail_voltage
   (&optional __power_rail_voltage)
   (if __power_rail_voltage (setq _power_rail_voltage __power_rail_voltage)) _power_rail_voltage)
  (:charge_port_open
   (&optional (__charge_port_open :null))
   (if (not (eq __charge_port_open :null)) (setq _charge_port_open __charge_port_open)) _charge_port_open)
  (:charge_port_connected
   (&optional (__charge_port_connected :null))
   (if (not (eq __charge_port_connected :null)) (setq _charge_port_connected __charge_port_connected)) _charge_port_connected)
  (:battery_charging_status
   (&optional __battery_charging_status)
   (if __battery_charging_status (setq _battery_charging_status __battery_charging_status)) _battery_charging_status)
  (:battery_voltage
   (&optional __battery_voltage)
   (if __battery_voltage (setq _battery_voltage __battery_voltage)) _battery_voltage)
  (:battery_current
   (&optional __battery_current)
   (if __battery_current (setq _battery_current __battery_current)) _battery_current)
  (:battery_quantity
   (&optional __battery_quantity)
   (if __battery_quantity (setq _battery_quantity __battery_quantity)) _battery_quantity)
  (:power_box_temperature
   (&optional __power_box_temperature)
   (if __power_box_temperature (setq _power_box_temperature __power_box_temperature)) _power_box_temperature)
  (:power_manager_error_code
   (&optional __power_manager_error_code)
   (if __power_manager_error_code (setq _power_manager_error_code __power_manager_error_code)) _power_manager_error_code)
  (:serialization-length
   ()
   (+
    ;; string _power_rail_enable_bits
    4 (length _power_rail_enable_bits)
    ;; string _power_rail_except_bits
    4 (length _power_rail_except_bits)
    ;; float64[] _power_rail_voltage
    (* 8    (length _power_rail_voltage)) 4
    ;; bool _charge_port_open
    1
    ;; bool _charge_port_connected
    1
    ;; uint32 _battery_charging_status
    4
    ;; float32 _battery_voltage
    4
    ;; float32 _battery_current
    4
    ;; float32 _battery_quantity
    4
    ;; int32[] _power_box_temperature
    (* 4    (length _power_box_temperature)) 4
    ;; uint32 _power_manager_error_code
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _power_rail_enable_bits
       (write-long (length _power_rail_enable_bits) s) (princ _power_rail_enable_bits s)
     ;; string _power_rail_except_bits
       (write-long (length _power_rail_except_bits) s) (princ _power_rail_except_bits s)
     ;; float64[] _power_rail_voltage
     (write-long (length _power_rail_voltage) s)
     (dotimes (i (length _power_rail_voltage))
       (sys::poke (elt _power_rail_voltage i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; bool _charge_port_open
       (if _charge_port_open (write-byte -1 s) (write-byte 0 s))
     ;; bool _charge_port_connected
       (if _charge_port_connected (write-byte -1 s) (write-byte 0 s))
     ;; uint32 _battery_charging_status
       (write-long _battery_charging_status s)
     ;; float32 _battery_voltage
       (sys::poke _battery_voltage (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _battery_current
       (sys::poke _battery_current (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _battery_quantity
       (sys::poke _battery_quantity (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; int32[] _power_box_temperature
     (write-long (length _power_box_temperature) s)
     (dotimes (i (length _power_box_temperature))
       (write-long (elt _power_box_temperature i) s)
       )
     ;; uint32 _power_manager_error_code
       (write-long _power_manager_error_code s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _power_rail_enable_bits
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _power_rail_enable_bits (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _power_rail_except_bits
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _power_rail_except_bits (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float64[] _power_rail_voltage
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _power_rail_voltage (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _power_rail_voltage i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;; bool _charge_port_open
     (setq _charge_port_open (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _charge_port_connected
     (setq _charge_port_connected (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; uint32 _battery_charging_status
     (setq _battery_charging_status (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; float32 _battery_voltage
     (setq _battery_voltage (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _battery_current
     (setq _battery_current (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _battery_quantity
     (setq _battery_quantity (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; int32[] _power_box_temperature
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _power_box_temperature (instantiate integer-vector n))
     (dotimes (i n)
     (setf (elt _power_box_temperature i) (sys::peek buf ptr- :integer)) (incf ptr- 4)
     ))
   ;; uint32 _power_manager_error_code
     (setq _power_manager_error_code (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get chassis_msgs::PowerStatus :md5sum-) "eeb8bfaecc8cb62278609190d60d1d53")
(setf (get chassis_msgs::PowerStatus :datatype-) "chassis_msgs/PowerStatus")
(setf (get chassis_msgs::PowerStatus :definition-)
      "# PowerStatus.msg：电源状态核心数据（被 PowerStatusStamped 嵌套）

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



(provide :chassis_msgs/PowerStatus "eeb8bfaecc8cb62278609190d60d1d53")


