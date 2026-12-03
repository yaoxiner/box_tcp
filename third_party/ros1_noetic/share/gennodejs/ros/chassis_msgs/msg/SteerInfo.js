// Auto-generated. Do not edit!

// (in-package chassis_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let SteerState = require('./SteerState.js');
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class SteerInfo {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.steer_info = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('steer_info')) {
        this.steer_info = initObj.steer_info
      }
      else {
        this.steer_info = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type SteerInfo
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [steer_info]
    // Serialize the length for message field [steer_info]
    bufferOffset = _serializer.uint32(obj.steer_info.length, buffer, bufferOffset);
    obj.steer_info.forEach((val) => {
      bufferOffset = SteerState.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type SteerInfo
    let len;
    let data = new SteerInfo(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [steer_info]
    // Deserialize array length for message field [steer_info]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.steer_info = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.steer_info[i] = SteerState.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    object.steer_info.forEach((val) => {
      length += SteerState.getMessageSize(val);
    });
    return length + 4;
  }

  static datatype() {
    // Returns string type for a message object
    return 'chassis_msgs/SteerInfo';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'd510c7a736d7868e405006a9f5cfbe47';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    std_msgs/Header header
    SteerState[] steer_info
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
    
    ================================================================================
    MSG: chassis_msgs/SteerState
    # WheelStatus.msg
    string wheel_id        # 车轮ID（如"front"/"rear_left"）
    float64 steering_angle   # 转向角（rad）
    float64 travel_speed     # 行驶速度（m/s）
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new SteerInfo(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.steer_info !== undefined) {
      resolved.steer_info = new Array(msg.steer_info.length);
      for (let i = 0; i < resolved.steer_info.length; ++i) {
        resolved.steer_info[i] = SteerState.Resolve(msg.steer_info[i]);
      }
    }
    else {
      resolved.steer_info = []
    }

    return resolved;
    }
};

module.exports = SteerInfo;
