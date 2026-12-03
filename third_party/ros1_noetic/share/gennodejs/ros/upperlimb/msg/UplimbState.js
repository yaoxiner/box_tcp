// Auto-generated. Do not edit!

// (in-package upperlimb.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class UplimbState {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.cmd_num = null;
      this.cmd_name = null;
      this.left_arm_is_singular = null;
      this.right_arm_is_singular = null;
      this.iddp_status = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('cmd_num')) {
        this.cmd_num = initObj.cmd_num
      }
      else {
        this.cmd_num = 0;
      }
      if (initObj.hasOwnProperty('cmd_name')) {
        this.cmd_name = initObj.cmd_name
      }
      else {
        this.cmd_name = '';
      }
      if (initObj.hasOwnProperty('left_arm_is_singular')) {
        this.left_arm_is_singular = initObj.left_arm_is_singular
      }
      else {
        this.left_arm_is_singular = false;
      }
      if (initObj.hasOwnProperty('right_arm_is_singular')) {
        this.right_arm_is_singular = initObj.right_arm_is_singular
      }
      else {
        this.right_arm_is_singular = false;
      }
      if (initObj.hasOwnProperty('iddp_status')) {
        this.iddp_status = initObj.iddp_status
      }
      else {
        this.iddp_status = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type UplimbState
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [cmd_num]
    bufferOffset = _serializer.int8(obj.cmd_num, buffer, bufferOffset);
    // Serialize message field [cmd_name]
    bufferOffset = _serializer.string(obj.cmd_name, buffer, bufferOffset);
    // Serialize message field [left_arm_is_singular]
    bufferOffset = _serializer.bool(obj.left_arm_is_singular, buffer, bufferOffset);
    // Serialize message field [right_arm_is_singular]
    bufferOffset = _serializer.bool(obj.right_arm_is_singular, buffer, bufferOffset);
    // Serialize message field [iddp_status]
    bufferOffset = _serializer.bool(obj.iddp_status, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type UplimbState
    let len;
    let data = new UplimbState(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [cmd_num]
    data.cmd_num = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [cmd_name]
    data.cmd_name = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [left_arm_is_singular]
    data.left_arm_is_singular = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [right_arm_is_singular]
    data.right_arm_is_singular = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [iddp_status]
    data.iddp_status = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    length += _getByteLength(object.cmd_name);
    return length + 8;
  }

  static datatype() {
    // Returns string type for a message object
    return 'upperlimb/UplimbState';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '353d008c2993f0848f6dcf46e3f0190a';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    Header header                      # 当前时间戳
    int8 cmd_num                       # 当前运行状态码
    string cmd_name                    # 当前运行状态名称
    bool left_arm_is_singular          # 当前左臂是否奇异
    bool right_arm_is_singular         # 当前右臂是否奇异
    bool iddp_status                   # iddp链接状态
    
    
    
    
    
    
    
    byte STOPPED=0
    byte MOVEJ=1
    byte MOVEJ_PATH=2
    byte MOVEL_NULLSPACE=3
    byte MOVEL=4
    byte MOVEL_PATH=5
    byte SPEEDJ=6
    byte SPEEDL=7
    byte SPEED_STOP=8
    byte MOVECSVFILE=9
    byte MOVEFOURIER=10
    byte MOVEJ_SPLINE=11
    byte TEACH=12
    byte SERVOJ=13
    byte SERVOL=14
    byte PROTECTED=15
    
    
    # -----------------------------------------------------------------
    # 0为停止状态，
    # 1为MOVEJ，
    # 2为MOVEJ_PATH，
    # 3为MOVEL_NULLSPACE，
    # 4为MOVEL， 
    # 5为MOVEL_PATH，
    # 6为SPEEDJ，
    # 7为SPEEDL，
    # 8为SPEED_STOP，
    # 9为MOVECSVFILE，
    # 10为MOVEFOURIER，
    # 11为MOVEJ_SPLINE，
    # 12为TEACH，
    # 13为SERVOJ，
    # 14为SERVOL。
    # -----------------------------------------------------------------
    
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
    const resolved = new UplimbState(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.cmd_num !== undefined) {
      resolved.cmd_num = msg.cmd_num;
    }
    else {
      resolved.cmd_num = 0
    }

    if (msg.cmd_name !== undefined) {
      resolved.cmd_name = msg.cmd_name;
    }
    else {
      resolved.cmd_name = ''
    }

    if (msg.left_arm_is_singular !== undefined) {
      resolved.left_arm_is_singular = msg.left_arm_is_singular;
    }
    else {
      resolved.left_arm_is_singular = false
    }

    if (msg.right_arm_is_singular !== undefined) {
      resolved.right_arm_is_singular = msg.right_arm_is_singular;
    }
    else {
      resolved.right_arm_is_singular = false
    }

    if (msg.iddp_status !== undefined) {
      resolved.iddp_status = msg.iddp_status;
    }
    else {
      resolved.iddp_status = false
    }

    return resolved;
    }
};

// Constants for message
UplimbState.Constants = {
  STOPPED: 0,
  MOVEJ: 1,
  MOVEJ_PATH: 2,
  MOVEL_NULLSPACE: 3,
  MOVEL: 4,
  MOVEL_PATH: 5,
  SPEEDJ: 6,
  SPEEDL: 7,
  SPEED_STOP: 8,
  MOVECSVFILE: 9,
  MOVEFOURIER: 10,
  MOVEJ_SPLINE: 11,
  TEACH: 12,
  SERVOJ: 13,
  SERVOL: 14,
  PROTECTED: 15,
}

module.exports = UplimbState;
