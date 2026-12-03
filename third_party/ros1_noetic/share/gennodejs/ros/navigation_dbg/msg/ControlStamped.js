// Auto-generated. Do not edit!

// (in-package navigation_dbg.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let Control = require('./Control.js');

//-----------------------------------------------------------

class ControlStamped {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.control = null;
      this.t = null;
    }
    else {
      if (initObj.hasOwnProperty('control')) {
        this.control = initObj.control
      }
      else {
        this.control = new Control();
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
    // Serializes a message object of type ControlStamped
    // Serialize message field [control]
    bufferOffset = Control.serialize(obj.control, buffer, bufferOffset);
    // Serialize message field [t]
    bufferOffset = _serializer.float64(obj.t, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type ControlStamped
    let len;
    let data = new ControlStamped(null);
    // Deserialize message field [control]
    data.control = Control.deserialize(buffer, bufferOffset);
    // Deserialize message field [t]
    data.t = _deserializer.float64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 32;
  }

  static datatype() {
    // Returns string type for a message object
    return 'navigation_dbg/ControlStamped';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '8e4c5b0804572f065bd7ddb849e0c2f6';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # ControlStamped.msg
    
    Control control
    float64 t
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
    const resolved = new ControlStamped(null);
    if (msg.control !== undefined) {
      resolved.control = Control.Resolve(msg.control)
    }
    else {
      resolved.control = new Control()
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

module.exports = ControlStamped;
