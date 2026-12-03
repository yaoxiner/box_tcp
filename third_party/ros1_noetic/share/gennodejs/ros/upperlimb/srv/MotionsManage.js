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

let MotionInfo = require('../msg/MotionInfo.js');

//-----------------------------------------------------------

class MotionsManageRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.filename = null;
      this.alias = null;
    }
    else {
      if (initObj.hasOwnProperty('filename')) {
        this.filename = initObj.filename
      }
      else {
        this.filename = '';
      }
      if (initObj.hasOwnProperty('alias')) {
        this.alias = initObj.alias
      }
      else {
        this.alias = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type MotionsManageRequest
    // Serialize message field [filename]
    bufferOffset = _serializer.string(obj.filename, buffer, bufferOffset);
    // Serialize message field [alias]
    bufferOffset = _serializer.string(obj.alias, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MotionsManageRequest
    let len;
    let data = new MotionsManageRequest(null);
    // Deserialize message field [filename]
    data.filename = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [alias]
    data.alias = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.filename);
    length += _getByteLength(object.alias);
    return length + 8;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/MotionsManageRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '3ab84587f24f353ab08978bc0925c82f';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string filename              # 动作文件名称 (只检索后缀为.h5的文件,且符合内置规范的h5文件)
    string alias                 # 动作别名,如果为空,默认为动作文件名称
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new MotionsManageRequest(null);
    if (msg.filename !== undefined) {
      resolved.filename = msg.filename;
    }
    else {
      resolved.filename = ''
    }

    if (msg.alias !== undefined) {
      resolved.alias = msg.alias;
    }
    else {
      resolved.alias = ''
    }

    return resolved;
    }
};

class MotionsManageResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
      this.info = null;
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
      if (initObj.hasOwnProperty('info')) {
        this.info = initObj.info
      }
      else {
        this.info = new MotionInfo();
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type MotionsManageResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    // Serialize message field [info]
    bufferOffset = MotionInfo.serialize(obj.info, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MotionsManageResponse
    let len;
    let data = new MotionsManageResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [info]
    data.info = MotionInfo.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    length += MotionInfo.getMessageSize(object.info);
    return length + 5;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/MotionsManageResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'acef9206ad45932040268ac9b1f25eb2';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool success
    string message
    upperlimb/MotionInfo info    # 如果成功加载,则为该动作的详细信息. (详细信息中会返回动作文件的第一个点数据,用户可利用该点数据自行运行到第一个点,然后再决定是否执行动作文件)
    
    
    
    # 当进行load时,alias可以为空,为空默认为动作文件名称
    # 当进行unload时,filename和alias可以只传一个,也可以都传,但是都传的话,需要确保两者是匹配的,否则会unload failed
    
    ================================================================================
    MSG: upperlimb/MotionInfo
    string filename         # 动作文件名称
    string alias            # 别名
    int8 arm_type           # 关节类型
    float64[] joints        # 第一个点数据
    int64 number            # 点位数量             
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new MotionsManageResponse(null);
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

    if (msg.info !== undefined) {
      resolved.info = MotionInfo.Resolve(msg.info)
    }
    else {
      resolved.info = new MotionInfo()
    }

    return resolved;
    }
};

module.exports = {
  Request: MotionsManageRequest,
  Response: MotionsManageResponse,
  md5sum() { return 'a24427f785f065c2e66be93208e1f832'; },
  datatype() { return 'upperlimb/MotionsManage'; }
};
