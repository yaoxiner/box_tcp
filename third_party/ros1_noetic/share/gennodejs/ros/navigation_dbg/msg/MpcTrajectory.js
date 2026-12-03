// Auto-generated. Do not edit!

// (in-package navigation_dbg.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let StateStamped = require('./StateStamped.js');
let PhaseStamped = require('./PhaseStamped.js');

//-----------------------------------------------------------

class MpcTrajectory {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.stamp = null;
      this.solve_time = null;
      this.ref_trajectory = null;
      this.pred_trajectory = null;
    }
    else {
      if (initObj.hasOwnProperty('stamp')) {
        this.stamp = initObj.stamp
      }
      else {
        this.stamp = 0;
      }
      if (initObj.hasOwnProperty('solve_time')) {
        this.solve_time = initObj.solve_time
      }
      else {
        this.solve_time = 0;
      }
      if (initObj.hasOwnProperty('ref_trajectory')) {
        this.ref_trajectory = initObj.ref_trajectory
      }
      else {
        this.ref_trajectory = [];
      }
      if (initObj.hasOwnProperty('pred_trajectory')) {
        this.pred_trajectory = initObj.pred_trajectory
      }
      else {
        this.pred_trajectory = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type MpcTrajectory
    // Serialize message field [stamp]
    bufferOffset = _serializer.uint64(obj.stamp, buffer, bufferOffset);
    // Serialize message field [solve_time]
    bufferOffset = _serializer.uint64(obj.solve_time, buffer, bufferOffset);
    // Serialize message field [ref_trajectory]
    // Serialize the length for message field [ref_trajectory]
    bufferOffset = _serializer.uint32(obj.ref_trajectory.length, buffer, bufferOffset);
    obj.ref_trajectory.forEach((val) => {
      bufferOffset = StateStamped.serialize(val, buffer, bufferOffset);
    });
    // Serialize message field [pred_trajectory]
    // Serialize the length for message field [pred_trajectory]
    bufferOffset = _serializer.uint32(obj.pred_trajectory.length, buffer, bufferOffset);
    obj.pred_trajectory.forEach((val) => {
      bufferOffset = PhaseStamped.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MpcTrajectory
    let len;
    let data = new MpcTrajectory(null);
    // Deserialize message field [stamp]
    data.stamp = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [solve_time]
    data.solve_time = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [ref_trajectory]
    // Deserialize array length for message field [ref_trajectory]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.ref_trajectory = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.ref_trajectory[i] = StateStamped.deserialize(buffer, bufferOffset)
    }
    // Deserialize message field [pred_trajectory]
    // Deserialize array length for message field [pred_trajectory]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.pred_trajectory = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.pred_trajectory[i] = PhaseStamped.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += 56 * object.ref_trajectory.length;
    length += 80 * object.pred_trajectory.length;
    return length + 24;
  }

  static datatype() {
    // Returns string type for a message object
    return 'navigation_dbg/MpcTrajectory';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'aedaa9f8f3fb471d005d58e3f79bcc4b';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # MpcTrajectory.msg
    
    uint64 stamp                      # 时间戳(ms)
    uint64 solve_time                 # 求解耗时(ms)
    StateStamped[] ref_trajectory     # 参考轨迹
    PhaseStamped[] pred_trajectory    # 预测轨迹
    ================================================================================
    MSG: navigation_dbg/StateStamped
    # StateStamped.msg
    
    State state
    float64 t
    ================================================================================
    MSG: navigation_dbg/State
    # State.msg
    
    float64 x
    float64 y
    float64 phi
    float64 u
    float64 v
    float64 r
    ================================================================================
    MSG: navigation_dbg/PhaseStamped
    # PhaseStamped.msg
    
    Phase phase
    float64 t
    ================================================================================
    MSG: navigation_dbg/Phase
    # Phase.msg
    
    State state
    Control control
    ================================================================================
    MSG: navigation_dbg/Control
    # Control.msg
    
    float64 ax
    float64 ay
    float64 alpha
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new MpcTrajectory(null);
    if (msg.stamp !== undefined) {
      resolved.stamp = msg.stamp;
    }
    else {
      resolved.stamp = 0
    }

    if (msg.solve_time !== undefined) {
      resolved.solve_time = msg.solve_time;
    }
    else {
      resolved.solve_time = 0
    }

    if (msg.ref_trajectory !== undefined) {
      resolved.ref_trajectory = new Array(msg.ref_trajectory.length);
      for (let i = 0; i < resolved.ref_trajectory.length; ++i) {
        resolved.ref_trajectory[i] = StateStamped.Resolve(msg.ref_trajectory[i]);
      }
    }
    else {
      resolved.ref_trajectory = []
    }

    if (msg.pred_trajectory !== undefined) {
      resolved.pred_trajectory = new Array(msg.pred_trajectory.length);
      for (let i = 0; i < resolved.pred_trajectory.length; ++i) {
        resolved.pred_trajectory[i] = PhaseStamped.Resolve(msg.pred_trajectory[i]);
      }
    }
    else {
      resolved.pred_trajectory = []
    }

    return resolved;
    }
};

module.exports = MpcTrajectory;
