// Auto-generated. Do not edit!

// (in-package upperlimb.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let PayLoad = require('../msg/PayLoad.js');

//-----------------------------------------------------------


//-----------------------------------------------------------

class PayLoadSetRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.payload = null;
      this.arm_type = null;
    }
    else {
      if (initObj.hasOwnProperty('payload')) {
        this.payload = initObj.payload
      }
      else {
        this.payload = new PayLoad();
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
    // Serializes a message object of type PayLoadSetRequest
    // Serialize message field [payload]
    bufferOffset = PayLoad.serialize(obj.payload, buffer, bufferOffset);
    // Serialize message field [arm_type]
    bufferOffset = _serializer.int8(obj.arm_type, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type PayLoadSetRequest
    let len;
    let data = new PayLoadSetRequest(null);
    // Deserialize message field [payload]
    data.payload = PayLoad.deserialize(buffer, bufferOffset);
    // Deserialize message field [arm_type]
    data.arm_type = _deserializer.int8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 33;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/PayLoadSetRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '21e525b3eb2bd68b87668d4c12ddbf7d';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    upperlimb/PayLoad payload              # 负载信息
    int8 arm_type                          # 该数据结构只支持左臂或右臂,参考 ArmTypeEnum.msg
    
    ================================================================================
    MSG: upperlimb/PayLoad
    float64 mass              # 负载质量  unit:kg
    geometry_msgs/Point cog   # 负载质心位置（x,y,z）（末端坐标系为参考） unit:m
    ================================================================================
    MSG: geometry_msgs/Point
    # This contains the position of a point in free space
    float64 x
    float64 y
    float64 z
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new PayLoadSetRequest(null);
    if (msg.payload !== undefined) {
      resolved.payload = PayLoad.Resolve(msg.payload)
    }
    else {
      resolved.payload = new PayLoad()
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

class PayLoadSetResponse {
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
    // Serializes a message object of type PayLoadSetResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type PayLoadSetResponse
    let len;
    let data = new PayLoadSetResponse(null);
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
    return 'upperlimb/PayLoadSetResponse';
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
    
    
    
    
    
    #* ---------------------
    #* | ID | ArmType   | 
    #* ---------------------
    #* | 1  | LEFT_ARM  | 
    #* | 2  | RIGHT_ARM |  
    #* | 4  | NECK      |  
    #* | 8  | WAIST     |  
    #* | 16 | LIFT      |  
    #* ----------------------
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new PayLoadSetResponse(null);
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
  Request: PayLoadSetRequest,
  Response: PayLoadSetResponse,
  md5sum() { return '9599171d90445f31bc16153e62a0127c'; },
  datatype() { return 'upperlimb/PayLoadSet'; }
};
