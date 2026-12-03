// Auto-generated. Do not edit!

// (in-package zj_robot.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class ModulesMonitor {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.upper_limb_ok = null;
      this.dexterous_hand_ok = null;
      this.lower_limb_ok = null;
      this.cam_a_ok = null;
      this.cam_b_ok = null;
      this.cam_c_ok = null;
      this.cam_d_ok = null;
      this.realsense_up_ok = null;
      this.realsense_down_ok = null;
      this.localization_module_ok = null;
      this.navigation_module_ok = null;
      this.voice_module_ok = null;
    }
    else {
      if (initObj.hasOwnProperty('upper_limb_ok')) {
        this.upper_limb_ok = initObj.upper_limb_ok
      }
      else {
        this.upper_limb_ok = false;
      }
      if (initObj.hasOwnProperty('dexterous_hand_ok')) {
        this.dexterous_hand_ok = initObj.dexterous_hand_ok
      }
      else {
        this.dexterous_hand_ok = false;
      }
      if (initObj.hasOwnProperty('lower_limb_ok')) {
        this.lower_limb_ok = initObj.lower_limb_ok
      }
      else {
        this.lower_limb_ok = false;
      }
      if (initObj.hasOwnProperty('cam_a_ok')) {
        this.cam_a_ok = initObj.cam_a_ok
      }
      else {
        this.cam_a_ok = false;
      }
      if (initObj.hasOwnProperty('cam_b_ok')) {
        this.cam_b_ok = initObj.cam_b_ok
      }
      else {
        this.cam_b_ok = false;
      }
      if (initObj.hasOwnProperty('cam_c_ok')) {
        this.cam_c_ok = initObj.cam_c_ok
      }
      else {
        this.cam_c_ok = false;
      }
      if (initObj.hasOwnProperty('cam_d_ok')) {
        this.cam_d_ok = initObj.cam_d_ok
      }
      else {
        this.cam_d_ok = false;
      }
      if (initObj.hasOwnProperty('realsense_up_ok')) {
        this.realsense_up_ok = initObj.realsense_up_ok
      }
      else {
        this.realsense_up_ok = false;
      }
      if (initObj.hasOwnProperty('realsense_down_ok')) {
        this.realsense_down_ok = initObj.realsense_down_ok
      }
      else {
        this.realsense_down_ok = false;
      }
      if (initObj.hasOwnProperty('localization_module_ok')) {
        this.localization_module_ok = initObj.localization_module_ok
      }
      else {
        this.localization_module_ok = false;
      }
      if (initObj.hasOwnProperty('navigation_module_ok')) {
        this.navigation_module_ok = initObj.navigation_module_ok
      }
      else {
        this.navigation_module_ok = false;
      }
      if (initObj.hasOwnProperty('voice_module_ok')) {
        this.voice_module_ok = initObj.voice_module_ok
      }
      else {
        this.voice_module_ok = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type ModulesMonitor
    // Serialize message field [upper_limb_ok]
    bufferOffset = _serializer.bool(obj.upper_limb_ok, buffer, bufferOffset);
    // Serialize message field [dexterous_hand_ok]
    bufferOffset = _serializer.bool(obj.dexterous_hand_ok, buffer, bufferOffset);
    // Serialize message field [lower_limb_ok]
    bufferOffset = _serializer.bool(obj.lower_limb_ok, buffer, bufferOffset);
    // Serialize message field [cam_a_ok]
    bufferOffset = _serializer.bool(obj.cam_a_ok, buffer, bufferOffset);
    // Serialize message field [cam_b_ok]
    bufferOffset = _serializer.bool(obj.cam_b_ok, buffer, bufferOffset);
    // Serialize message field [cam_c_ok]
    bufferOffset = _serializer.bool(obj.cam_c_ok, buffer, bufferOffset);
    // Serialize message field [cam_d_ok]
    bufferOffset = _serializer.bool(obj.cam_d_ok, buffer, bufferOffset);
    // Serialize message field [realsense_up_ok]
    bufferOffset = _serializer.bool(obj.realsense_up_ok, buffer, bufferOffset);
    // Serialize message field [realsense_down_ok]
    bufferOffset = _serializer.bool(obj.realsense_down_ok, buffer, bufferOffset);
    // Serialize message field [localization_module_ok]
    bufferOffset = _serializer.bool(obj.localization_module_ok, buffer, bufferOffset);
    // Serialize message field [navigation_module_ok]
    bufferOffset = _serializer.bool(obj.navigation_module_ok, buffer, bufferOffset);
    // Serialize message field [voice_module_ok]
    bufferOffset = _serializer.bool(obj.voice_module_ok, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type ModulesMonitor
    let len;
    let data = new ModulesMonitor(null);
    // Deserialize message field [upper_limb_ok]
    data.upper_limb_ok = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [dexterous_hand_ok]
    data.dexterous_hand_ok = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [lower_limb_ok]
    data.lower_limb_ok = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [cam_a_ok]
    data.cam_a_ok = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [cam_b_ok]
    data.cam_b_ok = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [cam_c_ok]
    data.cam_c_ok = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [cam_d_ok]
    data.cam_d_ok = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [realsense_up_ok]
    data.realsense_up_ok = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [realsense_down_ok]
    data.realsense_down_ok = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [localization_module_ok]
    data.localization_module_ok = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [navigation_module_ok]
    data.navigation_module_ok = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [voice_module_ok]
    data.voice_module_ok = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 12;
  }

  static datatype() {
    // Returns string type for a message object
    return 'zj_robot/ModulesMonitor';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '730cf620ccd633c0c8111e1b2dcbd462';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # 上肢模块状态
    bool upper_limb_ok
    # 灵巧手模块状态
    bool dexterous_hand_ok
    # 下肢模块状态
    bool lower_limb_ok
    # 四目相机（CAM_A - CAM_D）状态
    bool cam_a_ok
    bool cam_b_ok
    bool cam_c_ok
    bool cam_d_ok
    # 深度相机（realsense_up、realsense_down）状态
    bool realsense_up_ok
    bool realsense_down_ok
    # 定位模块状态
    bool localization_module_ok
    # 导航模块状态
    bool navigation_module_ok
    # 语音模块状态
    bool voice_module_ok
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new ModulesMonitor(null);
    if (msg.upper_limb_ok !== undefined) {
      resolved.upper_limb_ok = msg.upper_limb_ok;
    }
    else {
      resolved.upper_limb_ok = false
    }

    if (msg.dexterous_hand_ok !== undefined) {
      resolved.dexterous_hand_ok = msg.dexterous_hand_ok;
    }
    else {
      resolved.dexterous_hand_ok = false
    }

    if (msg.lower_limb_ok !== undefined) {
      resolved.lower_limb_ok = msg.lower_limb_ok;
    }
    else {
      resolved.lower_limb_ok = false
    }

    if (msg.cam_a_ok !== undefined) {
      resolved.cam_a_ok = msg.cam_a_ok;
    }
    else {
      resolved.cam_a_ok = false
    }

    if (msg.cam_b_ok !== undefined) {
      resolved.cam_b_ok = msg.cam_b_ok;
    }
    else {
      resolved.cam_b_ok = false
    }

    if (msg.cam_c_ok !== undefined) {
      resolved.cam_c_ok = msg.cam_c_ok;
    }
    else {
      resolved.cam_c_ok = false
    }

    if (msg.cam_d_ok !== undefined) {
      resolved.cam_d_ok = msg.cam_d_ok;
    }
    else {
      resolved.cam_d_ok = false
    }

    if (msg.realsense_up_ok !== undefined) {
      resolved.realsense_up_ok = msg.realsense_up_ok;
    }
    else {
      resolved.realsense_up_ok = false
    }

    if (msg.realsense_down_ok !== undefined) {
      resolved.realsense_down_ok = msg.realsense_down_ok;
    }
    else {
      resolved.realsense_down_ok = false
    }

    if (msg.localization_module_ok !== undefined) {
      resolved.localization_module_ok = msg.localization_module_ok;
    }
    else {
      resolved.localization_module_ok = false
    }

    if (msg.navigation_module_ok !== undefined) {
      resolved.navigation_module_ok = msg.navigation_module_ok;
    }
    else {
      resolved.navigation_module_ok = false
    }

    if (msg.voice_module_ok !== undefined) {
      resolved.voice_module_ok = msg.voice_module_ok;
    }
    else {
      resolved.voice_module_ok = false
    }

    return resolved;
    }
};

module.exports = ModulesMonitor;
