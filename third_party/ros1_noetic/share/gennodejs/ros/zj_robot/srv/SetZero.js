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

class SetZeroRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.mode = null;
      this.joint_ids = null;
    }
    else {
      if (initObj.hasOwnProperty('mode')) {
        this.mode = initObj.mode
      }
      else {
        this.mode = 0;
      }
      if (initObj.hasOwnProperty('joint_ids')) {
        this.joint_ids = initObj.joint_ids
      }
      else {
        this.joint_ids = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type SetZeroRequest
    // Serialize message field [mode]
    bufferOffset = _serializer.int32(obj.mode, buffer, bufferOffset);
    // Serialize message field [joint_ids]
    bufferOffset = _serializer.string(obj.joint_ids, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type SetZeroRequest
    let len;
    let data = new SetZeroRequest(null);
    // Deserialize message field [mode]
    data.mode = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [joint_ids]
    data.joint_ids = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.joint_ids);
    return length + 8;
  }

  static datatype() {
    // Returns string type for a service object
    return 'zj_robot/SetZeroRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '796d50a64c64e6c65805b6e562faf919';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    int32 mode              # 0=进入标零模式, 1=执行标零, 2=退出标零模式, 3=查询关节映射
    string joint_ids        # 逗号分隔的关节ID或名称，如 "3,5,10" 或 "leftElbow,rightElbow"
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new SetZeroRequest(null);
    if (msg.mode !== undefined) {
      resolved.mode = msg.mode;
    }
    else {
      resolved.mode = 0
    }

    if (msg.joint_ids !== undefined) {
      resolved.joint_ids = msg.joint_ids;
    }
    else {
      resolved.joint_ids = ''
    }

    return resolved;
    }
};

class SetZeroResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
      this.failed_joints = null;
      this.success_joints = null;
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
      if (initObj.hasOwnProperty('failed_joints')) {
        this.failed_joints = initObj.failed_joints
      }
      else {
        this.failed_joints = [];
      }
      if (initObj.hasOwnProperty('success_joints')) {
        this.success_joints = initObj.success_joints
      }
      else {
        this.success_joints = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type SetZeroResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    // Serialize message field [failed_joints]
    bufferOffset = _arraySerializer.string(obj.failed_joints, buffer, bufferOffset, null);
    // Serialize message field [success_joints]
    bufferOffset = _arraySerializer.string(obj.success_joints, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type SetZeroResponse
    let len;
    let data = new SetZeroResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [failed_joints]
    data.failed_joints = _arrayDeserializer.string(buffer, bufferOffset, null)
    // Deserialize message field [success_joints]
    data.success_joints = _arrayDeserializer.string(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    object.failed_joints.forEach((val) => {
      length += 4 + _getByteLength(val);
    });
    object.success_joints.forEach((val) => {
      length += 4 + _getByteLength(val);
    });
    return length + 13;
  }

  static datatype() {
    // Returns string type for a service object
    return 'zj_robot/SetZeroResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'c768b6475371ac16e17fa06886dcded7';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool success
    string message
    string[] failed_joints  # 失败的关节列表
    string[] success_joints # 成功的关节列表
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new SetZeroResponse(null);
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

    if (msg.failed_joints !== undefined) {
      resolved.failed_joints = msg.failed_joints;
    }
    else {
      resolved.failed_joints = []
    }

    if (msg.success_joints !== undefined) {
      resolved.success_joints = msg.success_joints;
    }
    else {
      resolved.success_joints = []
    }

    return resolved;
    }
};

module.exports = {
  Request: SetZeroRequest,
  Response: SetZeroResponse,
  md5sum() { return '490a0d059662ba484cfc06e67cfb84e2'; },
  datatype() { return 'zj_robot/SetZero'; }
};
