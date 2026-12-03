// Auto-generated. Do not edit!

// (in-package chassis_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class Trigger {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.trigger = null;
      this.trigger_type = null;
    }
    else {
      if (initObj.hasOwnProperty('trigger')) {
        this.trigger = initObj.trigger
      }
      else {
        this.trigger = false;
      }
      if (initObj.hasOwnProperty('trigger_type')) {
        this.trigger_type = initObj.trigger_type
      }
      else {
        this.trigger_type = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type Trigger
    // Serialize message field [trigger]
    bufferOffset = _serializer.bool(obj.trigger, buffer, bufferOffset);
    // Serialize message field [trigger_type]
    bufferOffset = _serializer.string(obj.trigger_type, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type Trigger
    let len;
    let data = new Trigger(null);
    // Deserialize message field [trigger]
    data.trigger = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [trigger_type]
    data.trigger_type = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.trigger_type);
    return length + 5;
  }

  static datatype() {
    // Returns string type for a message object
    return 'chassis_msgs/Trigger';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '3978771e85ee148b16785b4f84de06c4';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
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
    const resolved = new Trigger(null);
    if (msg.trigger !== undefined) {
      resolved.trigger = msg.trigger;
    }
    else {
      resolved.trigger = false
    }

    if (msg.trigger_type !== undefined) {
      resolved.trigger_type = msg.trigger_type;
    }
    else {
      resolved.trigger_type = ''
    }

    return resolved;
    }
};

module.exports = Trigger;
