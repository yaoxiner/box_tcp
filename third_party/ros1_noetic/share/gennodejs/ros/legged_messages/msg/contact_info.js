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

class contact_info {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.cmdContactFlag = null;
      this.estContactFlag = null;
      this.fusionProbability = null;
      this.swingPhase = null;
      this.stancePhase = null;
      this.endEffectorCurrentPositionZ = null;
      this.contactForceZ = null;
      this.pPhase = null;
      this.pHeight = null;
      this.pForce = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('cmdContactFlag')) {
        this.cmdContactFlag = initObj.cmdContactFlag
      }
      else {
        this.cmdContactFlag = [];
      }
      if (initObj.hasOwnProperty('estContactFlag')) {
        this.estContactFlag = initObj.estContactFlag
      }
      else {
        this.estContactFlag = [];
      }
      if (initObj.hasOwnProperty('fusionProbability')) {
        this.fusionProbability = initObj.fusionProbability
      }
      else {
        this.fusionProbability = [];
      }
      if (initObj.hasOwnProperty('swingPhase')) {
        this.swingPhase = initObj.swingPhase
      }
      else {
        this.swingPhase = [];
      }
      if (initObj.hasOwnProperty('stancePhase')) {
        this.stancePhase = initObj.stancePhase
      }
      else {
        this.stancePhase = [];
      }
      if (initObj.hasOwnProperty('endEffectorCurrentPositionZ')) {
        this.endEffectorCurrentPositionZ = initObj.endEffectorCurrentPositionZ
      }
      else {
        this.endEffectorCurrentPositionZ = [];
      }
      if (initObj.hasOwnProperty('contactForceZ')) {
        this.contactForceZ = initObj.contactForceZ
      }
      else {
        this.contactForceZ = [];
      }
      if (initObj.hasOwnProperty('pPhase')) {
        this.pPhase = initObj.pPhase
      }
      else {
        this.pPhase = [];
      }
      if (initObj.hasOwnProperty('pHeight')) {
        this.pHeight = initObj.pHeight
      }
      else {
        this.pHeight = [];
      }
      if (initObj.hasOwnProperty('pForce')) {
        this.pForce = initObj.pForce
      }
      else {
        this.pForce = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type contact_info
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [cmdContactFlag]
    bufferOffset = _arraySerializer.float32(obj.cmdContactFlag, buffer, bufferOffset, null);
    // Serialize message field [estContactFlag]
    bufferOffset = _arraySerializer.float32(obj.estContactFlag, buffer, bufferOffset, null);
    // Serialize message field [fusionProbability]
    bufferOffset = _arraySerializer.float32(obj.fusionProbability, buffer, bufferOffset, null);
    // Serialize message field [swingPhase]
    bufferOffset = _arraySerializer.float32(obj.swingPhase, buffer, bufferOffset, null);
    // Serialize message field [stancePhase]
    bufferOffset = _arraySerializer.float32(obj.stancePhase, buffer, bufferOffset, null);
    // Serialize message field [endEffectorCurrentPositionZ]
    bufferOffset = _arraySerializer.float32(obj.endEffectorCurrentPositionZ, buffer, bufferOffset, null);
    // Serialize message field [contactForceZ]
    bufferOffset = _arraySerializer.float32(obj.contactForceZ, buffer, bufferOffset, null);
    // Serialize message field [pPhase]
    bufferOffset = _arraySerializer.float32(obj.pPhase, buffer, bufferOffset, null);
    // Serialize message field [pHeight]
    bufferOffset = _arraySerializer.float32(obj.pHeight, buffer, bufferOffset, null);
    // Serialize message field [pForce]
    bufferOffset = _arraySerializer.float32(obj.pForce, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type contact_info
    let len;
    let data = new contact_info(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [cmdContactFlag]
    data.cmdContactFlag = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [estContactFlag]
    data.estContactFlag = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [fusionProbability]
    data.fusionProbability = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [swingPhase]
    data.swingPhase = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [stancePhase]
    data.stancePhase = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [endEffectorCurrentPositionZ]
    data.endEffectorCurrentPositionZ = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [contactForceZ]
    data.contactForceZ = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [pPhase]
    data.pPhase = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [pHeight]
    data.pHeight = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [pForce]
    data.pForce = _arrayDeserializer.float32(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    length += 4 * object.cmdContactFlag.length;
    length += 4 * object.estContactFlag.length;
    length += 4 * object.fusionProbability.length;
    length += 4 * object.swingPhase.length;
    length += 4 * object.stancePhase.length;
    length += 4 * object.endEffectorCurrentPositionZ.length;
    length += 4 * object.contactForceZ.length;
    length += 4 * object.pPhase.length;
    length += 4 * object.pHeight.length;
    length += 4 * object.pForce.length;
    return length + 40;
  }

  static datatype() {
    // Returns string type for a message object
    return 'legged_messages/contact_info';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '0994fa3e1449a788f0ec8f37baca3896';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    std_msgs/Header header
    float32[] cmdContactFlag
    float32[] estContactFlag
    float32[] fusionProbability
    float32[] swingPhase
    float32[] stancePhase
    float32[] endEffectorCurrentPositionZ
    float32[] contactForceZ
    float32[] pPhase
    float32[] pHeight
    float32[] pForce
    
    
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
    const resolved = new contact_info(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.cmdContactFlag !== undefined) {
      resolved.cmdContactFlag = msg.cmdContactFlag;
    }
    else {
      resolved.cmdContactFlag = []
    }

    if (msg.estContactFlag !== undefined) {
      resolved.estContactFlag = msg.estContactFlag;
    }
    else {
      resolved.estContactFlag = []
    }

    if (msg.fusionProbability !== undefined) {
      resolved.fusionProbability = msg.fusionProbability;
    }
    else {
      resolved.fusionProbability = []
    }

    if (msg.swingPhase !== undefined) {
      resolved.swingPhase = msg.swingPhase;
    }
    else {
      resolved.swingPhase = []
    }

    if (msg.stancePhase !== undefined) {
      resolved.stancePhase = msg.stancePhase;
    }
    else {
      resolved.stancePhase = []
    }

    if (msg.endEffectorCurrentPositionZ !== undefined) {
      resolved.endEffectorCurrentPositionZ = msg.endEffectorCurrentPositionZ;
    }
    else {
      resolved.endEffectorCurrentPositionZ = []
    }

    if (msg.contactForceZ !== undefined) {
      resolved.contactForceZ = msg.contactForceZ;
    }
    else {
      resolved.contactForceZ = []
    }

    if (msg.pPhase !== undefined) {
      resolved.pPhase = msg.pPhase;
    }
    else {
      resolved.pPhase = []
    }

    if (msg.pHeight !== undefined) {
      resolved.pHeight = msg.pHeight;
    }
    else {
      resolved.pHeight = []
    }

    if (msg.pForce !== undefined) {
      resolved.pForce = msg.pForce;
    }
    else {
      resolved.pForce = []
    }

    return resolved;
    }
};

module.exports = contact_info;
