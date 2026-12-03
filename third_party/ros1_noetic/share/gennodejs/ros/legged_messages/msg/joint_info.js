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

class joint_info {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.jointsCurrentPosition = null;
      this.jointsCurrentVelocity = null;
      this.jointsCurrentTorque = null;
      this.jointsTargetPosition = null;
      this.jointsTargetVelocity = null;
      this.jointsTargetTorque = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('jointsCurrentPosition')) {
        this.jointsCurrentPosition = initObj.jointsCurrentPosition
      }
      else {
        this.jointsCurrentPosition = [];
      }
      if (initObj.hasOwnProperty('jointsCurrentVelocity')) {
        this.jointsCurrentVelocity = initObj.jointsCurrentVelocity
      }
      else {
        this.jointsCurrentVelocity = [];
      }
      if (initObj.hasOwnProperty('jointsCurrentTorque')) {
        this.jointsCurrentTorque = initObj.jointsCurrentTorque
      }
      else {
        this.jointsCurrentTorque = [];
      }
      if (initObj.hasOwnProperty('jointsTargetPosition')) {
        this.jointsTargetPosition = initObj.jointsTargetPosition
      }
      else {
        this.jointsTargetPosition = [];
      }
      if (initObj.hasOwnProperty('jointsTargetVelocity')) {
        this.jointsTargetVelocity = initObj.jointsTargetVelocity
      }
      else {
        this.jointsTargetVelocity = [];
      }
      if (initObj.hasOwnProperty('jointsTargetTorque')) {
        this.jointsTargetTorque = initObj.jointsTargetTorque
      }
      else {
        this.jointsTargetTorque = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type joint_info
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [jointsCurrentPosition]
    bufferOffset = _arraySerializer.float32(obj.jointsCurrentPosition, buffer, bufferOffset, null);
    // Serialize message field [jointsCurrentVelocity]
    bufferOffset = _arraySerializer.float32(obj.jointsCurrentVelocity, buffer, bufferOffset, null);
    // Serialize message field [jointsCurrentTorque]
    bufferOffset = _arraySerializer.float32(obj.jointsCurrentTorque, buffer, bufferOffset, null);
    // Serialize message field [jointsTargetPosition]
    bufferOffset = _arraySerializer.float32(obj.jointsTargetPosition, buffer, bufferOffset, null);
    // Serialize message field [jointsTargetVelocity]
    bufferOffset = _arraySerializer.float32(obj.jointsTargetVelocity, buffer, bufferOffset, null);
    // Serialize message field [jointsTargetTorque]
    bufferOffset = _arraySerializer.float32(obj.jointsTargetTorque, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type joint_info
    let len;
    let data = new joint_info(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [jointsCurrentPosition]
    data.jointsCurrentPosition = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [jointsCurrentVelocity]
    data.jointsCurrentVelocity = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [jointsCurrentTorque]
    data.jointsCurrentTorque = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [jointsTargetPosition]
    data.jointsTargetPosition = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [jointsTargetVelocity]
    data.jointsTargetVelocity = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [jointsTargetTorque]
    data.jointsTargetTorque = _arrayDeserializer.float32(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    length += 4 * object.jointsCurrentPosition.length;
    length += 4 * object.jointsCurrentVelocity.length;
    length += 4 * object.jointsCurrentTorque.length;
    length += 4 * object.jointsTargetPosition.length;
    length += 4 * object.jointsTargetVelocity.length;
    length += 4 * object.jointsTargetTorque.length;
    return length + 24;
  }

  static datatype() {
    // Returns string type for a message object
    return 'legged_messages/joint_info';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '383bce85cad4af5585d89d953cec06f2';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    std_msgs/Header header
    float32[] jointsCurrentPosition
    float32[] jointsCurrentVelocity
    float32[] jointsCurrentTorque
    float32[] jointsTargetPosition # after mpc optimized
    float32[] jointsTargetVelocity # after mpc optimized
    float32[] jointsTargetTorque # after mpc optimized
    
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
    const resolved = new joint_info(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.jointsCurrentPosition !== undefined) {
      resolved.jointsCurrentPosition = msg.jointsCurrentPosition;
    }
    else {
      resolved.jointsCurrentPosition = []
    }

    if (msg.jointsCurrentVelocity !== undefined) {
      resolved.jointsCurrentVelocity = msg.jointsCurrentVelocity;
    }
    else {
      resolved.jointsCurrentVelocity = []
    }

    if (msg.jointsCurrentTorque !== undefined) {
      resolved.jointsCurrentTorque = msg.jointsCurrentTorque;
    }
    else {
      resolved.jointsCurrentTorque = []
    }

    if (msg.jointsTargetPosition !== undefined) {
      resolved.jointsTargetPosition = msg.jointsTargetPosition;
    }
    else {
      resolved.jointsTargetPosition = []
    }

    if (msg.jointsTargetVelocity !== undefined) {
      resolved.jointsTargetVelocity = msg.jointsTargetVelocity;
    }
    else {
      resolved.jointsTargetVelocity = []
    }

    if (msg.jointsTargetTorque !== undefined) {
      resolved.jointsTargetTorque = msg.jointsTargetTorque;
    }
    else {
      resolved.jointsTargetTorque = []
    }

    return resolved;
    }
};

module.exports = joint_info;
