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


//-----------------------------------------------------------

class CartesianPlanningParamsSetRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.arm_type = null;
      this.joint_mask = null;
    }
    else {
      if (initObj.hasOwnProperty('arm_type')) {
        this.arm_type = initObj.arm_type
      }
      else {
        this.arm_type = 0;
      }
      if (initObj.hasOwnProperty('joint_mask')) {
        this.joint_mask = initObj.joint_mask
      }
      else {
        this.joint_mask = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type CartesianPlanningParamsSetRequest
    // Serialize message field [arm_type]
    bufferOffset = _serializer.int8(obj.arm_type, buffer, bufferOffset);
    // Serialize message field [joint_mask]
    bufferOffset = _arraySerializer.bool(obj.joint_mask, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type CartesianPlanningParamsSetRequest
    let len;
    let data = new CartesianPlanningParamsSetRequest(null);
    // Deserialize message field [arm_type]
    data.arm_type = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [joint_mask]
    data.joint_mask = _arrayDeserializer.bool(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += object.joint_mask.length;
    return length + 5;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/CartesianPlanningParamsSetRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '82ee9f46bf2a6348f11591f36a84f67d';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    int8 arm_type                          # 机器人身体部位。 可以通过8421码进行叠加。参考 ArmTypeEnum.msg
    bool[] joint_mask                      # 指定部位参与笛卡尔空间规划的机器人身体部位关节开关数组. true为参与, false为不参与, 数组长度需要与arm_type对应的关节数量一致
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new CartesianPlanningParamsSetRequest(null);
    if (msg.arm_type !== undefined) {
      resolved.arm_type = msg.arm_type;
    }
    else {
      resolved.arm_type = 0
    }

    if (msg.joint_mask !== undefined) {
      resolved.joint_mask = msg.joint_mask;
    }
    else {
      resolved.joint_mask = []
    }

    return resolved;
    }
};

class CartesianPlanningParamsSetResponse {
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
    // Serializes a message object of type CartesianPlanningParamsSetResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type CartesianPlanningParamsSetResponse
    let len;
    let data = new CartesianPlanningParamsSetResponse(null);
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
    return 'upperlimb/CartesianPlanningParamsSetResponse';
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
    const resolved = new CartesianPlanningParamsSetResponse(null);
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
  Request: CartesianPlanningParamsSetRequest,
  Response: CartesianPlanningParamsSetResponse,
  md5sum() { return '640f59bb7076dc0c825f991462aa1694'; },
  datatype() { return 'upperlimb/CartesianPlanningParamsSet'; }
};
