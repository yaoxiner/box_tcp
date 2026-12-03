// Auto-generated. Do not edit!

// (in-package naviai_localization_msgs.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------


//-----------------------------------------------------------

class LocationRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.method = null;
      this.map_path = null;
      this.x_pos = null;
      this.y_pos = null;
      this.z_pos = null;
      this.x_ori = null;
      this.y_ori = null;
      this.z_ori = null;
      this.w_ori = null;
    }
    else {
      if (initObj.hasOwnProperty('method')) {
        this.method = initObj.method
      }
      else {
        this.method = '';
      }
      if (initObj.hasOwnProperty('map_path')) {
        this.map_path = initObj.map_path
      }
      else {
        this.map_path = '';
      }
      if (initObj.hasOwnProperty('x_pos')) {
        this.x_pos = initObj.x_pos
      }
      else {
        this.x_pos = 0.0;
      }
      if (initObj.hasOwnProperty('y_pos')) {
        this.y_pos = initObj.y_pos
      }
      else {
        this.y_pos = 0.0;
      }
      if (initObj.hasOwnProperty('z_pos')) {
        this.z_pos = initObj.z_pos
      }
      else {
        this.z_pos = 0.0;
      }
      if (initObj.hasOwnProperty('x_ori')) {
        this.x_ori = initObj.x_ori
      }
      else {
        this.x_ori = 0.0;
      }
      if (initObj.hasOwnProperty('y_ori')) {
        this.y_ori = initObj.y_ori
      }
      else {
        this.y_ori = 0.0;
      }
      if (initObj.hasOwnProperty('z_ori')) {
        this.z_ori = initObj.z_ori
      }
      else {
        this.z_ori = 0.0;
      }
      if (initObj.hasOwnProperty('w_ori')) {
        this.w_ori = initObj.w_ori
      }
      else {
        this.w_ori = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type LocationRequest
    // Serialize message field [method]
    bufferOffset = _serializer.string(obj.method, buffer, bufferOffset);
    // Serialize message field [map_path]
    bufferOffset = _serializer.string(obj.map_path, buffer, bufferOffset);
    // Serialize message field [x_pos]
    bufferOffset = _serializer.float32(obj.x_pos, buffer, bufferOffset);
    // Serialize message field [y_pos]
    bufferOffset = _serializer.float32(obj.y_pos, buffer, bufferOffset);
    // Serialize message field [z_pos]
    bufferOffset = _serializer.float32(obj.z_pos, buffer, bufferOffset);
    // Serialize message field [x_ori]
    bufferOffset = _serializer.float32(obj.x_ori, buffer, bufferOffset);
    // Serialize message field [y_ori]
    bufferOffset = _serializer.float32(obj.y_ori, buffer, bufferOffset);
    // Serialize message field [z_ori]
    bufferOffset = _serializer.float32(obj.z_ori, buffer, bufferOffset);
    // Serialize message field [w_ori]
    bufferOffset = _serializer.float32(obj.w_ori, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type LocationRequest
    let len;
    let data = new LocationRequest(null);
    // Deserialize message field [method]
    data.method = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [map_path]
    data.map_path = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [x_pos]
    data.x_pos = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [y_pos]
    data.y_pos = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [z_pos]
    data.z_pos = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [x_ori]
    data.x_ori = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [y_ori]
    data.y_ori = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [z_ori]
    data.z_ori = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [w_ori]
    data.w_ori = _deserializer.float32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.method);
    length += _getByteLength(object.map_path);
    return length + 36;
  }

  static datatype() {
    // Returns string type for a service object
    return 'naviai_localization_msgs/LocationRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '9441fdee208d2de2845b45dc26d218e8';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string method
    string map_path
    float32 x_pos
    float32 y_pos
    float32 z_pos
    float32 x_ori
    float32 y_ori
    float32 z_ori
    float32 w_ori
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new LocationRequest(null);
    if (msg.method !== undefined) {
      resolved.method = msg.method;
    }
    else {
      resolved.method = ''
    }

    if (msg.map_path !== undefined) {
      resolved.map_path = msg.map_path;
    }
    else {
      resolved.map_path = ''
    }

    if (msg.x_pos !== undefined) {
      resolved.x_pos = msg.x_pos;
    }
    else {
      resolved.x_pos = 0.0
    }

    if (msg.y_pos !== undefined) {
      resolved.y_pos = msg.y_pos;
    }
    else {
      resolved.y_pos = 0.0
    }

    if (msg.z_pos !== undefined) {
      resolved.z_pos = msg.z_pos;
    }
    else {
      resolved.z_pos = 0.0
    }

    if (msg.x_ori !== undefined) {
      resolved.x_ori = msg.x_ori;
    }
    else {
      resolved.x_ori = 0.0
    }

    if (msg.y_ori !== undefined) {
      resolved.y_ori = msg.y_ori;
    }
    else {
      resolved.y_ori = 0.0
    }

    if (msg.z_ori !== undefined) {
      resolved.z_ori = msg.z_ori;
    }
    else {
      resolved.z_ori = 0.0
    }

    if (msg.w_ori !== undefined) {
      resolved.w_ori = msg.w_ori;
    }
    else {
      resolved.w_ori = 0.0
    }

    return resolved;
    }
};

class LocationResponse {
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
    // Serializes a message object of type LocationResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type LocationResponse
    let len;
    let data = new LocationResponse(null);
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
    return 'naviai_localization_msgs/LocationResponse';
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
    const resolved = new LocationResponse(null);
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
  Request: LocationRequest,
  Response: LocationResponse,
  md5sum() { return '62c8be89a3329828833d16e4190a65d6'; },
  datatype() { return 'naviai_localization_msgs/Location'; }
};
