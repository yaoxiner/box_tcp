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

class IsSingularRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.joints = null;
      this.arm_type = null;
    }
    else {
      if (initObj.hasOwnProperty('joints')) {
        this.joints = initObj.joints
      }
      else {
        this.joints = [];
      }
      if (initObj.hasOwnProperty('arm_type')) {
        this.arm_type = initObj.arm_type
      }
      else {
        this.arm_type = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type IsSingularRequest
    // Serialize message field [joints]
    bufferOffset = _arraySerializer.float64(obj.joints, buffer, bufferOffset, null);
    // Serialize message field [arm_type]
    bufferOffset = _serializer.int8(obj.arm_type, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type IsSingularRequest
    let len;
    let data = new IsSingularRequest(null);
    // Deserialize message field [joints]
    data.joints = _arrayDeserializer.float64(buffer, bufferOffset, null)
    // Deserialize message field [arm_type]
    data.arm_type = _deserializer.int8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += 8 * object.joints.length;
    return length + 5;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/IsSingularRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '993a1bff38a38696fea689e179e9a386';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float64[] joints                     # 手臂关节数据      [rad]
    int8 arm_type                        # 参与笛卡尔空间规划的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new IsSingularRequest(null);
    if (msg.joints !== undefined) {
      resolved.joints = msg.joints;
    }
    else {
      resolved.joints = []
    }

    if (msg.arm_type !== undefined) {
      resolved.arm_type = msg.arm_type;
    }
    else {
      resolved.arm_type = 0
    }

    return resolved;
    }
};

class IsSingularResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
      this.is_singular = null;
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
      if (initObj.hasOwnProperty('is_singular')) {
        this.is_singular = initObj.is_singular
      }
      else {
        this.is_singular = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type IsSingularResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    // Serialize message field [is_singular]
    bufferOffset = _serializer.bool(obj.is_singular, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type IsSingularResponse
    let len;
    let data = new IsSingularResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [is_singular]
    data.is_singular = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    return length + 6;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/IsSingularResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '209c714f964ae75129bf7675a38b4e02';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool success
    string message
    bool is_singular                     # 请求的手臂关节是否在奇异位置
    
    
    
    #* robot model - arm type joint data length
    #* ------------------------------------------------
    #* | ID | ArmType   | WA1 | U1 | I2 | WA2 |
    #* ------------------------------------------------
    #* | 1  | LEFT_ARM  |  7  | 7  | 7  |  8  |
    #* | 2  | RIGHT_ARM |  7  | 7  | 7  |  8  |
    #* | 4  | NECK      |  2  | 2  | 2  |  2  |
    #* | 8  | WAIST     |  2  | 1  | 2  |  4  |
    #* | 16 | LIFT      |  1  | 0  | 0  |  0  |
    #* ------------------------------------------------
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new IsSingularResponse(null);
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

    if (msg.is_singular !== undefined) {
      resolved.is_singular = msg.is_singular;
    }
    else {
      resolved.is_singular = false
    }

    return resolved;
    }
};

module.exports = {
  Request: IsSingularRequest,
  Response: IsSingularResponse,
  md5sum() { return 'e9f2bdd7acd291d53796d48ba441ff1d'; },
  datatype() { return 'upperlimb/IsSingular'; }
};
