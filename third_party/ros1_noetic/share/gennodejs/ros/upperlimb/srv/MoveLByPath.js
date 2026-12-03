// Auto-generated. Do not edit!

// (in-package upperlimb.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let geometry_msgs = _finder('geometry_msgs');

//-----------------------------------------------------------


//-----------------------------------------------------------

class MoveLByPathRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.left_arm_path = null;
      this.right_arm_path = null;
      this.time = null;
      this.timestamp = null;
      this.is_async = null;
      this.arm_type = null;
    }
    else {
      if (initObj.hasOwnProperty('left_arm_path')) {
        this.left_arm_path = initObj.left_arm_path
      }
      else {
        this.left_arm_path = [];
      }
      if (initObj.hasOwnProperty('right_arm_path')) {
        this.right_arm_path = initObj.right_arm_path
      }
      else {
        this.right_arm_path = [];
      }
      if (initObj.hasOwnProperty('time')) {
        this.time = initObj.time
      }
      else {
        this.time = 0.0;
      }
      if (initObj.hasOwnProperty('timestamp')) {
        this.timestamp = initObj.timestamp
      }
      else {
        this.timestamp = [];
      }
      if (initObj.hasOwnProperty('is_async')) {
        this.is_async = initObj.is_async
      }
      else {
        this.is_async = false;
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
    // Serializes a message object of type MoveLByPathRequest
    // Serialize message field [left_arm_path]
    // Serialize the length for message field [left_arm_path]
    bufferOffset = _serializer.uint32(obj.left_arm_path.length, buffer, bufferOffset);
    obj.left_arm_path.forEach((val) => {
      bufferOffset = geometry_msgs.msg.Pose.serialize(val, buffer, bufferOffset);
    });
    // Serialize message field [right_arm_path]
    // Serialize the length for message field [right_arm_path]
    bufferOffset = _serializer.uint32(obj.right_arm_path.length, buffer, bufferOffset);
    obj.right_arm_path.forEach((val) => {
      bufferOffset = geometry_msgs.msg.Pose.serialize(val, buffer, bufferOffset);
    });
    // Serialize message field [time]
    bufferOffset = _serializer.float64(obj.time, buffer, bufferOffset);
    // Serialize message field [timestamp]
    bufferOffset = _arraySerializer.float64(obj.timestamp, buffer, bufferOffset, null);
    // Serialize message field [is_async]
    bufferOffset = _serializer.bool(obj.is_async, buffer, bufferOffset);
    // Serialize message field [arm_type]
    bufferOffset = _serializer.int8(obj.arm_type, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MoveLByPathRequest
    let len;
    let data = new MoveLByPathRequest(null);
    // Deserialize message field [left_arm_path]
    // Deserialize array length for message field [left_arm_path]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.left_arm_path = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.left_arm_path[i] = geometry_msgs.msg.Pose.deserialize(buffer, bufferOffset)
    }
    // Deserialize message field [right_arm_path]
    // Deserialize array length for message field [right_arm_path]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.right_arm_path = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.right_arm_path[i] = geometry_msgs.msg.Pose.deserialize(buffer, bufferOffset)
    }
    // Deserialize message field [time]
    data.time = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [timestamp]
    data.timestamp = _arrayDeserializer.float64(buffer, bufferOffset, null)
    // Deserialize message field [is_async]
    data.is_async = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [arm_type]
    data.arm_type = _deserializer.int8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += 56 * object.left_arm_path.length;
    length += 56 * object.right_arm_path.length;
    length += 8 * object.timestamp.length;
    return length + 22;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/MoveLByPathRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'd72bd7529eda8f2f5d13409e29edf526';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    geometry_msgs/Pose[] left_arm_path              # 位姿数组,当控制单臂时始终使用索引为0的数据,当控制双臂时索引0为左臂,索引1为右臂 
    geometry_msgs/Pose[] right_arm_path             # 位姿数组,当控制单臂时始终使用索引为0的数据,当控制双臂时索引0为左臂,索引1为右臂 
    float64 time                                    # 运行总时间 [s]    当指定总时间时 忽略时间戳参数
    float64[] timestamp                             # 每一个关节角路径对应的时间戳 [s]
    bool is_async                                   # 是否同步运行
    int8 arm_type                                   # 参与笛卡尔空间规划的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+
    
    ================================================================================
    MSG: geometry_msgs/Pose
    # A representation of pose in free space, composed of position and orientation. 
    Point position
    Quaternion orientation
    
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
    const resolved = new MoveLByPathRequest(null);
    if (msg.left_arm_path !== undefined) {
      resolved.left_arm_path = new Array(msg.left_arm_path.length);
      for (let i = 0; i < resolved.left_arm_path.length; ++i) {
        resolved.left_arm_path[i] = geometry_msgs.msg.Pose.Resolve(msg.left_arm_path[i]);
      }
    }
    else {
      resolved.left_arm_path = []
    }

    if (msg.right_arm_path !== undefined) {
      resolved.right_arm_path = new Array(msg.right_arm_path.length);
      for (let i = 0; i < resolved.right_arm_path.length; ++i) {
        resolved.right_arm_path[i] = geometry_msgs.msg.Pose.Resolve(msg.right_arm_path[i]);
      }
    }
    else {
      resolved.right_arm_path = []
    }

    if (msg.time !== undefined) {
      resolved.time = msg.time;
    }
    else {
      resolved.time = 0.0
    }

    if (msg.timestamp !== undefined) {
      resolved.timestamp = msg.timestamp;
    }
    else {
      resolved.timestamp = []
    }

    if (msg.is_async !== undefined) {
      resolved.is_async = msg.is_async;
    }
    else {
      resolved.is_async = false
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

class MoveLByPathResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
    }
    else {
      if (initObj.hasOwnProperty('success')) {
        this.success = initObj.success
      }
      else {
        this.success = false;
      }
      if (initObj.hasOwnProperty('message')) {
        this.message = initObj.message
      }
      else {
        this.message = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type MoveLByPathResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MoveLByPathResponse
    let len;
    let data = new MoveLByPathResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    return length + 5;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/MoveLByPathResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '937c9679a518e3a18d831e57125ea522';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool success
    string message
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new MoveLByPathResponse(null);
    if (msg.success !== undefined) {
      resolved.success = msg.success;
    }
    else {
      resolved.success = false
    }

    if (msg.message !== undefined) {
      resolved.message = msg.message;
    }
    else {
      resolved.message = ''
    }

    return resolved;
    }
};

module.exports = {
  Request: MoveLByPathRequest,
  Response: MoveLByPathResponse,
  md5sum() { return '873f41e5f1e990d9cb6b45548e8191b9'; },
  datatype() { return 'upperlimb/MoveLByPath'; }
};
