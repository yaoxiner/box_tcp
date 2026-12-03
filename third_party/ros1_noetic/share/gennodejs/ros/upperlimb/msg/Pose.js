// Auto-generated. Do not edit!

// (in-package upperlimb.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let geometry_msgs = _finder('geometry_msgs');
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class Pose {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.position = null;
      this.quaternion = null;
      this.rpy_rad = null;
      this.rpy_deg = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('position')) {
        this.position = initObj.position
      }
      else {
        this.position = new geometry_msgs.msg.Point();
      }
      if (initObj.hasOwnProperty('quaternion')) {
        this.quaternion = initObj.quaternion
      }
      else {
        this.quaternion = new geometry_msgs.msg.Quaternion();
      }
      if (initObj.hasOwnProperty('rpy_rad')) {
        this.rpy_rad = initObj.rpy_rad
      }
      else {
        this.rpy_rad = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('rpy_deg')) {
        this.rpy_deg = initObj.rpy_deg
      }
      else {
        this.rpy_deg = new Array(3).fill(0);
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type Pose
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [position]
    bufferOffset = geometry_msgs.msg.Point.serialize(obj.position, buffer, bufferOffset);
    // Serialize message field [quaternion]
    bufferOffset = geometry_msgs.msg.Quaternion.serialize(obj.quaternion, buffer, bufferOffset);
    // Check that the constant length array field [rpy_rad] has the right length
    if (obj.rpy_rad.length !== 3) {
      throw new Error('Unable to serialize array field rpy_rad - length must be 3')
    }
    // Serialize message field [rpy_rad]
    bufferOffset = _arraySerializer.float64(obj.rpy_rad, buffer, bufferOffset, 3);
    // Check that the constant length array field [rpy_deg] has the right length
    if (obj.rpy_deg.length !== 3) {
      throw new Error('Unable to serialize array field rpy_deg - length must be 3')
    }
    // Serialize message field [rpy_deg]
    bufferOffset = _arraySerializer.float64(obj.rpy_deg, buffer, bufferOffset, 3);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type Pose
    let len;
    let data = new Pose(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [position]
    data.position = geometry_msgs.msg.Point.deserialize(buffer, bufferOffset);
    // Deserialize message field [quaternion]
    data.quaternion = geometry_msgs.msg.Quaternion.deserialize(buffer, bufferOffset);
    // Deserialize message field [rpy_rad]
    data.rpy_rad = _arrayDeserializer.float64(buffer, bufferOffset, 3)
    // Deserialize message field [rpy_deg]
    data.rpy_deg = _arrayDeserializer.float64(buffer, bufferOffset, 3)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    return length + 104;
  }

  static datatype() {
    // Returns string type for a message object
    return 'upperlimb/Pose';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '91bc015b775889c1d4dd99de84b031fc';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    Header header                          # 当前时间戳
    geometry_msgs/Point position           # [x, y, z]     单位:m
    geometry_msgs/Quaternion quaternion    # 四元素
    float64[3] rpy_rad                     # [r, p, y]     弧度
    float64[3] rpy_deg                     # [r, p, y]     角度
    
    
    
    # RPY  定轴X-Y-Z旋转  绕动轴Z-Y-X旋转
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
    
    ================================================================================
    MSG: geometry_msgs/Point
    # This contains the position of a point in free space
    float64 x
    float64 y
    float64 z
    
    ================================================================================
    MSG: geometry_msgs/Quaternion
    # This represents an orientation in free space in quaternion form.
    
    float64 x
    float64 y
    float64 z
    float64 w
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new Pose(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.position !== undefined) {
      resolved.position = geometry_msgs.msg.Point.Resolve(msg.position)
    }
    else {
      resolved.position = new geometry_msgs.msg.Point()
    }

    if (msg.quaternion !== undefined) {
      resolved.quaternion = geometry_msgs.msg.Quaternion.Resolve(msg.quaternion)
    }
    else {
      resolved.quaternion = new geometry_msgs.msg.Quaternion()
    }

    if (msg.rpy_rad !== undefined) {
      resolved.rpy_rad = msg.rpy_rad;
    }
    else {
      resolved.rpy_rad = new Array(3).fill(0)
    }

    if (msg.rpy_deg !== undefined) {
      resolved.rpy_deg = msg.rpy_deg;
    }
    else {
      resolved.rpy_deg = new Array(3).fill(0)
    }

    return resolved;
    }
};

module.exports = Pose;
