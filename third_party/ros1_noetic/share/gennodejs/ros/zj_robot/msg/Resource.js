// Auto-generated. Do not edit!

// (in-package zj_robot.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class Resource {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.cpu_usage = null;
      this.temperature = null;
      this.memory_usage = null;
      this.disk_usage = null;
    }
    else {
      if (initObj.hasOwnProperty('cpu_usage')) {
        this.cpu_usage = initObj.cpu_usage
      }
      else {
        this.cpu_usage = 0.0;
      }
      if (initObj.hasOwnProperty('temperature')) {
        this.temperature = initObj.temperature
      }
      else {
        this.temperature = 0.0;
      }
      if (initObj.hasOwnProperty('memory_usage')) {
        this.memory_usage = initObj.memory_usage
      }
      else {
        this.memory_usage = 0.0;
      }
      if (initObj.hasOwnProperty('disk_usage')) {
        this.disk_usage = initObj.disk_usage
      }
      else {
        this.disk_usage = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type Resource
    // Serialize message field [cpu_usage]
    bufferOffset = _serializer.float32(obj.cpu_usage, buffer, bufferOffset);
    // Serialize message field [temperature]
    bufferOffset = _serializer.float32(obj.temperature, buffer, bufferOffset);
    // Serialize message field [memory_usage]
    bufferOffset = _serializer.float32(obj.memory_usage, buffer, bufferOffset);
    // Serialize message field [disk_usage]
    bufferOffset = _serializer.float32(obj.disk_usage, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type Resource
    let len;
    let data = new Resource(null);
    // Deserialize message field [cpu_usage]
    data.cpu_usage = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [temperature]
    data.temperature = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [memory_usage]
    data.memory_usage = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [disk_usage]
    data.disk_usage = _deserializer.float32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 16;
  }

  static datatype() {
    // Returns string type for a message object
    return 'zj_robot/Resource';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'b3212227871f0123f615f27532386c2d';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float32 cpu_usage
    float32 temperature
    float32 memory_usage
    float32 disk_usage
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new Resource(null);
    if (msg.cpu_usage !== undefined) {
      resolved.cpu_usage = msg.cpu_usage;
    }
    else {
      resolved.cpu_usage = 0.0
    }

    if (msg.temperature !== undefined) {
      resolved.temperature = msg.temperature;
    }
    else {
      resolved.temperature = 0.0
    }

    if (msg.memory_usage !== undefined) {
      resolved.memory_usage = msg.memory_usage;
    }
    else {
      resolved.memory_usage = 0.0
    }

    if (msg.disk_usage !== undefined) {
      resolved.disk_usage = msg.disk_usage;
    }
    else {
      resolved.disk_usage = 0.0
    }

    return resolved;
    }
};

module.exports = Resource;
