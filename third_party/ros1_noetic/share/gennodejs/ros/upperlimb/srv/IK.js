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

let Joints = require('../msg/Joints.js');

//-----------------------------------------------------------

class IKRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.pose = null;
      this.q7 = null;
      this.q_init = null;
      this.q_ref = null;
      this.arm_type = null;
    }
    else {
      if (initObj.hasOwnProperty('pose')) {
        this.pose = initObj.pose
      }
      else {
        this.pose = new geometry_msgs.msg.Pose();
      }
      if (initObj.hasOwnProperty('q7')) {
        this.q7 = initObj.q7
      }
      else {
        this.q7 = 0.0;
      }
      if (initObj.hasOwnProperty('q_init')) {
        this.q_init = initObj.q_init
      }
      else {
        this.q_init = [];
      }
      if (initObj.hasOwnProperty('q_ref')) {
        this.q_ref = initObj.q_ref
      }
      else {
        this.q_ref = [];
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
    // Serializes a message object of type IKRequest
    // Serialize message field [pose]
    bufferOffset = geometry_msgs.msg.Pose.serialize(obj.pose, buffer, bufferOffset);
    // Serialize message field [q7]
    bufferOffset = _serializer.float64(obj.q7, buffer, bufferOffset);
    // Serialize message field [q_init]
    bufferOffset = _arraySerializer.float64(obj.q_init, buffer, bufferOffset, null);
    // Serialize message field [q_ref]
    bufferOffset = _arraySerializer.float64(obj.q_ref, buffer, bufferOffset, null);
    // Serialize message field [arm_type]
    bufferOffset = _serializer.int8(obj.arm_type, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type IKRequest
    let len;
    let data = new IKRequest(null);
    // Deserialize message field [pose]
    data.pose = geometry_msgs.msg.Pose.deserialize(buffer, bufferOffset);
    // Deserialize message field [q7]
    data.q7 = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [q_init]
    data.q_init = _arrayDeserializer.float64(buffer, bufferOffset, null)
    // Deserialize message field [q_ref]
    data.q_ref = _arrayDeserializer.float64(buffer, bufferOffset, null)
    // Deserialize message field [arm_type]
    data.arm_type = _deserializer.int8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += 8 * object.q_init.length;
    length += 8 * object.q_ref.length;
    return length + 73;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/IKRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'a1c642dc58c324a45a5e869d8e95a6d2';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    geometry_msgs/Pose pose           # tcp的位姿       xyz:[m]
    float64 q7                        # 第七关节角       [rad]       Deprecated on 1.4.0, 该参数传入不影响实际使用
    float64[] q_init                  # 起始关节角                   Add on 1.4.0, 该参数不传入默认使用当前关节位置,建议根据实际情况传入
    float64[] q_ref                   # 参考关节角                   Add on 1.4.0, 该参数不传入默认使用当前关节位置,建议根据实际情况传入
    int8 arm_type                     # 参与逆解的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg
    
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
    const resolved = new IKRequest(null);
    if (msg.pose !== undefined) {
      resolved.pose = geometry_msgs.msg.Pose.Resolve(msg.pose)
    }
    else {
      resolved.pose = new geometry_msgs.msg.Pose()
    }

    if (msg.q7 !== undefined) {
      resolved.q7 = msg.q7;
    }
    else {
      resolved.q7 = 0.0
    }

    if (msg.q_init !== undefined) {
      resolved.q_init = msg.q_init;
    }
    else {
      resolved.q_init = []
    }

    if (msg.q_ref !== undefined) {
      resolved.q_ref = msg.q_ref;
    }
    else {
      resolved.q_ref = []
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

class IKResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
      this.nums = null;
      this.joints = null;
      this.arm_type = null;
      this.phi = null;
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
      if (initObj.hasOwnProperty('nums')) {
        this.nums = initObj.nums
      }
      else {
        this.nums = 0;
      }
      if (initObj.hasOwnProperty('joints')) {
        this.joints = initObj.joints
      }
      else {
        this.joints = [];
      }
      if (initObj.hasOwnProperty('arm_type')) {
        this.arm_type = initObj.arm_type
      }
      else {
        this.arm_type = [];
      }
      if (initObj.hasOwnProperty('phi')) {
        this.phi = initObj.phi
      }
      else {
        this.phi = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type IKResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    // Serialize message field [nums]
    bufferOffset = _serializer.int32(obj.nums, buffer, bufferOffset);
    // Serialize message field [joints]
    // Serialize the length for message field [joints]
    bufferOffset = _serializer.uint32(obj.joints.length, buffer, bufferOffset);
    obj.joints.forEach((val) => {
      bufferOffset = Joints.serialize(val, buffer, bufferOffset);
    });
    // Serialize message field [arm_type]
    bufferOffset = _arraySerializer.int8(obj.arm_type, buffer, bufferOffset, null);
    // Serialize message field [phi]
    bufferOffset = _arraySerializer.float64(obj.phi, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type IKResponse
    let len;
    let data = new IKResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [nums]
    data.nums = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [joints]
    // Deserialize array length for message field [joints]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.joints = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.joints[i] = Joints.deserialize(buffer, bufferOffset)
    }
    // Deserialize message field [arm_type]
    data.arm_type = _arrayDeserializer.int8(buffer, bufferOffset, null)
    // Deserialize message field [phi]
    data.phi = _arrayDeserializer.float64(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    object.joints.forEach((val) => {
      length += Joints.getMessageSize(val);
    });
    length += object.arm_type.length;
    length += 8 * object.phi.length;
    return length + 21;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/IKResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '3e06ceadbdfbdf6ac8bcc4265b4b2ee7';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool success                      # 是否有解
    string message                    # 提示信息
    int32 nums                        # 解的数量
    upperlimb/Joints[] joints         # 关节角          [rad]
    int8[] arm_type                   # 对应关节角对应的arm_type编码  Add on 1.4.0
    float64[] phi                     # 臂角,索引与逆解后的关节角对应   Deprecated on 1.4.0
    
    
    ================================================================================
    MSG: upperlimb/Joints
    float64[] joint         # 关节数据. 不同机型不同type对应的数据长度见下表     单位:[rad]
    
    
    
    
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
    const resolved = new IKResponse(null);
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

    if (msg.nums !== undefined) {
      resolved.nums = msg.nums;
    }
    else {
      resolved.nums = 0
    }

    if (msg.joints !== undefined) {
      resolved.joints = new Array(msg.joints.length);
      for (let i = 0; i < resolved.joints.length; ++i) {
        resolved.joints[i] = Joints.Resolve(msg.joints[i]);
      }
    }
    else {
      resolved.joints = []
    }

    if (msg.arm_type !== undefined) {
      resolved.arm_type = msg.arm_type;
    }
    else {
      resolved.arm_type = []
    }

    if (msg.phi !== undefined) {
      resolved.phi = msg.phi;
    }
    else {
      resolved.phi = []
    }

    return resolved;
    }
};

module.exports = {
  Request: IKRequest,
  Response: IKResponse,
  md5sum() { return '2477994b7179f746f7bc1537e8efa32f'; },
  datatype() { return 'upperlimb/IK'; }
};
