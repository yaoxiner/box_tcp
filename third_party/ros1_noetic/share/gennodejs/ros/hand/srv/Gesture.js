// Auto-generated. Do not edit!

// (in-package hand.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------


//-----------------------------------------------------------

class GestureRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.gesture_name = null;
    }
    else {
      if (initObj.hasOwnProperty('gesture_name')) {
        this.gesture_name = initObj.gesture_name
      }
      else {
        this.gesture_name = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type GestureRequest
    // Serialize message field [gesture_name]
    bufferOffset = _arraySerializer.string(obj.gesture_name, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type GestureRequest
    let len;
    let data = new GestureRequest(null);
    // Deserialize message field [gesture_name]
    data.gesture_name = _arrayDeserializer.string(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    object.gesture_name.forEach((val) => {
      length += 4 + _getByteLength(val);
    });
    return length + 4;
  }

  static datatype() {
    // Returns string type for a service object
    return 'hand/GestureRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'ea412eeb027ff2962f9675e7a68c230e';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string[] gesture_name                   # 手势名称,大小写不敏感(当控制一只手时,索引0生效,当控制两只手时,索引0为左手,索引1为右手)
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new GestureRequest(null);
    if (msg.gesture_name !== undefined) {
      resolved.gesture_name = msg.gesture_name;
    }
    else {
      resolved.gesture_name = []
    }

    return resolved;
    }
};

class GestureResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
    }
    else {
      if (initObj.hasOwnProperty('success')) {
        this.success = initObj.success
      }
      else {
        this.success = false;
      }
      if (initObj.hasOwnProperty('message')) {
        this.message = initObj.message
      }
      else {
        this.message = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type GestureResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type GestureResponse
    let len;
    let data = new GestureResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    return length + 5;
  }

  static datatype() {
    // Returns string type for a service object
    return 'hand/GestureResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '937c9679a518e3a18d831e57125ea522';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool success                            # 执行结果,该结果只反映命令的调用结果,并不能代表动作是否执行到位   
    string message                          # 提示信息
    
    
    
    
    
    
    
    # -----------------------------------------------------------------
    # gesture_name
    
    # RESET
    # ROCK
    # ONE
    # TWO
    # THREE
    # FOUR
    # FIVE
    # YEAH
    # POINTING_UP
    # THUMPS_UP
    # ILOVEYOU
    # BIU
    # FUCK
    
    # Tips
    # 可能会存在当前手的状态如果直接控制手势运动的话,会出现无法运动到指定手势的情况
    # 该数据只用来进行单次控制运动,无法通过设置手势数组状态进行连续的控制
    
    # -----------------------------------------------------------------
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new GestureResponse(null);
    if (msg.success !== undefined) {
      resolved.success = msg.success;
    }
    else {
      resolved.success = false
    }

    if (msg.message !== undefined) {
      resolved.message = msg.message;
    }
    else {
      resolved.message = ''
    }

    return resolved;
    }
};

module.exports = {
  Request: GestureRequest,
  Response: GestureResponse,
  md5sum() { return '8203578f9e7cd9a8c1f57204f3066ce1'; },
  datatype() { return 'hand/Gesture'; }
};
