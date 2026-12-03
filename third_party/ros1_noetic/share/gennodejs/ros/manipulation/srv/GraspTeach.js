// Auto-generated. Do not edit!

// (in-package manipulation.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------


//-----------------------------------------------------------

class GraspTeachRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.which_arm = null;
      this.object_label = null;
    }
    else {
      if (initObj.hasOwnProperty('which_arm')) {
        this.which_arm = initObj.which_arm
      }
      else {
        this.which_arm = '';
      }
      if (initObj.hasOwnProperty('object_label')) {
        this.object_label = initObj.object_label
      }
      else {
        this.object_label = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type GraspTeachRequest
    // Serialize message field [which_arm]
    bufferOffset = _serializer.string(obj.which_arm, buffer, bufferOffset);
    // Serialize message field [object_label]
    bufferOffset = _serializer.string(obj.object_label, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type GraspTeachRequest
    let len;
    let data = new GraspTeachRequest(null);
    // Deserialize message field [which_arm]
    data.which_arm = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [object_label]
    data.object_label = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.which_arm);
    length += _getByteLength(object.object_label);
    return length + 8;
  }

  static datatype() {
    // Returns string type for a service object
    return 'manipulation/GraspTeachRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '8476ea62bb3cb3a15bb44322cbfc1480';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Request
    string which_arm  # 手臂选择，可选值：["left", "right"]
    string object_label  # 物体名称
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new GraspTeachRequest(null);
    if (msg.which_arm !== undefined) {
      resolved.which_arm = msg.which_arm;
    }
    else {
      resolved.which_arm = ''
    }

    if (msg.object_label !== undefined) {
      resolved.object_label = msg.object_label;
    }
    else {
      resolved.object_label = ''
    }

    return resolved;
    }
};

class GraspTeachResponse {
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
    // Serializes a message object of type GraspTeachResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type GraspTeachResponse
    let len;
    let data = new GraspTeachResponse(null);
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
    return 'manipulation/GraspTeachResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '937c9679a518e3a18d831e57125ea522';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Response
    bool success  # 是否成功
    string message  # 反馈信息
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new GraspTeachResponse(null);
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
  Request: GraspTeachRequest,
  Response: GraspTeachResponse,
  md5sum() { return '5e459e4de61a546721b49499591ed35f'; },
  datatype() { return 'manipulation/GraspTeach'; }
};
