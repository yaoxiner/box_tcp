// Auto-generated. Do not edit!

// (in-package chassis_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let PowerStatus = require('./PowerStatus.js');
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class PowerStatusStamped {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.status = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('status')) {
        this.status = initObj.status
      }
      else {
        this.status = new PowerStatus();
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type PowerStatusStamped
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [status]
    bufferOffset = PowerStatus.serialize(obj.status, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type PowerStatusStamped
    let len;
    let data = new PowerStatusStamped(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [status]
    data.status = PowerStatus.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    length += PowerStatus.getMessageSize(object.status);
    return length;
  }

  static datatype() {
    // Returns string type for a message object
    return 'chassis_msgs/PowerStatusStamped';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'fb39d0c45530528fb3987f20786902ef';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # PowerStatusStamped.msg：带时间戳和坐标系的电源状态消息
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
    
    # 电源轨使能位（字符串格式，如 "0b1111" 或自定义编码）
    string power_rail_enable_bits
    # 电源轨异常位（字符串格式，如 "0b0000" 或自定义编码）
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
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new PowerStatusStamped(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.status !== undefined) {
      resolved.status = PowerStatus.Resolve(msg.status)
    }
    else {
      resolved.status = new PowerStatus()
    }

    return resolved;
    }
};

module.exports = PowerStatusStamped;
