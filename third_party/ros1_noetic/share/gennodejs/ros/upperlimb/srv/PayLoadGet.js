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

let PayLoad = require('../msg/PayLoad.js');

//-----------------------------------------------------------

class PayLoadGetRequest {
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
    // Serializes a message object of type PayLoadGetRequest
    // Serialize message field [arm_type]
    bufferOffset = _serializer.int8(obj.arm_type, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type PayLoadGetRequest
    let len;
    let data = new PayLoadGetRequest(null);
    // Deserialize message field [arm_type]
    data.arm_type = _deserializer.int8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 1;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/PayLoadGetRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '14b7b73dd91f1a8565ae1f7e403e7da1';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    int8 arm_type                          # 机器人身体部位。 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new PayLoadGetRequest(null);
    if (msg.arm_type !== undefined) {
      resolved.arm_type = msg.arm_type;
    }
    else {
      resolved.arm_type = 0
    }

    return resolved;
    }
};

class PayLoadGetResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
      this.payload = null;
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
      if (initObj.hasOwnProperty('payload')) {
        this.payload = initObj.payload
      }
      else {
        this.payload = new PayLoad();
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type PayLoadGetResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    // Serialize message field [payload]
    bufferOffset = PayLoad.serialize(obj.payload, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type PayLoadGetResponse
    let len;
    let data = new PayLoadGetResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [payload]
    data.payload = PayLoad.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    return length + 37;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/PayLoadGetResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'f34c393de01910ac23b1d6e27dfe30a1';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool success
    string message
    upperlimb/PayLoad payload              # 负载信息
    
    
    
    
    
    
    #* ---------------------
    #* | ID | ArmType   | 
    #* ---------------------
    #* | 1  | LEFT_ARM  | 
    #* | 2  | RIGHT_ARM |  
    #* | 4  | NECK      |  
    #* | 8  | WAIST     |  
    #* | 16 | LIFT      |  
    #* ----------------------
    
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
    const resolved = new PayLoadGetResponse(null);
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

    if (msg.payload !== undefined) {
      resolved.payload = PayLoad.Resolve(msg.payload)
    }
    else {
      resolved.payload = new PayLoad()
    }

    return resolved;
    }
};

module.exports = {
  Request: PayLoadGetRequest,
  Response: PayLoadGetResponse,
  md5sum() { return '8da2659085de0fd141e4f7883e9dcb99'; },
  datatype() { return 'upperlimb/PayLoadGet'; }
};
