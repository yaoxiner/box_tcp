// Auto-generated. Do not edit!

// (in-package zj_robot.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------


//-----------------------------------------------------------

class BasicInfoRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
    }
    else {
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type BasicInfoRequest
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type BasicInfoRequest
    let len;
    let data = new BasicInfoRequest(null);
    return data;
  }

  static getMessageSize(object) {
    return 0;
  }

  static datatype() {
    // Returns string type for a service object
    return 'zj_robot/BasicInfoRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'd41d8cd98f00b204e9800998ecf8427e';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new BasicInfoRequest(null);
    return resolved;
    }
};

class BasicInfoResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
      this.robot_version = null;
      this.hardware_version = null;
      this.software_version = null;
      this.ip_addr = null;
    }
    else {
      if (initObj.hasOwnProperty('success')) {
        this.success = initObj.success
      }
      else {
        this.success = false;
      }
      if (initObj.hasOwnProperty('message')) {
        this.message = initObj.message
      }
      else {
        this.message = '';
      }
      if (initObj.hasOwnProperty('robot_version')) {
        this.robot_version = initObj.robot_version
      }
      else {
        this.robot_version = '';
      }
      if (initObj.hasOwnProperty('hardware_version')) {
        this.hardware_version = initObj.hardware_version
      }
      else {
        this.hardware_version = '';
      }
      if (initObj.hasOwnProperty('software_version')) {
        this.software_version = initObj.software_version
      }
      else {
        this.software_version = '';
      }
      if (initObj.hasOwnProperty('ip_addr')) {
        this.ip_addr = initObj.ip_addr
      }
      else {
        this.ip_addr = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type BasicInfoResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    // Serialize message field [robot_version]
    bufferOffset = _serializer.string(obj.robot_version, buffer, bufferOffset);
    // Serialize message field [hardware_version]
    bufferOffset = _serializer.string(obj.hardware_version, buffer, bufferOffset);
    // Serialize message field [software_version]
    bufferOffset = _serializer.string(obj.software_version, buffer, bufferOffset);
    // Serialize message field [ip_addr]
    bufferOffset = _serializer.string(obj.ip_addr, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type BasicInfoResponse
    let len;
    let data = new BasicInfoResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [robot_version]
    data.robot_version = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [hardware_version]
    data.hardware_version = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [software_version]
    data.software_version = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [ip_addr]
    data.ip_addr = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    length += _getByteLength(object.robot_version);
    length += _getByteLength(object.hardware_version);
    length += _getByteLength(object.software_version);
    length += _getByteLength(object.ip_addr);
    return length + 21;
  }

  static datatype() {
    // Returns string type for a service object
    return 'zj_robot/BasicInfoResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '1c7d3965793a8b517a1b249bef79d9ca';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool success             # 是否成功
    string message           # 返回消息（如成功或失败的原因）
    string robot_version     # 机器人版本
    string hardware_version  # 硬件版本
    string software_version  # 软件版本
    string ip_addr           # IP地址
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new BasicInfoResponse(null);
    if (msg.success !== undefined) {
      resolved.success = msg.success;
    }
    else {
      resolved.success = false
    }

    if (msg.message !== undefined) {
      resolved.message = msg.message;
    }
    else {
      resolved.message = ''
    }

    if (msg.robot_version !== undefined) {
      resolved.robot_version = msg.robot_version;
    }
    else {
      resolved.robot_version = ''
    }

    if (msg.hardware_version !== undefined) {
      resolved.hardware_version = msg.hardware_version;
    }
    else {
      resolved.hardware_version = ''
    }

    if (msg.software_version !== undefined) {
      resolved.software_version = msg.software_version;
    }
    else {
      resolved.software_version = ''
    }

    if (msg.ip_addr !== undefined) {
      resolved.ip_addr = msg.ip_addr;
    }
    else {
      resolved.ip_addr = ''
    }

    return resolved;
    }
};

module.exports = {
  Request: BasicInfoRequest,
  Response: BasicInfoResponse,
  md5sum() { return '1c7d3965793a8b517a1b249bef79d9ca'; },
  datatype() { return 'zj_robot/BasicInfo'; }
};
