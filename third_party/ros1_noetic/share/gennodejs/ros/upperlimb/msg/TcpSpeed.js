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

class TcpSpeed {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.left_arm = null;
      this.right_arm = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('left_arm')) {
        this.left_arm = initObj.left_arm
      }
      else {
        this.left_arm = new Array(6).fill(0);
      }
      if (initObj.hasOwnProperty('right_arm')) {
        this.right_arm = initObj.right_arm
      }
      else {
        this.right_arm = new Array(6).fill(0);
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type TcpSpeed
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Check that the constant length array field [left_arm] has the right length
    if (obj.left_arm.length !== 6) {
      throw new Error('Unable to serialize array field left_arm - length must be 6')
    }
    // Serialize message field [left_arm]
    bufferOffset = _arraySerializer.float64(obj.left_arm, buffer, bufferOffset, 6);
    // Check that the constant length array field [right_arm] has the right length
    if (obj.right_arm.length !== 6) {
      throw new Error('Unable to serialize array field right_arm - length must be 6')
    }
    // Serialize message field [right_arm]
    bufferOffset = _arraySerializer.float64(obj.right_arm, buffer, bufferOffset, 6);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type TcpSpeed
    let len;
    let data = new TcpSpeed(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [left_arm]
    data.left_arm = _arrayDeserializer.float64(buffer, bufferOffset, 6)
    // Deserialize message field [right_arm]
    data.right_arm = _arrayDeserializer.float64(buffer, bufferOffset, 6)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    return length + 96;
  }

  static datatype() {
    // Returns string type for a message object
    return 'upperlimb/TcpSpeed';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'f1503a29b2abc2a899eabe60370aa09c';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    Header header
    float64[6] left_arm          # 左臂TCP速度信息
    float64[6] right_arm         # 右臂TCP速度信息
    
    
    
    
    
    
    # -----------------------------------------------
    # left_arm:  [vx, vy, vz, ωx, ωy, ωz] 
    # right_arm: [vx, vy, vz, ωx, ωy, ωz]
    
    
    # 其中 vx, vy, vz 单位为[m/s]
    # 其中 ωx, ωy, ωz 单位为[rad/s]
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
    const resolved = new TcpSpeed(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.left_arm !== undefined) {
      resolved.left_arm = msg.left_arm;
    }
    else {
      resolved.left_arm = new Array(6).fill(0)
    }

    if (msg.right_arm !== undefined) {
      resolved.right_arm = msg.right_arm;
    }
    else {
      resolved.right_arm = new Array(6).fill(0)
    }

    return resolved;
    }
};

module.exports = TcpSpeed;
