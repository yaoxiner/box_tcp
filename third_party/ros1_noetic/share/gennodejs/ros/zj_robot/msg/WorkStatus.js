// Auto-generated. Do not edit!

// (in-package zj_robot.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class WorkStatus {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.remain_work_time = null;
      this.work_time = null;
      this.walk_distance = null;
    }
    else {
      if (initObj.hasOwnProperty('remain_work_time')) {
        this.remain_work_time = initObj.remain_work_time
      }
      else {
        this.remain_work_time = 0;
      }
      if (initObj.hasOwnProperty('work_time')) {
        this.work_time = initObj.work_time
      }
      else {
        this.work_time = 0;
      }
      if (initObj.hasOwnProperty('walk_distance')) {
        this.walk_distance = initObj.walk_distance
      }
      else {
        this.walk_distance = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type WorkStatus
    // Serialize message field [remain_work_time]
    bufferOffset = _serializer.int32(obj.remain_work_time, buffer, bufferOffset);
    // Serialize message field [work_time]
    bufferOffset = _serializer.int32(obj.work_time, buffer, bufferOffset);
    // Serialize message field [walk_distance]
    bufferOffset = _serializer.float32(obj.walk_distance, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type WorkStatus
    let len;
    let data = new WorkStatus(null);
    // Deserialize message field [remain_work_time]
    data.remain_work_time = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [work_time]
    data.work_time = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [walk_distance]
    data.walk_distance = _deserializer.float32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 12;
  }

  static datatype() {
    // Returns string type for a message object
    return 'zj_robot/WorkStatus';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'cce883b9e11beb4412157355113ec025';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    int32 remain_work_time  # 剩余工作时长，单位分钟
    int32 work_time         # 运行时间，单位分钟
    float32 walk_distance   # 行进里程
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new WorkStatus(null);
    if (msg.remain_work_time !== undefined) {
      resolved.remain_work_time = msg.remain_work_time;
    }
    else {
      resolved.remain_work_time = 0
    }

    if (msg.work_time !== undefined) {
      resolved.work_time = msg.work_time;
    }
    else {
      resolved.work_time = 0
    }

    if (msg.walk_distance !== undefined) {
      resolved.walk_distance = msg.walk_distance;
    }
    else {
      resolved.walk_distance = 0.0
    }

    return resolved;
    }
};

module.exports = WorkStatus;
