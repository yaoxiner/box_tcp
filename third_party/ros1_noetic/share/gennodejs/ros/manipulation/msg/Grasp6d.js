// Auto-generated. Do not edit!

// (in-package manipulation.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class Grasp6d {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.label = null;
      this.score = null;
      this.width = null;
      this.depth = null;
      this.rotation_matrix = null;
      this.translation = null;
    }
    else {
      if (initObj.hasOwnProperty('label')) {
        this.label = initObj.label
      }
      else {
        this.label = '';
      }
      if (initObj.hasOwnProperty('score')) {
        this.score = initObj.score
      }
      else {
        this.score = 0.0;
      }
      if (initObj.hasOwnProperty('width')) {
        this.width = initObj.width
      }
      else {
        this.width = 0.0;
      }
      if (initObj.hasOwnProperty('depth')) {
        this.depth = initObj.depth
      }
      else {
        this.depth = 0.0;
      }
      if (initObj.hasOwnProperty('rotation_matrix')) {
        this.rotation_matrix = initObj.rotation_matrix
      }
      else {
        this.rotation_matrix = [];
      }
      if (initObj.hasOwnProperty('translation')) {
        this.translation = initObj.translation
      }
      else {
        this.translation = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type Grasp6d
    // Serialize message field [label]
    bufferOffset = _serializer.string(obj.label, buffer, bufferOffset);
    // Serialize message field [score]
    bufferOffset = _serializer.float32(obj.score, buffer, bufferOffset);
    // Serialize message field [width]
    bufferOffset = _serializer.float32(obj.width, buffer, bufferOffset);
    // Serialize message field [depth]
    bufferOffset = _serializer.float32(obj.depth, buffer, bufferOffset);
    // Serialize message field [rotation_matrix]
    bufferOffset = _arraySerializer.float32(obj.rotation_matrix, buffer, bufferOffset, null);
    // Serialize message field [translation]
    bufferOffset = _arraySerializer.float32(obj.translation, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type Grasp6d
    let len;
    let data = new Grasp6d(null);
    // Deserialize message field [label]
    data.label = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [score]
    data.score = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [width]
    data.width = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [depth]
    data.depth = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [rotation_matrix]
    data.rotation_matrix = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [translation]
    data.translation = _arrayDeserializer.float32(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.label);
    length += 4 * object.rotation_matrix.length;
    length += 4 * object.translation.length;
    return length + 24;
  }

  static datatype() {
    // Returns string type for a message object
    return 'manipulation/Grasp6d';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '7038afeaeba071056ae84bbadb58605d';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # ros message for one 6d grasp planning result
    
    string label    # 物品名称
    float32 score   # 评分
    float32 width   # 抓取宽度
    float32 depth   # 抓取深度
    float32[] rotation_matrix  # 预测抓取在相机坐标系下的旋转矩阵，按行排列 [T_00, T_01, T_02, T_10, T_11, ...]，长度=9x1
    float32[] translation  # 预测抓取在相机坐标系下的平移，按行排列 [T_x, T_y, T_z]，长度=3x1
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new Grasp6d(null);
    if (msg.label !== undefined) {
      resolved.label = msg.label;
    }
    else {
      resolved.label = ''
    }

    if (msg.score !== undefined) {
      resolved.score = msg.score;
    }
    else {
      resolved.score = 0.0
    }

    if (msg.width !== undefined) {
      resolved.width = msg.width;
    }
    else {
      resolved.width = 0.0
    }

    if (msg.depth !== undefined) {
      resolved.depth = msg.depth;
    }
    else {
      resolved.depth = 0.0
    }

    if (msg.rotation_matrix !== undefined) {
      resolved.rotation_matrix = msg.rotation_matrix;
    }
    else {
      resolved.rotation_matrix = []
    }

    if (msg.translation !== undefined) {
      resolved.translation = msg.translation;
    }
    else {
      resolved.translation = []
    }

    return resolved;
    }
};

module.exports = Grasp6d;
