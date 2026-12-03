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

class WifiListRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
    }
    else {
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type WifiListRequest
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type WifiListRequest
    let len;
    let data = new WifiListRequest(null);
    return data;
  }

  static getMessageSize(object) {
    return 0;
  }

  static datatype() {
    // Returns string type for a service object
    return 'zj_robot/WifiListRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'd41d8cd98f00b204e9800998ecf8427e';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # 请求部分（无参数）
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new WifiListRequest(null);
    return resolved;
    }
};

class WifiListResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
      this.wifi_count = null;
      this.wifi_names = null;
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
      if (initObj.hasOwnProperty('wifi_count')) {
        this.wifi_count = initObj.wifi_count
      }
      else {
        this.wifi_count = 0;
      }
      if (initObj.hasOwnProperty('wifi_names')) {
        this.wifi_names = initObj.wifi_names
      }
      else {
        this.wifi_names = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type WifiListResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    // Serialize message field [wifi_count]
    bufferOffset = _serializer.int32(obj.wifi_count, buffer, bufferOffset);
    // Serialize message field [wifi_names]
    bufferOffset = _arraySerializer.string(obj.wifi_names, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type WifiListResponse
    let len;
    let data = new WifiListResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [wifi_count]
    data.wifi_count = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [wifi_names]
    data.wifi_names = _arrayDeserializer.string(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    object.wifi_names.forEach((val) => {
      length += 4 + _getByteLength(val);
    });
    return length + 13;
  }

  static datatype() {
    // Returns string type for a service object
    return 'zj_robot/WifiListResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'da16fc92e3ccd28d27095195043ba65e';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # 响应部分
    bool success             # 操作是否成功
    string message           # 状态描述（成功/错误信息）
    int32 wifi_count         # WiFi热点数量
    string[] wifi_names      # WiFi信息数组，格式："BSSID|SSID"（例如："14:D8:64:73:95:0C|teleoperation_1"）
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new WifiListResponse(null);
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

    if (msg.wifi_count !== undefined) {
      resolved.wifi_count = msg.wifi_count;
    }
    else {
      resolved.wifi_count = 0
    }

    if (msg.wifi_names !== undefined) {
      resolved.wifi_names = msg.wifi_names;
    }
    else {
      resolved.wifi_names = []
    }

    return resolved;
    }
};

module.exports = {
  Request: WifiListRequest,
  Response: WifiListResponse,
  md5sum() { return 'da16fc92e3ccd28d27095195043ba65e'; },
  datatype() { return 'zj_robot/WifiList'; }
};
