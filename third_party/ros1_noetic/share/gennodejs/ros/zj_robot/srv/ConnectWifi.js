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

class ConnectWifiRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.wifi_name = null;
      this.wifi_password = null;
    }
    else {
      if (initObj.hasOwnProperty('wifi_name')) {
        this.wifi_name = initObj.wifi_name
      }
      else {
        this.wifi_name = '';
      }
      if (initObj.hasOwnProperty('wifi_password')) {
        this.wifi_password = initObj.wifi_password
      }
      else {
        this.wifi_password = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type ConnectWifiRequest
    // Serialize message field [wifi_name]
    bufferOffset = _serializer.string(obj.wifi_name, buffer, bufferOffset);
    // Serialize message field [wifi_password]
    bufferOffset = _serializer.string(obj.wifi_password, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type ConnectWifiRequest
    let len;
    let data = new ConnectWifiRequest(null);
    // Deserialize message field [wifi_name]
    data.wifi_name = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [wifi_password]
    data.wifi_password = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.wifi_name);
    length += _getByteLength(object.wifi_password);
    return length + 8;
  }

  static datatype() {
    // Returns string type for a service object
    return 'zj_robot/ConnectWifiRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '08a7efb408e5baebc6635d1b634a91fb';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string wifi_name
    string wifi_password
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new ConnectWifiRequest(null);
    if (msg.wifi_name !== undefined) {
      resolved.wifi_name = msg.wifi_name;
    }
    else {
      resolved.wifi_name = ''
    }

    if (msg.wifi_password !== undefined) {
      resolved.wifi_password = msg.wifi_password;
    }
    else {
      resolved.wifi_password = ''
    }

    return resolved;
    }
};

class ConnectWifiResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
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
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type ConnectWifiResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type ConnectWifiResponse
    let len;
    let data = new ConnectWifiResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    return length + 5;
  }

  static datatype() {
    // Returns string type for a service object
    return 'zj_robot/ConnectWifiResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '937c9679a518e3a18d831e57125ea522';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool success
    string message
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new ConnectWifiResponse(null);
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

    return resolved;
    }
};

module.exports = {
  Request: ConnectWifiRequest,
  Response: ConnectWifiResponse,
  md5sum() { return '3535ef3fe2793b397e21609340913701'; },
  datatype() { return 'zj_robot/ConnectWifi'; }
};
