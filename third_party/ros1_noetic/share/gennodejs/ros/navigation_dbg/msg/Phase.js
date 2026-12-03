// Auto-generated. Do not edit!

// (in-package navigation_dbg.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let State = require('./State.js');
let Control = require('./Control.js');

//-----------------------------------------------------------

class Phase {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.state = null;
      this.control = null;
    }
    else {
      if (initObj.hasOwnProperty('state')) {
        this.state = initObj.state
      }
      else {
        this.state = new State();
      }
      if (initObj.hasOwnProperty('control')) {
        this.control = initObj.control
      }
      else {
        this.control = new Control();
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type Phase
    // Serialize message field [state]
    bufferOffset = State.serialize(obj.state, buffer, bufferOffset);
    // Serialize message field [control]
    bufferOffset = Control.serialize(obj.control, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type Phase
    let len;
    let data = new Phase(null);
    // Deserialize message field [state]
    data.state = State.deserialize(buffer, bufferOffset);
    // Deserialize message field [control]
    data.control = Control.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 72;
  }

  static datatype() {
    // Returns string type for a message object
    return 'navigation_dbg/Phase';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'ddab28a9b47f3a35fd2f38c0d0260d13';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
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
    const resolved = new Phase(null);
    if (msg.state !== undefined) {
      resolved.state = State.Resolve(msg.state)
    }
    else {
      resolved.state = new State()
    }

    if (msg.control !== undefined) {
      resolved.control = Control.Resolve(msg.control)
    }
    else {
      resolved.control = new Control()
    }

    return resolved;
    }
};

module.exports = Phase;
