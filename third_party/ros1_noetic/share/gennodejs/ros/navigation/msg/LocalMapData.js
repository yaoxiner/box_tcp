// Auto-generated. Do not edit!

// (in-package navigation.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class LocalMapData {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.occupancy = null;
      this.semantic = null;
      this.dynamic = null;
      this.speed = null;
      this.direction = null;
    }
    else {
      if (initObj.hasOwnProperty('occupancy')) {
        this.occupancy = initObj.occupancy
      }
      else {
        this.occupancy = false;
      }
      if (initObj.hasOwnProperty('semantic')) {
        this.semantic = initObj.semantic
      }
      else {
        this.semantic = 0;
      }
      if (initObj.hasOwnProperty('dynamic')) {
        this.dynamic = initObj.dynamic
      }
      else {
        this.dynamic = false;
      }
      if (initObj.hasOwnProperty('speed')) {
        this.speed = initObj.speed
      }
      else {
        this.speed = 0.0;
      }
      if (initObj.hasOwnProperty('direction')) {
        this.direction = initObj.direction
      }
      else {
        this.direction = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type LocalMapData
    // Serialize message field [occupancy]
    bufferOffset = _serializer.bool(obj.occupancy, buffer, bufferOffset);
    // Serialize message field [semantic]
    bufferOffset = _serializer.int8(obj.semantic, buffer, bufferOffset);
    // Serialize message field [dynamic]
    bufferOffset = _serializer.bool(obj.dynamic, buffer, bufferOffset);
    // Serialize message field [speed]
    bufferOffset = _serializer.float64(obj.speed, buffer, bufferOffset);
    // Serialize message field [direction]
    bufferOffset = _serializer.float64(obj.direction, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type LocalMapData
    let len;
    let data = new LocalMapData(null);
    // Deserialize message field [occupancy]
    data.occupancy = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [semantic]
    data.semantic = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [dynamic]
    data.dynamic = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [speed]
    data.speed = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [direction]
    data.direction = _deserializer.float64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 19;
  }

  static datatype() {
    // Returns string type for a message object
    return 'navigation/LocalMapData';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'fe3bd89d39d4b3a87d34b221dc809de9';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # LocalMapData.msg
    
    bool occupancy      # 是否占用
    int8 semantic       # 语义
    bool dynamic        # 是否是动态
    float64 speed       # 移动速度 m/s
    float64 direction   # 移动方向 [-pi, pi]
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new LocalMapData(null);
    if (msg.occupancy !== undefined) {
      resolved.occupancy = msg.occupancy;
    }
    else {
      resolved.occupancy = false
    }

    if (msg.semantic !== undefined) {
      resolved.semantic = msg.semantic;
    }
    else {
      resolved.semantic = 0
    }

    if (msg.dynamic !== undefined) {
      resolved.dynamic = msg.dynamic;
    }
    else {
      resolved.dynamic = false
    }

    if (msg.speed !== undefined) {
      resolved.speed = msg.speed;
    }
    else {
      resolved.speed = 0.0
    }

    if (msg.direction !== undefined) {
      resolved.direction = msg.direction;
    }
    else {
      resolved.direction = 0.0
    }

    return resolved;
    }
};

module.exports = LocalMapData;
