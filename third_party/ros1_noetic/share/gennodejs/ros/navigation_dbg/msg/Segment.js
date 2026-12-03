// Auto-generated. Do not edit!

// (in-package navigation_dbg.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let Gear = require('./Gear.js');
let StateStamped = require('./StateStamped.js');

//-----------------------------------------------------------

class Segment {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.gear = null;
      this.samples = null;
      this.length = null;
      this.rotation = null;
      this.is_terminal = null;
    }
    else {
      if (initObj.hasOwnProperty('gear')) {
        this.gear = initObj.gear
      }
      else {
        this.gear = new Gear();
      }
      if (initObj.hasOwnProperty('samples')) {
        this.samples = initObj.samples
      }
      else {
        this.samples = [];
      }
      if (initObj.hasOwnProperty('length')) {
        this.length = initObj.length
      }
      else {
        this.length = 0.0;
      }
      if (initObj.hasOwnProperty('rotation')) {
        this.rotation = initObj.rotation
      }
      else {
        this.rotation = 0.0;
      }
      if (initObj.hasOwnProperty('is_terminal')) {
        this.is_terminal = initObj.is_terminal
      }
      else {
        this.is_terminal = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type Segment
    // Serialize message field [gear]
    bufferOffset = Gear.serialize(obj.gear, buffer, bufferOffset);
    // Serialize message field [samples]
    // Serialize the length for message field [samples]
    bufferOffset = _serializer.uint32(obj.samples.length, buffer, bufferOffset);
    obj.samples.forEach((val) => {
      bufferOffset = StateStamped.serialize(val, buffer, bufferOffset);
    });
    // Serialize message field [length]
    bufferOffset = _serializer.float64(obj.length, buffer, bufferOffset);
    // Serialize message field [rotation]
    bufferOffset = _serializer.float64(obj.rotation, buffer, bufferOffset);
    // Serialize message field [is_terminal]
    bufferOffset = _serializer.bool(obj.is_terminal, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type Segment
    let len;
    let data = new Segment(null);
    // Deserialize message field [gear]
    data.gear = Gear.deserialize(buffer, bufferOffset);
    // Deserialize message field [samples]
    // Deserialize array length for message field [samples]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.samples = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.samples[i] = StateStamped.deserialize(buffer, bufferOffset)
    }
    // Deserialize message field [length]
    data.length = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [rotation]
    data.rotation = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [is_terminal]
    data.is_terminal = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += 56 * object.samples.length;
    return length + 22;
  }

  static datatype() {
    // Returns string type for a message object
    return 'navigation_dbg/Segment';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '4008249883f7e923fe47a953b7c13574';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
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
    const resolved = new Segment(null);
    if (msg.gear !== undefined) {
      resolved.gear = Gear.Resolve(msg.gear)
    }
    else {
      resolved.gear = new Gear()
    }

    if (msg.samples !== undefined) {
      resolved.samples = new Array(msg.samples.length);
      for (let i = 0; i < resolved.samples.length; ++i) {
        resolved.samples[i] = StateStamped.Resolve(msg.samples[i]);
      }
    }
    else {
      resolved.samples = []
    }

    if (msg.length !== undefined) {
      resolved.length = msg.length;
    }
    else {
      resolved.length = 0.0
    }

    if (msg.rotation !== undefined) {
      resolved.rotation = msg.rotation;
    }
    else {
      resolved.rotation = 0.0
    }

    if (msg.is_terminal !== undefined) {
      resolved.is_terminal = msg.is_terminal;
    }
    else {
      resolved.is_terminal = false
    }

    return resolved;
    }
};

module.exports = Segment;
