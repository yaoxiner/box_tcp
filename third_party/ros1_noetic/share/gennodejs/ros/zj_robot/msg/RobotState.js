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

class RobotState {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.state = null;
      this.state_info = null;
    }
    else {
      if (initObj.hasOwnProperty('state')) {
        this.state = initObj.state
      }
      else {
        this.state = 0;
      }
      if (initObj.hasOwnProperty('state_info')) {
        this.state_info = initObj.state_info
      }
      else {
        this.state_info = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type RobotState
    // Serialize message field [state]
    bufferOffset = _serializer.uint8(obj.state, buffer, bufferOffset);
    // Serialize message field [state_info]
    bufferOffset = _serializer.string(obj.state_info, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type RobotState
    let len;
    let data = new RobotState(null);
    // Deserialize message field [state]
    data.state = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [state_info]
    data.state_info = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.state_info);
    return length + 5;
  }

  static datatype() {
    // Returns string type for a message object
    return 'zj_robot/RobotState';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '4427d21eeeb9f8b2c936a015a6519e37';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    uint8 state         # State enums ; state: 5
    string state_info   # 打印目前获取的状态 ；state_info: "STATE_ROBOT_RUN"
    
    # State enums
    uint8 STATE_ROBOT_NULL = 0
    uint8 STATE_ROBOT_CONFIG = 1
    uint8 STATE_ROBOT_ON = 2
    uint8 STATE_ROBOT_START = 3
    uint8 STATE_ROBOT_INIT = 4
    uint8 STATE_ROBOT_RUN = 5
    uint8 STATE_ROBOT_HALT = 6
    uint8 STATE_ROBOT_STOP = 7
    uint8 STATE_ROBOT_OFF = 8
    uint8 STATE_ROBOT_ERR = 9
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new RobotState(null);
    if (msg.state !== undefined) {
      resolved.state = msg.state;
    }
    else {
      resolved.state = 0
    }

    if (msg.state_info !== undefined) {
      resolved.state_info = msg.state_info;
    }
    else {
      resolved.state_info = ''
    }

    return resolved;
    }
};

// Constants for message
RobotState.Constants = {
  STATE_ROBOT_NULL: 0,
  STATE_ROBOT_CONFIG: 1,
  STATE_ROBOT_ON: 2,
  STATE_ROBOT_START: 3,
  STATE_ROBOT_INIT: 4,
  STATE_ROBOT_RUN: 5,
  STATE_ROBOT_HALT: 6,
  STATE_ROBOT_STOP: 7,
  STATE_ROBOT_OFF: 8,
  STATE_ROBOT_ERR: 9,
}

module.exports = RobotState;
