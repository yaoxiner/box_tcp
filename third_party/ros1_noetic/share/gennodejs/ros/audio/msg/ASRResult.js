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

class ASRResult {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.session_id = null;
      this.text = null;
      this.lid_lang = null;
      this.language = null;
      this.is_final = null;
      this.source_topic = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('session_id')) {
        this.session_id = initObj.session_id
      }
      else {
        this.session_id = '';
      }
      if (initObj.hasOwnProperty('text')) {
        this.text = initObj.text
      }
      else {
        this.text = '';
      }
      if (initObj.hasOwnProperty('lid_lang')) {
        this.lid_lang = initObj.lid_lang
      }
      else {
        this.lid_lang = '';
      }
      if (initObj.hasOwnProperty('language')) {
        this.language = initObj.language
      }
      else {
        this.language = '';
      }
      if (initObj.hasOwnProperty('is_final')) {
        this.is_final = initObj.is_final
      }
      else {
        this.is_final = false;
      }
      if (initObj.hasOwnProperty('source_topic')) {
        this.source_topic = initObj.source_topic
      }
      else {
        this.source_topic = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type ASRResult
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [session_id]
    bufferOffset = _serializer.string(obj.session_id, buffer, bufferOffset);
    // Serialize message field [text]
    bufferOffset = _serializer.string(obj.text, buffer, bufferOffset);
    // Serialize message field [lid_lang]
    bufferOffset = _serializer.string(obj.lid_lang, buffer, bufferOffset);
    // Serialize message field [language]
    bufferOffset = _serializer.string(obj.language, buffer, bufferOffset);
    // Serialize message field [is_final]
    bufferOffset = _serializer.bool(obj.is_final, buffer, bufferOffset);
    // Serialize message field [source_topic]
    bufferOffset = _serializer.string(obj.source_topic, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type ASRResult
    let len;
    let data = new ASRResult(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [session_id]
    data.session_id = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [text]
    data.text = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [lid_lang]
    data.lid_lang = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [language]
    data.language = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [is_final]
    data.is_final = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [source_topic]
    data.source_topic = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    length += _getByteLength(object.session_id);
    length += _getByteLength(object.text);
    length += _getByteLength(object.lid_lang);
    length += _getByteLength(object.language);
    length += _getByteLength(object.source_topic);
    return length + 21;
  }

  static datatype() {
    // Returns string type for a message object
    return 'audio/ASRResult';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '2a0522a20c060af03f7c239851ed01d8';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # 结构化 ASR 最终结果
    std_msgs/Header header
    string session_id
    string text
    string lid_lang
    string language
    bool is_final
    string source_topic
    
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
    const resolved = new ASRResult(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.session_id !== undefined) {
      resolved.session_id = msg.session_id;
    }
    else {
      resolved.session_id = ''
    }

    if (msg.text !== undefined) {
      resolved.text = msg.text;
    }
    else {
      resolved.text = ''
    }

    if (msg.lid_lang !== undefined) {
      resolved.lid_lang = msg.lid_lang;
    }
    else {
      resolved.lid_lang = ''
    }

    if (msg.language !== undefined) {
      resolved.language = msg.language;
    }
    else {
      resolved.language = ''
    }

    if (msg.is_final !== undefined) {
      resolved.is_final = msg.is_final;
    }
    else {
      resolved.is_final = false
    }

    if (msg.source_topic !== undefined) {
      resolved.source_topic = msg.source_topic;
    }
    else {
      resolved.source_topic = ''
    }

    return resolved;
    }
};

module.exports = ASRResult;
