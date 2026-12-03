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

class ArmTypeEnum {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
    }
    else {
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type ArmTypeEnum
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type ArmTypeEnum
    let len;
    let data = new ArmTypeEnum(null);
    return data;
  }

  static getMessageSize(object) {
    return 0;
  }

  static datatype() {
    // Returns string type for a message object
    return 'upperlimb/ArmTypeEnum';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '169f1e48625e550472ce4dbff116864f';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    byte LEFT_ARM  = 1          # 左臂ID
    byte RIGHT_ARM = 2          # 右臂ID
    byte NECK      = 4          # 颈部ID
    byte WAIST     = 8          # 腰部ID
    byte LIFT      = 16         # 升降ID
    
    
    #* armtype可以进行叠加使用，如：
    #* LEFT_ARM + RIGHT_ARM + WAIST
    #* LEFT_ARM | RIGHT_ARM | WAIST
    
    #* 当进行叠加使用的时候,对应的数据长度也响应调整
    #* 不同ArmType对应的数据长度见下表
    #* 当指定机型ArmType的数据长度为0时,说明该ID对该机型不可用
    
    #* 当使用对应ArmType进行控制,即使只控制该ID中的个别关节,那么剩下的数据长度也需要补全长度,如:
    #* 当只控制U1型号左臂的第一个关节时,实际传入的数据为7个,剩余的6个关节数据需要根据实际情况进行填充,
    #* 不同的时间周期中,第一个关节数据变化,其他的6个关节数据保持不变
    
    
    #* robot model - arm type joint data length
    #* ------------------------------------------------
    #* | ID | ArmType   | WA1 | U1 | I2 | WA2 |
    #* ------------------------------------------------
    #* | 1  | LEFT_ARM  |  7  | 7  | 7  |  8  |
    #* | 2  | RIGHT_ARM |  7  | 7  | 7  |  8  |
    #* | 4  | NECK      |  2  | 2  | 2  |  2  |
    #* | 8  | WAIST     |  2  | 1  | 2  |  4  |
    #* | 16 | LIFT      |  1  | 0  | 0  |  0  |
    #* ------------------------------------------------
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new ArmTypeEnum(null);
    return resolved;
    }
};

// Constants for message
ArmTypeEnum.Constants = {
  LEFT_ARM: 1,
  RIGHT_ARM: 2,
  NECK: 4,
  WAIST: 8,
  LIFT: 16,
}

module.exports = ArmTypeEnum;
