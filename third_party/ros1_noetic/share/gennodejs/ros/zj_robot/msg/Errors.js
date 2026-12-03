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

class Errors {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.over_temp = null;
      this.over_cpu = null;
      this.over_mem = null;
      this.over_disk = null;
    }
    else {
      if (initObj.hasOwnProperty('over_temp')) {
        this.over_temp = initObj.over_temp
      }
      else {
        this.over_temp = false;
      }
      if (initObj.hasOwnProperty('over_cpu')) {
        this.over_cpu = initObj.over_cpu
      }
      else {
        this.over_cpu = false;
      }
      if (initObj.hasOwnProperty('over_mem')) {
        this.over_mem = initObj.over_mem
      }
      else {
        this.over_mem = false;
      }
      if (initObj.hasOwnProperty('over_disk')) {
        this.over_disk = initObj.over_disk
      }
      else {
        this.over_disk = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type Errors
    // Serialize message field [over_temp]
    bufferOffset = _serializer.bool(obj.over_temp, buffer, bufferOffset);
    // Serialize message field [over_cpu]
    bufferOffset = _serializer.bool(obj.over_cpu, buffer, bufferOffset);
    // Serialize message field [over_mem]
    bufferOffset = _serializer.bool(obj.over_mem, buffer, bufferOffset);
    // Serialize message field [over_disk]
    bufferOffset = _serializer.bool(obj.over_disk, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type Errors
    let len;
    let data = new Errors(null);
    // Deserialize message field [over_temp]
    data.over_temp = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [over_cpu]
    data.over_cpu = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [over_mem]
    data.over_mem = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [over_disk]
    data.over_disk = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 4;
  }

  static datatype() {
    // Returns string type for a message object
    return 'zj_robot/Errors';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'd419079b819d74930dcf9ff03c0e6513';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool over_temp
    bool over_cpu
    bool over_mem
    bool over_disk
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new Errors(null);
    if (msg.over_temp !== undefined) {
      resolved.over_temp = msg.over_temp;
    }
    else {
      resolved.over_temp = false
    }

    if (msg.over_cpu !== undefined) {
      resolved.over_cpu = msg.over_cpu;
    }
    else {
      resolved.over_cpu = false
    }

    if (msg.over_mem !== undefined) {
      resolved.over_mem = msg.over_mem;
    }
    else {
      resolved.over_mem = false
    }

    if (msg.over_disk !== undefined) {
      resolved.over_disk = msg.over_disk;
    }
    else {
      resolved.over_disk = false
    }

    return resolved;
    }
};

module.exports = Errors;
