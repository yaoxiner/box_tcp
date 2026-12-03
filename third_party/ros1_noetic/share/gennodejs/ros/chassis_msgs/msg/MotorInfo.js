// Auto-generated. Do not edit!

// (in-package chassis_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let MotorState = require('./MotorState.js');
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class MotorInfo {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.motor_info = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('motor_info')) {
        this.motor_info = initObj.motor_info
      }
      else {
        this.motor_info = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type MotorInfo
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [motor_info]
    // Serialize the length for message field [motor_info]
    bufferOffset = _serializer.uint32(obj.motor_info.length, buffer, bufferOffset);
    obj.motor_info.forEach((val) => {
      bufferOffset = MotorState.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MotorInfo
    let len;
    let data = new MotorInfo(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [motor_info]
    // Deserialize array length for message field [motor_info]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.motor_info = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.motor_info[i] = MotorState.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    object.motor_info.forEach((val) => {
      length += MotorState.getMessageSize(val);
    });
    return length + 4;
  }

  static datatype() {
    // Returns string type for a message object
    return 'chassis_msgs/MotorInfo';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '764f613d31dd220c0fc88c84fa7235eb';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    std_msgs/Header header
    MotorState[] motor_info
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
    MSG: chassis_msgs/MotorState
    # MotorStatus.msg
    string motor_id          # 电机ID（front_trans/rotate等）
    int32 speed              # 电机转速（RPM）
    int32 position           # 电机位置（编码器计数）
    float64 current          # 电机电流（A）
    string state             # 状态：OK/ERROR
    string[] error_codes     # 错误代码列表（空表示无错误）
    bool connected           # 是否连接
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new MotorInfo(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.motor_info !== undefined) {
      resolved.motor_info = new Array(msg.motor_info.length);
      for (let i = 0; i < resolved.motor_info.length; ++i) {
        resolved.motor_info[i] = MotorState.Resolve(msg.motor_info[i]);
      }
    }
    else {
      resolved.motor_info = []
    }

    return resolved;
    }
};

module.exports = MotorInfo;
