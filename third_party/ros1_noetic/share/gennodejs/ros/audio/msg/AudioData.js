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

class AudioData {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.channels = null;
      this.sample_rate = null;
      this.audio_data = null;
      this.is_final = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('channels')) {
        this.channels = initObj.channels
      }
      else {
        this.channels = 0;
      }
      if (initObj.hasOwnProperty('sample_rate')) {
        this.sample_rate = initObj.sample_rate
      }
      else {
        this.sample_rate = 0;
      }
      if (initObj.hasOwnProperty('audio_data')) {
        this.audio_data = initObj.audio_data
      }
      else {
        this.audio_data = [];
      }
      if (initObj.hasOwnProperty('is_final')) {
        this.is_final = initObj.is_final
      }
      else {
        this.is_final = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type AudioData
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [channels]
    bufferOffset = _serializer.int32(obj.channels, buffer, bufferOffset);
    // Serialize message field [sample_rate]
    bufferOffset = _serializer.int32(obj.sample_rate, buffer, bufferOffset);
    // Serialize message field [audio_data]
    bufferOffset = _arraySerializer.int16(obj.audio_data, buffer, bufferOffset, null);
    // Serialize message field [is_final]
    bufferOffset = _serializer.bool(obj.is_final, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type AudioData
    let len;
    let data = new AudioData(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [channels]
    data.channels = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [sample_rate]
    data.sample_rate = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [audio_data]
    data.audio_data = _arrayDeserializer.int16(buffer, bufferOffset, null)
    // Deserialize message field [is_final]
    data.is_final = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    length += 2 * object.audio_data.length;
    return length + 13;
  }

  static datatype() {
    // Returns string type for a message object
    return 'audio/AudioData';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '760b4bb7a1b3c34cbb891be4a5144446';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # 音频数据流消息
    # 用于:
    #   - 麦克风原始音频: /zj_humanoid/audio/microphone/audio_data_raw
    #   - 前端处理后音频: /zj_humanoid/audio/microphone/processed_data
    #   - PCM播放数据流: /zj_humanoid/audio/speaker/pcm_play
    #   - 回采参考数据: /zj_humanoid/audio/speaker/ref_data (AEC用)
    
    std_msgs/Header header    # 标准ROS消息头，包含时间戳和frame_id
    int32 channels            # 声道数
    int32 sample_rate         # 采样率 (Hz)，默认16000，可配置24000
    int16[] audio_data        # 原始PCM音频数据 (16位有符号整数，小端格式)
    bool is_final             # 是否为最后一帧 (流式播放结束标记)
    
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
    const resolved = new AudioData(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.channels !== undefined) {
      resolved.channels = msg.channels;
    }
    else {
      resolved.channels = 0
    }

    if (msg.sample_rate !== undefined) {
      resolved.sample_rate = msg.sample_rate;
    }
    else {
      resolved.sample_rate = 0
    }

    if (msg.audio_data !== undefined) {
      resolved.audio_data = msg.audio_data;
    }
    else {
      resolved.audio_data = []
    }

    if (msg.is_final !== undefined) {
      resolved.is_final = msg.is_final;
    }
    else {
      resolved.is_final = false
    }

    return resolved;
    }
};

module.exports = AudioData;
