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

class base_info {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.baseCurrentPose = null;
      this.baseCurrentTwistWrtBody = null;
      this.baseCurrentTwistWrtWorld = null;
      this.baseTargetPose = null;
      this.baseTargetTwistWrtBody = null;
      this.baseTargetTwistWrtWorld = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('baseCurrentPose')) {
        this.baseCurrentPose = initObj.baseCurrentPose
      }
      else {
        this.baseCurrentPose = [];
      }
      if (initObj.hasOwnProperty('baseCurrentTwistWrtBody')) {
        this.baseCurrentTwistWrtBody = initObj.baseCurrentTwistWrtBody
      }
      else {
        this.baseCurrentTwistWrtBody = [];
      }
      if (initObj.hasOwnProperty('baseCurrentTwistWrtWorld')) {
        this.baseCurrentTwistWrtWorld = initObj.baseCurrentTwistWrtWorld
      }
      else {
        this.baseCurrentTwistWrtWorld = [];
      }
      if (initObj.hasOwnProperty('baseTargetPose')) {
        this.baseTargetPose = initObj.baseTargetPose
      }
      else {
        this.baseTargetPose = [];
      }
      if (initObj.hasOwnProperty('baseTargetTwistWrtBody')) {
        this.baseTargetTwistWrtBody = initObj.baseTargetTwistWrtBody
      }
      else {
        this.baseTargetTwistWrtBody = [];
      }
      if (initObj.hasOwnProperty('baseTargetTwistWrtWorld')) {
        this.baseTargetTwistWrtWorld = initObj.baseTargetTwistWrtWorld
      }
      else {
        this.baseTargetTwistWrtWorld = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type base_info
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [baseCurrentPose]
    bufferOffset = _arraySerializer.float32(obj.baseCurrentPose, buffer, bufferOffset, null);
    // Serialize message field [baseCurrentTwistWrtBody]
    bufferOffset = _arraySerializer.float32(obj.baseCurrentTwistWrtBody, buffer, bufferOffset, null);
    // Serialize message field [baseCurrentTwistWrtWorld]
    bufferOffset = _arraySerializer.float32(obj.baseCurrentTwistWrtWorld, buffer, bufferOffset, null);
    // Serialize message field [baseTargetPose]
    bufferOffset = _arraySerializer.float32(obj.baseTargetPose, buffer, bufferOffset, null);
    // Serialize message field [baseTargetTwistWrtBody]
    bufferOffset = _arraySerializer.float32(obj.baseTargetTwistWrtBody, buffer, bufferOffset, null);
    // Serialize message field [baseTargetTwistWrtWorld]
    bufferOffset = _arraySerializer.float32(obj.baseTargetTwistWrtWorld, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type base_info
    let len;
    let data = new base_info(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [baseCurrentPose]
    data.baseCurrentPose = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [baseCurrentTwistWrtBody]
    data.baseCurrentTwistWrtBody = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [baseCurrentTwistWrtWorld]
    data.baseCurrentTwistWrtWorld = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [baseTargetPose]
    data.baseTargetPose = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [baseTargetTwistWrtBody]
    data.baseTargetTwistWrtBody = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [baseTargetTwistWrtWorld]
    data.baseTargetTwistWrtWorld = _arrayDeserializer.float32(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    length += 4 * object.baseCurrentPose.length;
    length += 4 * object.baseCurrentTwistWrtBody.length;
    length += 4 * object.baseCurrentTwistWrtWorld.length;
    length += 4 * object.baseTargetPose.length;
    length += 4 * object.baseTargetTwistWrtBody.length;
    length += 4 * object.baseTargetTwistWrtWorld.length;
    return length + 24;
  }

  static datatype() {
    // Returns string type for a message object
    return 'legged_messages/base_info';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '9fffecdc96a0308bffc0ce440123f415';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    std_msgs/Header header
    float32[] baseCurrentPose  # state estimated: euler angle(ZYX), base position
    float32[] baseCurrentTwistWrtBody # state estimated: angular velocity, linear velocity
    float32[] baseCurrentTwistWrtWorld
    float32[] baseTargetPose  # mpc optimized: euler angle(ZYX), base position
    float32[] baseTargetTwistWrtBody # mpc optimized: angular velocity, linear velocity
    float32[] baseTargetTwistWrtWorld
    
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
    const resolved = new base_info(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.baseCurrentPose !== undefined) {
      resolved.baseCurrentPose = msg.baseCurrentPose;
    }
    else {
      resolved.baseCurrentPose = []
    }

    if (msg.baseCurrentTwistWrtBody !== undefined) {
      resolved.baseCurrentTwistWrtBody = msg.baseCurrentTwistWrtBody;
    }
    else {
      resolved.baseCurrentTwistWrtBody = []
    }

    if (msg.baseCurrentTwistWrtWorld !== undefined) {
      resolved.baseCurrentTwistWrtWorld = msg.baseCurrentTwistWrtWorld;
    }
    else {
      resolved.baseCurrentTwistWrtWorld = []
    }

    if (msg.baseTargetPose !== undefined) {
      resolved.baseTargetPose = msg.baseTargetPose;
    }
    else {
      resolved.baseTargetPose = []
    }

    if (msg.baseTargetTwistWrtBody !== undefined) {
      resolved.baseTargetTwistWrtBody = msg.baseTargetTwistWrtBody;
    }
    else {
      resolved.baseTargetTwistWrtBody = []
    }

    if (msg.baseTargetTwistWrtWorld !== undefined) {
      resolved.baseTargetTwistWrtWorld = msg.baseTargetTwistWrtWorld;
    }
    else {
      resolved.baseTargetTwistWrtWorld = []
    }

    return resolved;
    }
};

module.exports = base_info;
