// Auto-generated. Do not edit!

// (in-package navigation_dbg.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let Phase = require('./Phase.js');

//-----------------------------------------------------------

class PhaseStamped {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.phase = null;
      this.t = null;
    }
    else {
      if (initObj.hasOwnProperty('phase')) {
        this.phase = initObj.phase
      }
      else {
        this.phase = new Phase();
      }
      if (initObj.hasOwnProperty('t')) {
        this.t = initObj.t
      }
      else {
        this.t = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type PhaseStamped
    // Serialize message field [phase]
    bufferOffset = Phase.serialize(obj.phase, buffer, bufferOffset);
    // Serialize message field [t]
    bufferOffset = _serializer.float64(obj.t, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type PhaseStamped
    let len;
    let data = new PhaseStamped(null);
    // Deserialize message field [phase]
    data.phase = Phase.deserialize(buffer, bufferOffset);
    // Deserialize message field [t]
    data.t = _deserializer.float64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 80;
  }

  static datatype() {
    // Returns string type for a message object
    return 'navigation_dbg/PhaseStamped';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '82bfcb348042af648667edf26c1a105e';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # PhaseStamped.msg
    
    Phase phase
    float64 t
    ================================================================================
    MSG: navigation_dbg/Phase
    # Phase.msg
    
    State state
    Control control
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
    const resolved = new PhaseStamped(null);
    if (msg.phase !== undefined) {
      resolved.phase = Phase.Resolve(msg.phase)
    }
    else {
      resolved.phase = new Phase()
    }

    if (msg.t !== undefined) {
      resolved.t = msg.t;
    }
    else {
      resolved.t = 0.0
    }

    return resolved;
    }
};

module.exports = PhaseStamped;
