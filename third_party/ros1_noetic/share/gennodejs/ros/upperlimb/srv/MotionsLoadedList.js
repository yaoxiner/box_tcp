// Auto-generated. Do not edit!

// (in-package upperlimb.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

let MotionInfo = require('../msg/MotionInfo.js');

//-----------------------------------------------------------

class MotionsLoadedListRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
    }
    else {
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type MotionsLoadedListRequest
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MotionsLoadedListRequest
    let len;
    let data = new MotionsLoadedListRequest(null);
    return data;
  }

  static getMessageSize(object) {
    return 0;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/MotionsLoadedListRequest';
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
    const resolved = new MotionsLoadedListRequest(null);
    return resolved;
    }
};

class MotionsLoadedListResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
      this.motions = null;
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
      if (initObj.hasOwnProperty('motions')) {
        this.motions = initObj.motions
      }
      else {
        this.motions = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type MotionsLoadedListResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    // Serialize message field [motions]
    // Serialize the length for message field [motions]
    bufferOffset = _serializer.uint32(obj.motions.length, buffer, bufferOffset);
    obj.motions.forEach((val) => {
      bufferOffset = MotionInfo.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MotionsLoadedListResponse
    let len;
    let data = new MotionsLoadedListResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [motions]
    // Deserialize array length for message field [motions]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.motions = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.motions[i] = MotionInfo.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    object.motions.forEach((val) => {
      length += MotionInfo.getMessageSize(val);
    });
    return length + 9;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/MotionsLoadedListResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'dc5887e535941e328b3e9be7a07aaa6a';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool success
    string message
    upperlimb/MotionInfo[] motions        # 返回当前已经加载的所有动作信息
    
    ================================================================================
    MSG: upperlimb/MotionInfo
    string filename         # 动作文件名称
    string alias            # 别名
    int8 arm_type           # 关节类型
    float64[] joints        # 第一个点数据
    int64 number            # 点位数量             
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new MotionsLoadedListResponse(null);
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

    if (msg.motions !== undefined) {
      resolved.motions = new Array(msg.motions.length);
      for (let i = 0; i < resolved.motions.length; ++i) {
        resolved.motions[i] = MotionInfo.Resolve(msg.motions[i]);
      }
    }
    else {
      resolved.motions = []
    }

    return resolved;
    }
};

module.exports = {
  Request: MotionsLoadedListRequest,
  Response: MotionsLoadedListResponse,
  md5sum() { return 'dc5887e535941e328b3e9be7a07aaa6a'; },
  datatype() { return 'upperlimb/MotionsLoadedList'; }
};
