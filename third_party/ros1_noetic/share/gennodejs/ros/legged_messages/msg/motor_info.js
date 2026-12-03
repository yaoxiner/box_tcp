// Auto-generated. Do not edit!

// (in-package legged_messages.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class motor_info {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.motorsCurrentPosition = null;
      this.motorsCurrentVelocity = null;
      this.motorsCurrentTorque = null;
      this.motorsCurrentTempreture = null;
      this.motorsCurrent = null;
      this.motorsTargetPosition = null;
      this.motorsTargetVelocity = null;
      this.motorsTargetTorque = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('motorsCurrentPosition')) {
        this.motorsCurrentPosition = initObj.motorsCurrentPosition
      }
      else {
        this.motorsCurrentPosition = [];
      }
      if (initObj.hasOwnProperty('motorsCurrentVelocity')) {
        this.motorsCurrentVelocity = initObj.motorsCurrentVelocity
      }
      else {
        this.motorsCurrentVelocity = [];
      }
      if (initObj.hasOwnProperty('motorsCurrentTorque')) {
        this.motorsCurrentTorque = initObj.motorsCurrentTorque
      }
      else {
        this.motorsCurrentTorque = [];
      }
      if (initObj.hasOwnProperty('motorsCurrentTempreture')) {
        this.motorsCurrentTempreture = initObj.motorsCurrentTempreture
      }
      else {
        this.motorsCurrentTempreture = [];
      }
      if (initObj.hasOwnProperty('motorsCurrent')) {
        this.motorsCurrent = initObj.motorsCurrent
      }
      else {
        this.motorsCurrent = [];
      }
      if (initObj.hasOwnProperty('motorsTargetPosition')) {
        this.motorsTargetPosition = initObj.motorsTargetPosition
      }
      else {
        this.motorsTargetPosition = [];
      }
      if (initObj.hasOwnProperty('motorsTargetVelocity')) {
        this.motorsTargetVelocity = initObj.motorsTargetVelocity
      }
      else {
        this.motorsTargetVelocity = [];
      }
      if (initObj.hasOwnProperty('motorsTargetTorque')) {
        this.motorsTargetTorque = initObj.motorsTargetTorque
      }
      else {
        this.motorsTargetTorque = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type motor_info
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [motorsCurrentPosition]
    bufferOffset = _arraySerializer.float32(obj.motorsCurrentPosition, buffer, bufferOffset, null);
    // Serialize message field [motorsCurrentVelocity]
    bufferOffset = _arraySerializer.float32(obj.motorsCurrentVelocity, buffer, bufferOffset, null);
    // Serialize message field [motorsCurrentTorque]
    bufferOffset = _arraySerializer.float32(obj.motorsCurrentTorque, buffer, bufferOffset, null);
    // Serialize message field [motorsCurrentTempreture]
    bufferOffset = _arraySerializer.float32(obj.motorsCurrentTempreture, buffer, bufferOffset, null);
    // Serialize message field [motorsCurrent]
    bufferOffset = _arraySerializer.float32(obj.motorsCurrent, buffer, bufferOffset, null);
    // Serialize message field [motorsTargetPosition]
    bufferOffset = _arraySerializer.float32(obj.motorsTargetPosition, buffer, bufferOffset, null);
    // Serialize message field [motorsTargetVelocity]
    bufferOffset = _arraySerializer.float32(obj.motorsTargetVelocity, buffer, bufferOffset, null);
    // Serialize message field [motorsTargetTorque]
    bufferOffset = _arraySerializer.float32(obj.motorsTargetTorque, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type motor_info
    let len;
    let data = new motor_info(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [motorsCurrentPosition]
    data.motorsCurrentPosition = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [motorsCurrentVelocity]
    data.motorsCurrentVelocity = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [motorsCurrentTorque]
    data.motorsCurrentTorque = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [motorsCurrentTempreture]
    data.motorsCurrentTempreture = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [motorsCurrent]
    data.motorsCurrent = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [motorsTargetPosition]
    data.motorsTargetPosition = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [motorsTargetVelocity]
    data.motorsTargetVelocity = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [motorsTargetTorque]
    data.motorsTargetTorque = _arrayDeserializer.float32(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    length += 4 * object.motorsCurrentPosition.length;
    length += 4 * object.motorsCurrentVelocity.length;
    length += 4 * object.motorsCurrentTorque.length;
    length += 4 * object.motorsCurrentTempreture.length;
    length += 4 * object.motorsCurrent.length;
    length += 4 * object.motorsTargetPosition.length;
    length += 4 * object.motorsTargetVelocity.length;
    length += 4 * object.motorsTargetTorque.length;
    return length + 32;
  }

  static datatype() {
    // Returns string type for a message object
    return 'legged_messages/motor_info';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '04314ea92f60c859c2daf127c4256b2c';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    std_msgs/Header header
    float32[] motorsCurrentPosition
    float32[] motorsCurrentVelocity
    float32[] motorsCurrentTorque
    float32[] motorsCurrentTempreture
    float32[] motorsCurrent
    float32[] motorsTargetPosition # after mpc optimized
    float32[] motorsTargetVelocity # after mpc optimized
    float32[] motorsTargetTorque # after mpc optimized
    
    ================================================================================
    MSG: std_msgs/Header
    # Standard metadata for higher-level stamped data types.
    # This is generally used to communicate timestamped data 
    # in a particular coordinate frame.
    # 
    # sequence ID: consecutively increasing ID 
    uint32 seq
    #Two-integer timestamp that is expressed as:
    # * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')
    # * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')
    # time-handling sugar is provided by the client library
    time stamp
    #Frame this data is associated with
    string frame_id
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new motor_info(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.motorsCurrentPosition !== undefined) {
      resolved.motorsCurrentPosition = msg.motorsCurrentPosition;
    }
    else {
      resolved.motorsCurrentPosition = []
    }

    if (msg.motorsCurrentVelocity !== undefined) {
      resolved.motorsCurrentVelocity = msg.motorsCurrentVelocity;
    }
    else {
      resolved.motorsCurrentVelocity = []
    }

    if (msg.motorsCurrentTorque !== undefined) {
      resolved.motorsCurrentTorque = msg.motorsCurrentTorque;
    }
    else {
      resolved.motorsCurrentTorque = []
    }

    if (msg.motorsCurrentTempreture !== undefined) {
      resolved.motorsCurrentTempreture = msg.motorsCurrentTempreture;
    }
    else {
      resolved.motorsCurrentTempreture = []
    }

    if (msg.motorsCurrent !== undefined) {
      resolved.motorsCurrent = msg.motorsCurrent;
    }
    else {
      resolved.motorsCurrent = []
    }

    if (msg.motorsTargetPosition !== undefined) {
      resolved.motorsTargetPosition = msg.motorsTargetPosition;
    }
    else {
      resolved.motorsTargetPosition = []
    }

    if (msg.motorsTargetVelocity !== undefined) {
      resolved.motorsTargetVelocity = msg.motorsTargetVelocity;
    }
    else {
      resolved.motorsTargetVelocity = []
    }

    if (msg.motorsTargetTorque !== undefined) {
      resolved.motorsTargetTorque = msg.motorsTargetTorque;
    }
    else {
      resolved.motorsTargetTorque = []
    }

    return resolved;
    }
};

module.exports = motor_info;
