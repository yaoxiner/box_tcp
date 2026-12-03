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

class Intent {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.intent_type = null;
      this.intent_param = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('intent_type')) {
        this.intent_type = initObj.intent_type
      }
      else {
        this.intent_type = 0;
      }
      if (initObj.hasOwnProperty('intent_param')) {
        this.intent_param = initObj.intent_param
      }
      else {
        this.intent_param = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type Intent
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [intent_type]
    bufferOffset = _serializer.int32(obj.intent_type, buffer, bufferOffset);
    // Serialize message field [intent_param]
    bufferOffset = _serializer.string(obj.intent_param, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type Intent
    let len;
    let data = new Intent(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [intent_type]
    data.intent_type = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [intent_param]
    data.intent_param = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    length += _getByteLength(object.intent_param);
    return length + 8;
  }

  static datatype() {
    // Returns string type for a message object
    return 'audio/Intent';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'f38ae1a28ba8650f41d4d940483dca28';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # 解析出的用户意图
    std_msgs/Header header   # 标准ROS消息头
    int32 intent_type       # 意图类型 (FACE_TO/PICK_PLACE/GESTURE/MOVE/ACTION_GENERATE/SENSOR_OPERATE)
    string intent_param      #意图的参数，是个json格式文件，由应用解析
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
    const resolved = new Intent(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.intent_type !== undefined) {
      resolved.intent_type = msg.intent_type;
    }
    else {
      resolved.intent_type = 0
    }

    if (msg.intent_param !== undefined) {
      resolved.intent_param = msg.intent_param;
    }
    else {
      resolved.intent_param = ''
    }

    return resolved;
    }
};

module.exports = Intent;
