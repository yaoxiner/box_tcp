// Auto-generated. Do not edit!

// (in-package chassis_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class PowerStatus {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.power_rail_enable_bits = null;
      this.power_rail_except_bits = null;
      this.power_rail_voltage = null;
      this.charge_port_open = null;
      this.charge_port_connected = null;
      this.battery_charging_status = null;
      this.battery_voltage = null;
      this.battery_current = null;
      this.battery_quantity = null;
      this.power_box_temperature = null;
      this.power_manager_error_code = null;
    }
    else {
      if (initObj.hasOwnProperty('power_rail_enable_bits')) {
        this.power_rail_enable_bits = initObj.power_rail_enable_bits
      }
      else {
        this.power_rail_enable_bits = '';
      }
      if (initObj.hasOwnProperty('power_rail_except_bits')) {
        this.power_rail_except_bits = initObj.power_rail_except_bits
      }
      else {
        this.power_rail_except_bits = '';
      }
      if (initObj.hasOwnProperty('power_rail_voltage')) {
        this.power_rail_voltage = initObj.power_rail_voltage
      }
      else {
        this.power_rail_voltage = [];
      }
      if (initObj.hasOwnProperty('charge_port_open')) {
        this.charge_port_open = initObj.charge_port_open
      }
      else {
        this.charge_port_open = false;
      }
      if (initObj.hasOwnProperty('charge_port_connected')) {
        this.charge_port_connected = initObj.charge_port_connected
      }
      else {
        this.charge_port_connected = false;
      }
      if (initObj.hasOwnProperty('battery_charging_status')) {
        this.battery_charging_status = initObj.battery_charging_status
      }
      else {
        this.battery_charging_status = 0;
      }
      if (initObj.hasOwnProperty('battery_voltage')) {
        this.battery_voltage = initObj.battery_voltage
      }
      else {
        this.battery_voltage = 0.0;
      }
      if (initObj.hasOwnProperty('battery_current')) {
        this.battery_current = initObj.battery_current
      }
      else {
        this.battery_current = 0.0;
      }
      if (initObj.hasOwnProperty('battery_quantity')) {
        this.battery_quantity = initObj.battery_quantity
      }
      else {
        this.battery_quantity = 0.0;
      }
      if (initObj.hasOwnProperty('power_box_temperature')) {
        this.power_box_temperature = initObj.power_box_temperature
      }
      else {
        this.power_box_temperature = [];
      }
      if (initObj.hasOwnProperty('power_manager_error_code')) {
        this.power_manager_error_code = initObj.power_manager_error_code
      }
      else {
        this.power_manager_error_code = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type PowerStatus
    // Serialize message field [power_rail_enable_bits]
    bufferOffset = _serializer.string(obj.power_rail_enable_bits, buffer, bufferOffset);
    // Serialize message field [power_rail_except_bits]
    bufferOffset = _serializer.string(obj.power_rail_except_bits, buffer, bufferOffset);
    // Serialize message field [power_rail_voltage]
    bufferOffset = _arraySerializer.float64(obj.power_rail_voltage, buffer, bufferOffset, null);
    // Serialize message field [charge_port_open]
    bufferOffset = _serializer.bool(obj.charge_port_open, buffer, bufferOffset);
    // Serialize message field [charge_port_connected]
    bufferOffset = _serializer.bool(obj.charge_port_connected, buffer, bufferOffset);
    // Serialize message field [battery_charging_status]
    bufferOffset = _serializer.uint32(obj.battery_charging_status, buffer, bufferOffset);
    // Serialize message field [battery_voltage]
    bufferOffset = _serializer.float32(obj.battery_voltage, buffer, bufferOffset);
    // Serialize message field [battery_current]
    bufferOffset = _serializer.float32(obj.battery_current, buffer, bufferOffset);
    // Serialize message field [battery_quantity]
    bufferOffset = _serializer.float32(obj.battery_quantity, buffer, bufferOffset);
    // Serialize message field [power_box_temperature]
    bufferOffset = _arraySerializer.int32(obj.power_box_temperature, buffer, bufferOffset, null);
    // Serialize message field [power_manager_error_code]
    bufferOffset = _serializer.uint32(obj.power_manager_error_code, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type PowerStatus
    let len;
    let data = new PowerStatus(null);
    // Deserialize message field [power_rail_enable_bits]
    data.power_rail_enable_bits = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [power_rail_except_bits]
    data.power_rail_except_bits = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [power_rail_voltage]
    data.power_rail_voltage = _arrayDeserializer.float64(buffer, bufferOffset, null)
    // Deserialize message field [charge_port_open]
    data.charge_port_open = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [charge_port_connected]
    data.charge_port_connected = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [battery_charging_status]
    data.battery_charging_status = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [battery_voltage]
    data.battery_voltage = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [battery_current]
    data.battery_current = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [battery_quantity]
    data.battery_quantity = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [power_box_temperature]
    data.power_box_temperature = _arrayDeserializer.int32(buffer, bufferOffset, null)
    // Deserialize message field [power_manager_error_code]
    data.power_manager_error_code = _deserializer.uint32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.power_rail_enable_bits);
    length += _getByteLength(object.power_rail_except_bits);
    length += 8 * object.power_rail_voltage.length;
    length += 4 * object.power_box_temperature.length;
    return length + 38;
  }

  static datatype() {
    // Returns string type for a message object
    return 'chassis_msgs/PowerStatus';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'eeb8bfaecc8cb62278609190d60d1d53';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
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
    const resolved = new PowerStatus(null);
    if (msg.power_rail_enable_bits !== undefined) {
      resolved.power_rail_enable_bits = msg.power_rail_enable_bits;
    }
    else {
      resolved.power_rail_enable_bits = ''
    }

    if (msg.power_rail_except_bits !== undefined) {
      resolved.power_rail_except_bits = msg.power_rail_except_bits;
    }
    else {
      resolved.power_rail_except_bits = ''
    }

    if (msg.power_rail_voltage !== undefined) {
      resolved.power_rail_voltage = msg.power_rail_voltage;
    }
    else {
      resolved.power_rail_voltage = []
    }

    if (msg.charge_port_open !== undefined) {
      resolved.charge_port_open = msg.charge_port_open;
    }
    else {
      resolved.charge_port_open = false
    }

    if (msg.charge_port_connected !== undefined) {
      resolved.charge_port_connected = msg.charge_port_connected;
    }
    else {
      resolved.charge_port_connected = false
    }

    if (msg.battery_charging_status !== undefined) {
      resolved.battery_charging_status = msg.battery_charging_status;
    }
    else {
      resolved.battery_charging_status = 0
    }

    if (msg.battery_voltage !== undefined) {
      resolved.battery_voltage = msg.battery_voltage;
    }
    else {
      resolved.battery_voltage = 0.0
    }

    if (msg.battery_current !== undefined) {
      resolved.battery_current = msg.battery_current;
    }
    else {
      resolved.battery_current = 0.0
    }

    if (msg.battery_quantity !== undefined) {
      resolved.battery_quantity = msg.battery_quantity;
    }
    else {
      resolved.battery_quantity = 0.0
    }

    if (msg.power_box_temperature !== undefined) {
      resolved.power_box_temperature = msg.power_box_temperature;
    }
    else {
      resolved.power_box_temperature = []
    }

    if (msg.power_manager_error_code !== undefined) {
      resolved.power_manager_error_code = msg.power_manager_error_code;
    }
    else {
      resolved.power_manager_error_code = 0
    }

    return resolved;
    }
};

module.exports = PowerStatus;
