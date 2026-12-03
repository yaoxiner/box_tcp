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

class CartesianPlanningParamsGetRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.arm_type = null;
    }
    else {
      if (initObj.hasOwnProperty('arm_type')) {
        this.arm_type = initObj.arm_type
      }
      else {
        this.arm_type = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type CartesianPlanningParamsGetRequest
    // Serialize message field [arm_type]
    bufferOffset = _serializer.int8(obj.arm_type, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type CartesianPlanningParamsGetRequest
    let len;
    let data = new CartesianPlanningParamsGetRequest(null);
    // Deserialize message field [arm_type]
    data.arm_type = _deserializer.int8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 1;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/CartesianPlanningParamsGetRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '14b7b73dd91f1a8565ae1f7e403e7da1';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    int8 arm_type                          # 机器人身体部位。 可以通过8421码进行叠加。参考 ArmTypeEnum.msg
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new CartesianPlanningParamsGetRequest(null);
    if (msg.arm_type !== undefined) {
      resolved.arm_type = msg.arm_type;
    }
    else {
      resolved.arm_type = 0
    }

    return resolved;
    }
};

class CartesianPlanningParamsGetResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.joint_mask = null;
      this.success = null;
      this.message = null;
    }
    else {
      if (initObj.hasOwnProperty('joint_mask')) {
        this.joint_mask = initObj.joint_mask
      }
      else {
        this.joint_mask = [];
      }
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
    // Serializes a message object of type CartesianPlanningParamsGetResponse
    // Serialize message field [joint_mask]
    bufferOffset = _arraySerializer.bool(obj.joint_mask, buffer, bufferOffset, null);
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type CartesianPlanningParamsGetResponse
    let len;
    let data = new CartesianPlanningParamsGetResponse(null);
    // Deserialize message field [joint_mask]
    data.joint_mask = _arrayDeserializer.bool(buffer, bufferOffset, null)
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += object.joint_mask.length;
    length += _getByteLength(object.message);
    return length + 9;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/CartesianPlanningParamsGetResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '037f3a032f89fe49b1f42942ae78f242';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool[] joint_mask                      # 指定部位参与笛卡尔空间规划的机器人身体部位关节开关数组. true为参与, false为不参与, 数组长度需要与arm_type对应的关节数量一致
    bool success
    string message
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new CartesianPlanningParamsGetResponse(null);
    if (msg.joint_mask !== undefined) {
      resolved.joint_mask = msg.joint_mask;
    }
    else {
      resolved.joint_mask = []
    }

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
  Request: CartesianPlanningParamsGetRequest,
  Response: CartesianPlanningParamsGetResponse,
  md5sum() { return 'a0357983804cbe3fe0393097c9c041e2'; },
  datatype() { return 'upperlimb/CartesianPlanningParamsGet'; }
};
