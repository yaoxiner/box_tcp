// Auto-generated. Do not edit!

// (in-package module_common_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let ErrorInfo = require('./ErrorInfo.js');

//-----------------------------------------------------------

class ModuleStatus {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.status = null;
      this.error_info = null;
    }
    else {
      if (initObj.hasOwnProperty('status')) {
        this.status = initObj.status
      }
      else {
        this.status = 0;
      }
      if (initObj.hasOwnProperty('error_info')) {
        this.error_info = initObj.error_info
      }
      else {
        this.error_info = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type ModuleStatus
    // Serialize message field [status]
    bufferOffset = _serializer.int32(obj.status, buffer, bufferOffset);
    // Serialize message field [error_info]
    // Serialize the length for message field [error_info]
    bufferOffset = _serializer.uint32(obj.error_info.length, buffer, bufferOffset);
    obj.error_info.forEach((val) => {
      bufferOffset = ErrorInfo.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type ModuleStatus
    let len;
    let data = new ModuleStatus(null);
    // Deserialize message field [status]
    data.status = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [error_info]
    // Deserialize array length for message field [error_info]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.error_info = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.error_info[i] = ErrorInfo.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    object.error_info.forEach((val) => {
      length += ErrorInfo.getMessageSize(val);
    });
    return length + 8;
  }

  static datatype() {
    // Returns string type for a message object
    return 'module_common_msgs/ModuleStatus';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'd41b0e68657ab3a0e0501d5aec5e571e';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    int32 IDLE =         0 # 算法未启动 / 无任务分配
    int32 INITIALIZING = 1 # 算法启动阶段
    int32 RUNNING =      2 # 算法正常迭代
    int32 PAUSED =       3 # 算法临时暂停
    int32 COMPLETED =    4 # 单次任务结束
    int32 DEGRADED =     5 # 算法非最优运行
    int32 ERROR =        6 # 算法核心故障
    int32 RECOVERING =   7 # 异常后尝试恢复
    int32 SYNCING =      8 # 算法等待上下游数据
    
    
    int32 status        # 算法运行状态
    ErrorInfo[] error_info
      
    ================================================================================
    MSG: module_common_msgs/ErrorInfo
    int32 code          # 算法错误码
    string message      # 错误码详细信息
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new ModuleStatus(null);
    if (msg.status !== undefined) {
      resolved.status = msg.status;
    }
    else {
      resolved.status = 0
    }

    if (msg.error_info !== undefined) {
      resolved.error_info = new Array(msg.error_info.length);
      for (let i = 0; i < resolved.error_info.length; ++i) {
        resolved.error_info[i] = ErrorInfo.Resolve(msg.error_info[i]);
      }
    }
    else {
      resolved.error_info = []
    }

    return resolved;
    }
};

// Constants for message
ModuleStatus.Constants = {
  IDLE: 0,
  INITIALIZING: 1,
  RUNNING: 2,
  PAUSED: 3,
  COMPLETED: 4,
  DEGRADED: 5,
  ERROR: 6,
  RECOVERING: 7,
  SYNCING: 8,
}

module.exports = ModuleStatus;
