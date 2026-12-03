// Auto-generated. Do not edit!

// (in-package navigation_dbg.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let Segment = require('./Segment.js');

//-----------------------------------------------------------

class Trajectory {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.stamp = null;
      this.solve_time = null;
      this.segments = null;
    }
    else {
      if (initObj.hasOwnProperty('stamp')) {
        this.stamp = initObj.stamp
      }
      else {
        this.stamp = 0;
      }
      if (initObj.hasOwnProperty('solve_time')) {
        this.solve_time = initObj.solve_time
      }
      else {
        this.solve_time = 0;
      }
      if (initObj.hasOwnProperty('segments')) {
        this.segments = initObj.segments
      }
      else {
        this.segments = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type Trajectory
    // Serialize message field [stamp]
    bufferOffset = _serializer.uint64(obj.stamp, buffer, bufferOffset);
    // Serialize message field [solve_time]
    bufferOffset = _serializer.uint64(obj.solve_time, buffer, bufferOffset);
    // Serialize message field [segments]
    // Serialize the length for message field [segments]
    bufferOffset = _serializer.uint32(obj.segments.length, buffer, bufferOffset);
    obj.segments.forEach((val) => {
      bufferOffset = Segment.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type Trajectory
    let len;
    let data = new Trajectory(null);
    // Deserialize message field [stamp]
    data.stamp = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [solve_time]
    data.solve_time = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [segments]
    // Deserialize array length for message field [segments]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.segments = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.segments[i] = Segment.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    object.segments.forEach((val) => {
      length += Segment.getMessageSize(val);
    });
    return length + 20;
  }

  static datatype() {
    // Returns string type for a message object
    return 'navigation_dbg/Trajectory';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'b1dfc102adebbe42cda466799a2d0eb5';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Trajectory.msg
    
    uint64 stamp          # 时间戳(ms)
    uint64 solve_time     # 计算耗时(ms)
    Segment[] segments    # 轨迹段
    ================================================================================
    MSG: navigation_dbg/Segment
    # Segment.msg
    
    Gear gear                 # 挡位
    StateStamped[] samples    # 采样点
    float64 length            # 移动弧长(m)
    float64 rotation          # 转向角度(rad)
    bool is_terminal          # 是否为末端段
    ================================================================================
    MSG: navigation_dbg/Gear
    # Gear.msg
    
    uint8 N = 0
    uint8 D = 1
    uint8 R = 2
    uint8 T = 3
    uint8 O = 4
    uint8 value
    ================================================================================
    MSG: navigation_dbg/StateStamped
    # StateStamped.msg
    
    State state
    float64 t
    ================================================================================
    MSG: navigation_dbg/State
    # State.msg
    
    float64 x
    float64 y
    float64 phi
    float64 u
    float64 v
    float64 r
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new Trajectory(null);
    if (msg.stamp !== undefined) {
      resolved.stamp = msg.stamp;
    }
    else {
      resolved.stamp = 0
    }

    if (msg.solve_time !== undefined) {
      resolved.solve_time = msg.solve_time;
    }
    else {
      resolved.solve_time = 0
    }

    if (msg.segments !== undefined) {
      resolved.segments = new Array(msg.segments.length);
      for (let i = 0; i < resolved.segments.length; ++i) {
        resolved.segments[i] = Segment.Resolve(msg.segments[i]);
      }
    }
    else {
      resolved.segments = []
    }

    return resolved;
    }
};

module.exports = Trajectory;
