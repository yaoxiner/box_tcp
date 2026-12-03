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

class FaceShowRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.media_path = null;
      this.loop = null;
      this.duration = null;
    }
    else {
      if (initObj.hasOwnProperty('media_path')) {
        this.media_path = initObj.media_path
      }
      else {
        this.media_path = '';
      }
      if (initObj.hasOwnProperty('loop')) {
        this.loop = initObj.loop
      }
      else {
        this.loop = false;
      }
      if (initObj.hasOwnProperty('duration')) {
        this.duration = initObj.duration
      }
      else {
        this.duration = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type FaceShowRequest
    // Serialize message field [media_path]
    bufferOffset = _serializer.string(obj.media_path, buffer, bufferOffset);
    // Serialize message field [loop]
    bufferOffset = _serializer.bool(obj.loop, buffer, bufferOffset);
    // Serialize message field [duration]
    bufferOffset = _serializer.float32(obj.duration, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type FaceShowRequest
    let len;
    let data = new FaceShowRequest(null);
    // Deserialize message field [media_path]
    data.media_path = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [loop]
    data.loop = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [duration]
    data.duration = _deserializer.float32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.media_path);
    return length + 9;
  }

  static datatype() {
    // Returns string type for a service object
    return 'zj_robot/FaceShowRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '7536f577d00e7002ba4f806331e877a6';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # 请求部分：指定要播放的媒体信息
    string media_path    # 媒体文件路径，可以是图片或视频
    bool loop            # 是否循环播放，true为循环，false为播放一次
    float32 duration       # 播放时长(秒)，0表示直到结束
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new FaceShowRequest(null);
    if (msg.media_path !== undefined) {
      resolved.media_path = msg.media_path;
    }
    else {
      resolved.media_path = ''
    }

    if (msg.loop !== undefined) {
      resolved.loop = msg.loop;
    }
    else {
      resolved.loop = false
    }

    if (msg.duration !== undefined) {
      resolved.duration = msg.duration;
    }
    else {
      resolved.duration = 0.0
    }

    return resolved;
    }
};

class FaceShowResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
      this.status_code = null;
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
      if (initObj.hasOwnProperty('status_code')) {
        this.status_code = initObj.status_code
      }
      else {
        this.status_code = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type FaceShowResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    // Serialize message field [status_code]
    bufferOffset = _serializer.int32(obj.status_code, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type FaceShowResponse
    let len;
    let data = new FaceShowResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [status_code]
    data.status_code = _deserializer.int32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    return length + 9;
  }

  static datatype() {
    // Returns string type for a service object
    return 'zj_robot/FaceShowResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '26a232f148696b6d603eff569264e9c3';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # 响应部分：返回播放操作的结果
    bool success         # 操作是否成功
    string message       # 状态信息，如成功或错误原因
    int32 status_code    # 状态码，0表示成功，非0表示错误类型
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new FaceShowResponse(null);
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

    if (msg.status_code !== undefined) {
      resolved.status_code = msg.status_code;
    }
    else {
      resolved.status_code = 0
    }

    return resolved;
    }
};

module.exports = {
  Request: FaceShowRequest,
  Response: FaceShowResponse,
  md5sum() { return 'ab87f5494a52c6a3f5b8ba3e79e311ab'; },
  datatype() { return 'zj_robot/FaceShow'; }
};
