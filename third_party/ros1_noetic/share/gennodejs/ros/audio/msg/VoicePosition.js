// Auto-generated. Do not edit!

// (in-package audio.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class VoicePosition {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.azimuth_rad = null;
      this.elevation_rad = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('azimuth_rad')) {
        this.azimuth_rad = initObj.azimuth_rad
      }
      else {
        this.azimuth_rad = 0.0;
      }
      if (initObj.hasOwnProperty('elevation_rad')) {
        this.elevation_rad = initObj.elevation_rad
      }
      else {
        this.elevation_rad = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type VoicePosition
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [azimuth_rad]
    bufferOffset = _serializer.float32(obj.azimuth_rad, buffer, bufferOffset);
    // Serialize message field [elevation_rad]
    bufferOffset = _serializer.float32(obj.elevation_rad, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type VoicePosition
    let len;
    let data = new VoicePosition(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [azimuth_rad]
    data.azimuth_rad = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [elevation_rad]
    data.elevation_rad = _deserializer.float32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    return length + 8;
  }

  static datatype() {
    // Returns string type for a message object
    return 'audio/VoicePosition';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '879fd08fdf415202ba50b340c1209ed9';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # 声源定位结果，反馈说话人相对于机器人的方位（新增 - 需求007.07）
    std_msgs/Header header   # 标准ROS消息头
    float32 azimuth_rad    # 水平方位角(度)，范围-pi/2~pi/2
    float32 elevation_rad  # 垂直仰角(度)，范围根据机器人neck/waist限位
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
    const resolved = new VoicePosition(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.azimuth_rad !== undefined) {
      resolved.azimuth_rad = msg.azimuth_rad;
    }
    else {
      resolved.azimuth_rad = 0.0
    }

    if (msg.elevation_rad !== undefined) {
      resolved.elevation_rad = msg.elevation_rad;
    }
    else {
      resolved.elevation_rad = 0.0
    }

    return resolved;
    }
};

module.exports = VoicePosition;
