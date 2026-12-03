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

class end_effector_info {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.endEffectorCurrentForce = null;
      this.endEffectorCurrentPosition = null;
      this.endEffectorCurrentVelocity = null;
      this.endEffectorTargetForce = null;
      this.endEffectorTargetPosition = null;
      this.endEffectorTargetVelocity = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('endEffectorCurrentForce')) {
        this.endEffectorCurrentForce = initObj.endEffectorCurrentForce
      }
      else {
        this.endEffectorCurrentForce = [];
      }
      if (initObj.hasOwnProperty('endEffectorCurrentPosition')) {
        this.endEffectorCurrentPosition = initObj.endEffectorCurrentPosition
      }
      else {
        this.endEffectorCurrentPosition = [];
      }
      if (initObj.hasOwnProperty('endEffectorCurrentVelocity')) {
        this.endEffectorCurrentVelocity = initObj.endEffectorCurrentVelocity
      }
      else {
        this.endEffectorCurrentVelocity = [];
      }
      if (initObj.hasOwnProperty('endEffectorTargetForce')) {
        this.endEffectorTargetForce = initObj.endEffectorTargetForce
      }
      else {
        this.endEffectorTargetForce = [];
      }
      if (initObj.hasOwnProperty('endEffectorTargetPosition')) {
        this.endEffectorTargetPosition = initObj.endEffectorTargetPosition
      }
      else {
        this.endEffectorTargetPosition = [];
      }
      if (initObj.hasOwnProperty('endEffectorTargetVelocity')) {
        this.endEffectorTargetVelocity = initObj.endEffectorTargetVelocity
      }
      else {
        this.endEffectorTargetVelocity = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type end_effector_info
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [endEffectorCurrentForce]
    bufferOffset = _arraySerializer.float32(obj.endEffectorCurrentForce, buffer, bufferOffset, null);
    // Serialize message field [endEffectorCurrentPosition]
    bufferOffset = _arraySerializer.float32(obj.endEffectorCurrentPosition, buffer, bufferOffset, null);
    // Serialize message field [endEffectorCurrentVelocity]
    bufferOffset = _arraySerializer.float32(obj.endEffectorCurrentVelocity, buffer, bufferOffset, null);
    // Serialize message field [endEffectorTargetForce]
    bufferOffset = _arraySerializer.float32(obj.endEffectorTargetForce, buffer, bufferOffset, null);
    // Serialize message field [endEffectorTargetPosition]
    bufferOffset = _arraySerializer.float32(obj.endEffectorTargetPosition, buffer, bufferOffset, null);
    // Serialize message field [endEffectorTargetVelocity]
    bufferOffset = _arraySerializer.float32(obj.endEffectorTargetVelocity, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type end_effector_info
    let len;
    let data = new end_effector_info(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [endEffectorCurrentForce]
    data.endEffectorCurrentForce = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [endEffectorCurrentPosition]
    data.endEffectorCurrentPosition = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [endEffectorCurrentVelocity]
    data.endEffectorCurrentVelocity = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [endEffectorTargetForce]
    data.endEffectorTargetForce = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [endEffectorTargetPosition]
    data.endEffectorTargetPosition = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [endEffectorTargetVelocity]
    data.endEffectorTargetVelocity = _arrayDeserializer.float32(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    length += 4 * object.endEffectorCurrentForce.length;
    length += 4 * object.endEffectorCurrentPosition.length;
    length += 4 * object.endEffectorCurrentVelocity.length;
    length += 4 * object.endEffectorTargetForce.length;
    length += 4 * object.endEffectorTargetPosition.length;
    length += 4 * object.endEffectorTargetVelocity.length;
    return length + 24;
  }

  static datatype() {
    // Returns string type for a message object
    return 'legged_messages/end_effector_info';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'cc5cd9efe0b144ce869a0476dbbf89b5';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    std_msgs/Header header
    float32[] endEffectorCurrentForce
    float32[] endEffectorCurrentPosition
    float32[] endEffectorCurrentVelocity
    float32[] endEffectorTargetForce
    float32[] endEffectorTargetPosition
    float32[] endEffectorTargetVelocity
    
    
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
    const resolved = new end_effector_info(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.endEffectorCurrentForce !== undefined) {
      resolved.endEffectorCurrentForce = msg.endEffectorCurrentForce;
    }
    else {
      resolved.endEffectorCurrentForce = []
    }

    if (msg.endEffectorCurrentPosition !== undefined) {
      resolved.endEffectorCurrentPosition = msg.endEffectorCurrentPosition;
    }
    else {
      resolved.endEffectorCurrentPosition = []
    }

    if (msg.endEffectorCurrentVelocity !== undefined) {
      resolved.endEffectorCurrentVelocity = msg.endEffectorCurrentVelocity;
    }
    else {
      resolved.endEffectorCurrentVelocity = []
    }

    if (msg.endEffectorTargetForce !== undefined) {
      resolved.endEffectorTargetForce = msg.endEffectorTargetForce;
    }
    else {
      resolved.endEffectorTargetForce = []
    }

    if (msg.endEffectorTargetPosition !== undefined) {
      resolved.endEffectorTargetPosition = msg.endEffectorTargetPosition;
    }
    else {
      resolved.endEffectorTargetPosition = []
    }

    if (msg.endEffectorTargetVelocity !== undefined) {
      resolved.endEffectorTargetVelocity = msg.endEffectorTargetVelocity;
    }
    else {
      resolved.endEffectorTargetVelocity = []
    }

    return resolved;
    }
};

module.exports = end_effector_info;
