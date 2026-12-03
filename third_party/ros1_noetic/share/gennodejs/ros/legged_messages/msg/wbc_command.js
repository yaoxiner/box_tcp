// Auto-generated. Do not edit!

// (in-package legged_messages.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class wbc_command {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.wbc_planned_torque = null;
      this.wbc_planned_joint_acc = null;
      this.wbc_planned_body_acc = null;
      this.wbc_planned_contact_force = null;
      this.wbc_planned_joint_pos = null;
      this.wbc_planned_joint_vel = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('wbc_planned_torque')) {
        this.wbc_planned_torque = initObj.wbc_planned_torque
      }
      else {
        this.wbc_planned_torque = [];
      }
      if (initObj.hasOwnProperty('wbc_planned_joint_acc')) {
        this.wbc_planned_joint_acc = initObj.wbc_planned_joint_acc
      }
      else {
        this.wbc_planned_joint_acc = [];
      }
      if (initObj.hasOwnProperty('wbc_planned_body_acc')) {
        this.wbc_planned_body_acc = initObj.wbc_planned_body_acc
      }
      else {
        this.wbc_planned_body_acc = [];
      }
      if (initObj.hasOwnProperty('wbc_planned_contact_force')) {
        this.wbc_planned_contact_force = initObj.wbc_planned_contact_force
      }
      else {
        this.wbc_planned_contact_force = [];
      }
      if (initObj.hasOwnProperty('wbc_planned_joint_pos')) {
        this.wbc_planned_joint_pos = initObj.wbc_planned_joint_pos
      }
      else {
        this.wbc_planned_joint_pos = [];
      }
      if (initObj.hasOwnProperty('wbc_planned_joint_vel')) {
        this.wbc_planned_joint_vel = initObj.wbc_planned_joint_vel
      }
      else {
        this.wbc_planned_joint_vel = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type wbc_command
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [wbc_planned_torque]
    bufferOffset = _arraySerializer.float32(obj.wbc_planned_torque, buffer, bufferOffset, null);
    // Serialize message field [wbc_planned_joint_acc]
    bufferOffset = _arraySerializer.float32(obj.wbc_planned_joint_acc, buffer, bufferOffset, null);
    // Serialize message field [wbc_planned_body_acc]
    bufferOffset = _arraySerializer.float32(obj.wbc_planned_body_acc, buffer, bufferOffset, null);
    // Serialize message field [wbc_planned_contact_force]
    bufferOffset = _arraySerializer.float32(obj.wbc_planned_contact_force, buffer, bufferOffset, null);
    // Serialize message field [wbc_planned_joint_pos]
    bufferOffset = _arraySerializer.float32(obj.wbc_planned_joint_pos, buffer, bufferOffset, null);
    // Serialize message field [wbc_planned_joint_vel]
    bufferOffset = _arraySerializer.float32(obj.wbc_planned_joint_vel, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type wbc_command
    let len;
    let data = new wbc_command(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [wbc_planned_torque]
    data.wbc_planned_torque = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [wbc_planned_joint_acc]
    data.wbc_planned_joint_acc = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [wbc_planned_body_acc]
    data.wbc_planned_body_acc = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [wbc_planned_contact_force]
    data.wbc_planned_contact_force = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [wbc_planned_joint_pos]
    data.wbc_planned_joint_pos = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [wbc_planned_joint_vel]
    data.wbc_planned_joint_vel = _arrayDeserializer.float32(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    length += 4 * object.wbc_planned_torque.length;
    length += 4 * object.wbc_planned_joint_acc.length;
    length += 4 * object.wbc_planned_body_acc.length;
    length += 4 * object.wbc_planned_contact_force.length;
    length += 4 * object.wbc_planned_joint_pos.length;
    length += 4 * object.wbc_planned_joint_vel.length;
    return length + 24;
  }

  static datatype() {
    // Returns string type for a message object
    return 'legged_messages/wbc_command';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '83a3cc0800338c09ae87c87430b29337';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    std_msgs/Header header
    float32[] wbc_planned_torque
    float32[] wbc_planned_joint_acc
    float32[] wbc_planned_body_acc
    float32[] wbc_planned_contact_force
    float32[] wbc_planned_joint_pos
    float32[] wbc_planned_joint_vel
    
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
    const resolved = new wbc_command(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.wbc_planned_torque !== undefined) {
      resolved.wbc_planned_torque = msg.wbc_planned_torque;
    }
    else {
      resolved.wbc_planned_torque = []
    }

    if (msg.wbc_planned_joint_acc !== undefined) {
      resolved.wbc_planned_joint_acc = msg.wbc_planned_joint_acc;
    }
    else {
      resolved.wbc_planned_joint_acc = []
    }

    if (msg.wbc_planned_body_acc !== undefined) {
      resolved.wbc_planned_body_acc = msg.wbc_planned_body_acc;
    }
    else {
      resolved.wbc_planned_body_acc = []
    }

    if (msg.wbc_planned_contact_force !== undefined) {
      resolved.wbc_planned_contact_force = msg.wbc_planned_contact_force;
    }
    else {
      resolved.wbc_planned_contact_force = []
    }

    if (msg.wbc_planned_joint_pos !== undefined) {
      resolved.wbc_planned_joint_pos = msg.wbc_planned_joint_pos;
    }
    else {
      resolved.wbc_planned_joint_pos = []
    }

    if (msg.wbc_planned_joint_vel !== undefined) {
      resolved.wbc_planned_joint_vel = msg.wbc_planned_joint_vel;
    }
    else {
      resolved.wbc_planned_joint_vel = []
    }

    return resolved;
    }
};

module.exports = wbc_command;
