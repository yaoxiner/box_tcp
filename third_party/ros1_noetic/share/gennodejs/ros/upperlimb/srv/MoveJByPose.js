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

class MoveJByPoseRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.pose = null;
      this.q7 = null;
      this.v = null;
      this.acc = null;
      this.is_async = null;
      this.arm_type = null;
    }
    else {
      if (initObj.hasOwnProperty('pose')) {
        this.pose = initObj.pose
      }
      else {
        this.pose = new Array(2).fill(new geometry_msgs.msg.Pose());
      }
      if (initObj.hasOwnProperty('q7')) {
        this.q7 = initObj.q7
      }
      else {
        this.q7 = new Array(2).fill(0);
      }
      if (initObj.hasOwnProperty('v')) {
        this.v = initObj.v
      }
      else {
        this.v = 0.0;
      }
      if (initObj.hasOwnProperty('acc')) {
        this.acc = initObj.acc
      }
      else {
        this.acc = 0.0;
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
    // Serializes a message object of type MoveJByPoseRequest
    // Check that the constant length array field [pose] has the right length
    if (obj.pose.length !== 2) {
      throw new Error('Unable to serialize array field pose - length must be 2')
    }
    // Serialize message field [pose]
    obj.pose.forEach((val) => {
      bufferOffset = geometry_msgs.msg.Pose.serialize(val, buffer, bufferOffset);
    });
    // Check that the constant length array field [q7] has the right length
    if (obj.q7.length !== 2) {
      throw new Error('Unable to serialize array field q7 - length must be 2')
    }
    // Serialize message field [q7]
    bufferOffset = _arraySerializer.float64(obj.q7, buffer, bufferOffset, 2);
    // Serialize message field [v]
    bufferOffset = _serializer.float64(obj.v, buffer, bufferOffset);
    // Serialize message field [acc]
    bufferOffset = _serializer.float64(obj.acc, buffer, bufferOffset);
    // Serialize message field [is_async]
    bufferOffset = _serializer.bool(obj.is_async, buffer, bufferOffset);
    // Serialize message field [arm_type]
    bufferOffset = _serializer.int8(obj.arm_type, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MoveJByPoseRequest
    let len;
    let data = new MoveJByPoseRequest(null);
    // Deserialize message field [pose]
    len = 2;
    data.pose = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.pose[i] = geometry_msgs.msg.Pose.deserialize(buffer, bufferOffset)
    }
    // Deserialize message field [q7]
    data.q7 = _arrayDeserializer.float64(buffer, bufferOffset, 2)
    // Deserialize message field [v]
    data.v = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [acc]
    data.acc = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [is_async]
    data.is_async = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [arm_type]
    data.arm_type = _deserializer.int8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 90;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/MoveJByPoseRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '4502dbc010ead86c8f93d1e58da7b2a5';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    geometry_msgs/Pose[2] pose                # 对应的目标位姿     当调用左臂或右臂服务时,始终使用索引为0的数据;当调用双臂服务时，索引0为左臂,索引1为右臂 。    [m]、[rad]
    float64[2] q7                             # 第七关节角度       当调用左臂或右臂服务时,始终使用索引为0的数据;当调用双臂服务时，索引0为左臂,索引1为右臂。     [rad]   Deprecated on 1.4.0+
    float64 v                                 # 最大速度       [rad/s]
    float64 acc                               # 最大加速度      [rad/s^2]
    bool is_async                             # 执行方式 true:立即返回,并且可以被打断;false:阻塞执行,等待执行完成后返回.
    int8 arm_type                             # 参与笛卡尔空间规划的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+
    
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
    const resolved = new MoveJByPoseRequest(null);
    if (msg.pose !== undefined) {
      resolved.pose = new Array(2)
      for (let i = 0; i < resolved.pose.length; ++i) {
        if (msg.pose.length > i) {
          resolved.pose[i] = geometry_msgs.msg.Pose.Resolve(msg.pose[i]);
        }
        else {
          resolved.pose[i] = new geometry_msgs.msg.Pose();
        }
      }
    }
    else {
      resolved.pose = new Array(2).fill(new geometry_msgs.msg.Pose())
    }

    if (msg.q7 !== undefined) {
      resolved.q7 = msg.q7;
    }
    else {
      resolved.q7 = new Array(2).fill(0)
    }

    if (msg.v !== undefined) {
      resolved.v = msg.v;
    }
    else {
      resolved.v = 0.0
    }

    if (msg.acc !== undefined) {
      resolved.acc = msg.acc;
    }
    else {
      resolved.acc = 0.0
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

class MoveJByPoseResponse {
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
    // Serializes a message object of type MoveJByPoseResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MoveJByPoseResponse
    let len;
    let data = new MoveJByPoseResponse(null);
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
    return 'upperlimb/MoveJByPoseResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '937c9679a518e3a18d831e57125ea522';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool success                              # 执行结果,该结果只反映命令的调用结果,并不能代表动作是否执行到位   
    string message                            # 提示信息
    
    
    
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new MoveJByPoseResponse(null);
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
  Request: MoveJByPoseRequest,
  Response: MoveJByPoseResponse,
  md5sum() { return '84670065286d2e0994d5de72f31b8575'; },
  datatype() { return 'upperlimb/MoveJByPose'; }
};
