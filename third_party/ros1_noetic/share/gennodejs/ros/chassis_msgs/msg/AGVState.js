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

class AGVState {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.state = null;
      this.description = null;
      this.battery_voltage = null;
      this.battery_current = null;
      this.battery_percentage = null;
      this.x = null;
      this.y = null;
      this.theta = null;
      this.vx = null;
      this.vy = null;
      this.omega = null;
      this.steer_wheel_ids = null;
      this.steer_speeds = null;
      this.steer_angles = null;
    }
    else {
      if (initObj.hasOwnProperty('state')) {
        this.state = initObj.state
      }
      else {
        this.state = 0;
      }
      if (initObj.hasOwnProperty('description')) {
        this.description = initObj.description
      }
      else {
        this.description = '';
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
      if (initObj.hasOwnProperty('battery_percentage')) {
        this.battery_percentage = initObj.battery_percentage
      }
      else {
        this.battery_percentage = 0.0;
      }
      if (initObj.hasOwnProperty('x')) {
        this.x = initObj.x
      }
      else {
        this.x = 0.0;
      }
      if (initObj.hasOwnProperty('y')) {
        this.y = initObj.y
      }
      else {
        this.y = 0.0;
      }
      if (initObj.hasOwnProperty('theta')) {
        this.theta = initObj.theta
      }
      else {
        this.theta = 0.0;
      }
      if (initObj.hasOwnProperty('vx')) {
        this.vx = initObj.vx
      }
      else {
        this.vx = 0.0;
      }
      if (initObj.hasOwnProperty('vy')) {
        this.vy = initObj.vy
      }
      else {
        this.vy = 0.0;
      }
      if (initObj.hasOwnProperty('omega')) {
        this.omega = initObj.omega
      }
      else {
        this.omega = 0.0;
      }
      if (initObj.hasOwnProperty('steer_wheel_ids')) {
        this.steer_wheel_ids = initObj.steer_wheel_ids
      }
      else {
        this.steer_wheel_ids = [];
      }
      if (initObj.hasOwnProperty('steer_speeds')) {
        this.steer_speeds = initObj.steer_speeds
      }
      else {
        this.steer_speeds = [];
      }
      if (initObj.hasOwnProperty('steer_angles')) {
        this.steer_angles = initObj.steer_angles
      }
      else {
        this.steer_angles = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type AGVState
    // Serialize message field [state]
    bufferOffset = _serializer.int32(obj.state, buffer, bufferOffset);
    // Serialize message field [description]
    bufferOffset = _serializer.string(obj.description, buffer, bufferOffset);
    // Serialize message field [battery_voltage]
    bufferOffset = _serializer.float64(obj.battery_voltage, buffer, bufferOffset);
    // Serialize message field [battery_current]
    bufferOffset = _serializer.float64(obj.battery_current, buffer, bufferOffset);
    // Serialize message field [battery_percentage]
    bufferOffset = _serializer.float64(obj.battery_percentage, buffer, bufferOffset);
    // Serialize message field [x]
    bufferOffset = _serializer.float64(obj.x, buffer, bufferOffset);
    // Serialize message field [y]
    bufferOffset = _serializer.float64(obj.y, buffer, bufferOffset);
    // Serialize message field [theta]
    bufferOffset = _serializer.float64(obj.theta, buffer, bufferOffset);
    // Serialize message field [vx]
    bufferOffset = _serializer.float64(obj.vx, buffer, bufferOffset);
    // Serialize message field [vy]
    bufferOffset = _serializer.float64(obj.vy, buffer, bufferOffset);
    // Serialize message field [omega]
    bufferOffset = _serializer.float64(obj.omega, buffer, bufferOffset);
    // Serialize message field [steer_wheel_ids]
    bufferOffset = _arraySerializer.string(obj.steer_wheel_ids, buffer, bufferOffset, null);
    // Serialize message field [steer_speeds]
    bufferOffset = _arraySerializer.float64(obj.steer_speeds, buffer, bufferOffset, null);
    // Serialize message field [steer_angles]
    bufferOffset = _arraySerializer.float64(obj.steer_angles, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type AGVState
    let len;
    let data = new AGVState(null);
    // Deserialize message field [state]
    data.state = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [description]
    data.description = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [battery_voltage]
    data.battery_voltage = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [battery_current]
    data.battery_current = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [battery_percentage]
    data.battery_percentage = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [x]
    data.x = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [y]
    data.y = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [theta]
    data.theta = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [vx]
    data.vx = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [vy]
    data.vy = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [omega]
    data.omega = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [steer_wheel_ids]
    data.steer_wheel_ids = _arrayDeserializer.string(buffer, bufferOffset, null)
    // Deserialize message field [steer_speeds]
    data.steer_speeds = _arrayDeserializer.float64(buffer, bufferOffset, null)
    // Deserialize message field [steer_angles]
    data.steer_angles = _arrayDeserializer.float64(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.description);
    object.steer_wheel_ids.forEach((val) => {
      length += 4 + _getByteLength(val);
    });
    length += 8 * object.steer_speeds.length;
    length += 8 * object.steer_angles.length;
    return length + 92;
  }

  static datatype() {
    // Returns string type for a message object
    return 'chassis_msgs/AGVState';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'd03011304e6acd4a2cdfb1177b9ad4c5';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    #AGV 状态信息
    int32 state
    string description
    float64 battery_voltage
    float64 battery_current
    float64 battery_percentage
    float64 x
    float64 y
    float64 theta
    float64 vx
    float64 vy
    float64 omega
    string[] steer_wheel_ids
    float64[] steer_speeds
    float64[] steer_angles  # 单位：弧度
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new AGVState(null);
    if (msg.state !== undefined) {
      resolved.state = msg.state;
    }
    else {
      resolved.state = 0
    }

    if (msg.description !== undefined) {
      resolved.description = msg.description;
    }
    else {
      resolved.description = ''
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

    if (msg.battery_percentage !== undefined) {
      resolved.battery_percentage = msg.battery_percentage;
    }
    else {
      resolved.battery_percentage = 0.0
    }

    if (msg.x !== undefined) {
      resolved.x = msg.x;
    }
    else {
      resolved.x = 0.0
    }

    if (msg.y !== undefined) {
      resolved.y = msg.y;
    }
    else {
      resolved.y = 0.0
    }

    if (msg.theta !== undefined) {
      resolved.theta = msg.theta;
    }
    else {
      resolved.theta = 0.0
    }

    if (msg.vx !== undefined) {
      resolved.vx = msg.vx;
    }
    else {
      resolved.vx = 0.0
    }

    if (msg.vy !== undefined) {
      resolved.vy = msg.vy;
    }
    else {
      resolved.vy = 0.0
    }

    if (msg.omega !== undefined) {
      resolved.omega = msg.omega;
    }
    else {
      resolved.omega = 0.0
    }

    if (msg.steer_wheel_ids !== undefined) {
      resolved.steer_wheel_ids = msg.steer_wheel_ids;
    }
    else {
      resolved.steer_wheel_ids = []
    }

    if (msg.steer_speeds !== undefined) {
      resolved.steer_speeds = msg.steer_speeds;
    }
    else {
      resolved.steer_speeds = []
    }

    if (msg.steer_angles !== undefined) {
      resolved.steer_angles = msg.steer_angles;
    }
    else {
      resolved.steer_angles = []
    }

    return resolved;
    }
};

module.exports = AGVState;
