// Auto-generated. Do not edit!

// (in-package chassis_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let Trigger = require('./Trigger.js');
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class TriggerStamped {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.trigger = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('trigger')) {
        this.trigger = initObj.trigger
      }
      else {
        this.trigger = new Trigger();
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type TriggerStamped
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [trigger]
    bufferOffset = Trigger.serialize(obj.trigger, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type TriggerStamped
    let len;
    let data = new TriggerStamped(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [trigger]
    data.trigger = Trigger.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    length += Trigger.getMessageSize(object.trigger);
    return length;
  }

  static datatype() {
    // Returns string type for a message object
    return 'chassis_msgs/TriggerStamped';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '319dd2bc33b6e5be7bde9786bebf3aaf';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # TriggerStamped.msg：带时间戳和坐标系的急停触发消息
    # 用于 ROS 话题发布，包含标准头部和核心急停数据
    
    # 标准消息头部（必选：包含序号、时间戳、坐标系）
    std_msgs/Header header
    
    # 核心急停数据（嵌套 Trigger 消息）
    chassis_msgs/Trigger trigger
    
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
    MSG: chassis_msgs/Trigger
    # Trigger.msg：急停触发核心数据（被 TriggerStamped 嵌套）
    
    bool trigger          # 车体急停触发状态（true=触发急停，false=正常）
    string trigger_type   # 急停触发类型（如 "manual"=手动急停、"fault"=故障急停、"remote"=远程急停）
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new TriggerStamped(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.trigger !== undefined) {
      resolved.trigger = Trigger.Resolve(msg.trigger)
    }
    else {
      resolved.trigger = new Trigger()
    }

    return resolved;
    }
};

module.exports = TriggerStamped;
