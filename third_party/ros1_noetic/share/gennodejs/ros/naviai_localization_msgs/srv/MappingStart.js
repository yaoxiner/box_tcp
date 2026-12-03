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

class MappingStartRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.map_name = null;
      this.z_floor = null;
      this.z_ceil = null;
      this.resolution = null;
      this.scene = null;
    }
    else {
      if (initObj.hasOwnProperty('map_name')) {
        this.map_name = initObj.map_name
      }
      else {
        this.map_name = '';
      }
      if (initObj.hasOwnProperty('z_floor')) {
        this.z_floor = initObj.z_floor
      }
      else {
        this.z_floor = 0.0;
      }
      if (initObj.hasOwnProperty('z_ceil')) {
        this.z_ceil = initObj.z_ceil
      }
      else {
        this.z_ceil = 0.0;
      }
      if (initObj.hasOwnProperty('resolution')) {
        this.resolution = initObj.resolution
      }
      else {
        this.resolution = 0.0;
      }
      if (initObj.hasOwnProperty('scene')) {
        this.scene = initObj.scene
      }
      else {
        this.scene = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type MappingStartRequest
    // Serialize message field [map_name]
    bufferOffset = _serializer.string(obj.map_name, buffer, bufferOffset);
    // Serialize message field [z_floor]
    bufferOffset = _serializer.float32(obj.z_floor, buffer, bufferOffset);
    // Serialize message field [z_ceil]
    bufferOffset = _serializer.float32(obj.z_ceil, buffer, bufferOffset);
    // Serialize message field [resolution]
    bufferOffset = _serializer.float32(obj.resolution, buffer, bufferOffset);
    // Serialize message field [scene]
    bufferOffset = _serializer.int32(obj.scene, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MappingStartRequest
    let len;
    let data = new MappingStartRequest(null);
    // Deserialize message field [map_name]
    data.map_name = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [z_floor]
    data.z_floor = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [z_ceil]
    data.z_ceil = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [resolution]
    data.resolution = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [scene]
    data.scene = _deserializer.int32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.map_name);
    return length + 20;
  }

  static datatype() {
    // Returns string type for a service object
    return 'naviai_localization_msgs/MappingStartRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '5849b7b89fd904006a220fb1d1fa408f';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string map_name
    float32 z_floor
    float32 z_ceil
    float32 resolution
    int32 scene
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new MappingStartRequest(null);
    if (msg.map_name !== undefined) {
      resolved.map_name = msg.map_name;
    }
    else {
      resolved.map_name = ''
    }

    if (msg.z_floor !== undefined) {
      resolved.z_floor = msg.z_floor;
    }
    else {
      resolved.z_floor = 0.0
    }

    if (msg.z_ceil !== undefined) {
      resolved.z_ceil = msg.z_ceil;
    }
    else {
      resolved.z_ceil = 0.0
    }

    if (msg.resolution !== undefined) {
      resolved.resolution = msg.resolution;
    }
    else {
      resolved.resolution = 0.0
    }

    if (msg.scene !== undefined) {
      resolved.scene = msg.scene;
    }
    else {
      resolved.scene = 0
    }

    return resolved;
    }
};

class MappingStartResponse {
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
    // Serializes a message object of type MappingStartResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MappingStartResponse
    let len;
    let data = new MappingStartResponse(null);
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
    return 'naviai_localization_msgs/MappingStartResponse';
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
    const resolved = new MappingStartResponse(null);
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
  Request: MappingStartRequest,
  Response: MappingStartResponse,
  md5sum() { return '1fea0c19aa37d4ec2d1f54ec72430121'; },
  datatype() { return 'naviai_localization_msgs/MappingStart'; }
};
