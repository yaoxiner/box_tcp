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

class SteerCommand {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.front_speed = null;
      this.front_angle = null;
      this.rear_speed = null;
      this.rear_angle = null;
    }
    else {
      if (initObj.hasOwnProperty('front_speed')) {
        this.front_speed = initObj.front_speed
      }
      else {
        this.front_speed = 0.0;
      }
      if (initObj.hasOwnProperty('front_angle')) {
        this.front_angle = initObj.front_angle
      }
      else {
        this.front_angle = 0.0;
      }
      if (initObj.hasOwnProperty('rear_speed')) {
        this.rear_speed = initObj.rear_speed
      }
      else {
        this.rear_speed = 0.0;
      }
      if (initObj.hasOwnProperty('rear_angle')) {
        this.rear_angle = initObj.rear_angle
      }
      else {
        this.rear_angle = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type SteerCommand
    // Serialize message field [front_speed]
    bufferOffset = _serializer.float64(obj.front_speed, buffer, bufferOffset);
    // Serialize message field [front_angle]
    bufferOffset = _serializer.float64(obj.front_angle, buffer, bufferOffset);
    // Serialize message field [rear_speed]
    bufferOffset = _serializer.float64(obj.rear_speed, buffer, bufferOffset);
    // Serialize message field [rear_angle]
    bufferOffset = _serializer.float64(obj.rear_angle, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type SteerCommand
    let len;
    let data = new SteerCommand(null);
    // Deserialize message field [front_speed]
    data.front_speed = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [front_angle]
    data.front_angle = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [rear_speed]
    data.rear_speed = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [rear_angle]
    data.rear_angle = _deserializer.float64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 32;
  }

  static datatype() {
    // Returns string type for a message object
    return 'chassis_msgs/SteerCommand';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '7093483dfc2936c25a01d86b8dfa313e';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    #舵轮控制命令
    float64 front_speed
    float64 front_angle  # 单位：度
    float64 rear_speed
    float64 rear_angle   # 单位：度
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new SteerCommand(null);
    if (msg.front_speed !== undefined) {
      resolved.front_speed = msg.front_speed;
    }
    else {
      resolved.front_speed = 0.0
    }

    if (msg.front_angle !== undefined) {
      resolved.front_angle = msg.front_angle;
    }
    else {
      resolved.front_angle = 0.0
    }

    if (msg.rear_speed !== undefined) {
      resolved.rear_speed = msg.rear_speed;
    }
    else {
      resolved.rear_speed = 0.0
    }

    if (msg.rear_angle !== undefined) {
      resolved.rear_angle = msg.rear_angle;
    }
    else {
      resolved.rear_angle = 0.0
    }

    return resolved;
    }
};

module.exports = SteerCommand;
