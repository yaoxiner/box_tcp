// Auto-generated. Do not edit!

// (in-package upperlimb.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class SpeedL {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.tcp_speed = null;
      this.acc = null;
      this.arm_type = null;
    }
    else {
      if (initObj.hasOwnProperty('tcp_speed')) {
        this.tcp_speed = initObj.tcp_speed
      }
      else {
        this.tcp_speed = [];
      }
      if (initObj.hasOwnProperty('acc')) {
        this.acc = initObj.acc
      }
      else {
        this.acc = 0.0;
      }
      if (initObj.hasOwnProperty('arm_type')) {
        this.arm_type = initObj.arm_type
      }
      else {
        this.arm_type = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type SpeedL
    // Serialize message field [tcp_speed]
    bufferOffset = _arraySerializer.float64(obj.tcp_speed, buffer, bufferOffset, null);
    // Serialize message field [acc]
    bufferOffset = _serializer.float64(obj.acc, buffer, bufferOffset);
    // Serialize message field [arm_type]
    bufferOffset = _serializer.int8(obj.arm_type, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type SpeedL
    let len;
    let data = new SpeedL(null);
    // Deserialize message field [tcp_speed]
    data.tcp_speed = _arrayDeserializer.float64(buffer, bufferOffset, null)
    // Deserialize message field [acc]
    data.acc = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [arm_type]
    data.arm_type = _deserializer.int8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += 8 * object.tcp_speed.length;
    return length + 13;
  }

  static datatype() {
    // Returns string type for a message object
    return 'upperlimb/SpeedL';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'd0fe3e57a3b59b8984615479f601e641';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float64[] tcp_speed    # 目标末端速度，末端平动速度[m/s]，末端转动角速度[rad/s]
    float64 acc            # 最大加速度     [m/s^2]
    int8 arm_type          # 机器人身体部位 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+
    
    
    
    # vx1, vy1, vz1, vrx1, vry1, vrz1
    # vx2, vy2, vz2, vrx2, vry2, vrz2
    # vx1, vy1, vz1, vrx1, vry1, vrz1, vx2, vy2, vz2, vrx2, vry2, vrz2
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new SpeedL(null);
    if (msg.tcp_speed !== undefined) {
      resolved.tcp_speed = msg.tcp_speed;
    }
    else {
      resolved.tcp_speed = []
    }

    if (msg.acc !== undefined) {
      resolved.acc = msg.acc;
    }
    else {
      resolved.acc = 0.0
    }

    if (msg.arm_type !== undefined) {
      resolved.arm_type = msg.arm_type;
    }
    else {
      resolved.arm_type = 0
    }

    return resolved;
    }
};

module.exports = SpeedL;
