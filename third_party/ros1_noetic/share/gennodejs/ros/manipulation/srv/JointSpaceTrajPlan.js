// Auto-generated. Do not edit!

// (in-package manipulation.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let sensor_msgs = _finder('sensor_msgs');

//-----------------------------------------------------------

let trajectory_msgs = _finder('trajectory_msgs');

//-----------------------------------------------------------

class JointSpaceTrajPlanRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.which_arm = null;
      this.joint_states = null;
    }
    else {
      if (initObj.hasOwnProperty('which_arm')) {
        this.which_arm = initObj.which_arm
      }
      else {
        this.which_arm = '';
      }
      if (initObj.hasOwnProperty('joint_states')) {
        this.joint_states = initObj.joint_states
      }
      else {
        this.joint_states = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type JointSpaceTrajPlanRequest
    // Serialize message field [which_arm]
    bufferOffset = _serializer.string(obj.which_arm, buffer, bufferOffset);
    // Serialize message field [joint_states]
    // Serialize the length for message field [joint_states]
    bufferOffset = _serializer.uint32(obj.joint_states.length, buffer, bufferOffset);
    obj.joint_states.forEach((val) => {
      bufferOffset = sensor_msgs.msg.JointState.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type JointSpaceTrajPlanRequest
    let len;
    let data = new JointSpaceTrajPlanRequest(null);
    // Deserialize message field [which_arm]
    data.which_arm = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [joint_states]
    // Deserialize array length for message field [joint_states]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.joint_states = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.joint_states[i] = sensor_msgs.msg.JointState.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.which_arm);
    object.joint_states.forEach((val) => {
      length += sensor_msgs.msg.JointState.getMessageSize(val);
    });
    return length + 8;
  }

  static datatype() {
    // Returns string type for a service object
    return 'manipulation/JointSpaceTrajPlanRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'cb15ec85a6460f5cfcc3220021ef1c58';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Request
    string which_arm                  # 手臂选择, "left" or "right"
    sensor_msgs/JointState[] joint_states # 一系列的关节状态目标点（航点）
    
    ================================================================================
    MSG: sensor_msgs/JointState
    # This is a message that holds data to describe the state of a set of torque controlled joints. 
    #
    # The state of each joint (revolute or prismatic) is defined by:
    #  * the position of the joint (rad or m),
    #  * the velocity of the joint (rad/s or m/s) and 
    #  * the effort that is applied in the joint (Nm or N).
    #
    # Each joint is uniquely identified by its name
    # The header specifies the time at which the joint states were recorded. All the joint states
    # in one message have to be recorded at the same time.
    #
    # This message consists of a multiple arrays, one for each part of the joint state. 
    # The goal is to make each of the fields optional. When e.g. your joints have no
    # effort associated with them, you can leave the effort array empty. 
    #
    # All arrays in this message should have the same size, or be empty.
    # This is the only way to uniquely associate the joint name with the correct
    # states.
    
    
    Header header
    
    string[] name
    float64[] position
    float64[] velocity
    float64[] effort
    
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
    const resolved = new JointSpaceTrajPlanRequest(null);
    if (msg.which_arm !== undefined) {
      resolved.which_arm = msg.which_arm;
    }
    else {
      resolved.which_arm = ''
    }

    if (msg.joint_states !== undefined) {
      resolved.joint_states = new Array(msg.joint_states.length);
      for (let i = 0; i < resolved.joint_states.length; ++i) {
        resolved.joint_states[i] = sensor_msgs.msg.JointState.Resolve(msg.joint_states[i]);
      }
    }
    else {
      resolved.joint_states = []
    }

    return resolved;
    }
};

class JointSpaceTrajPlanResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
      this.ros_trajectory = null;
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
      if (initObj.hasOwnProperty('ros_trajectory')) {
        this.ros_trajectory = initObj.ros_trajectory
      }
      else {
        this.ros_trajectory = new trajectory_msgs.msg.JointTrajectory();
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type JointSpaceTrajPlanResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    // Serialize message field [ros_trajectory]
    bufferOffset = trajectory_msgs.msg.JointTrajectory.serialize(obj.ros_trajectory, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type JointSpaceTrajPlanResponse
    let len;
    let data = new JointSpaceTrajPlanResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [ros_trajectory]
    data.ros_trajectory = trajectory_msgs.msg.JointTrajectory.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    length += trajectory_msgs.msg.JointTrajectory.getMessageSize(object.ros_trajectory);
    return length + 5;
  }

  static datatype() {
    // Returns string type for a service object
    return 'manipulation/JointSpaceTrajPlanResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '32dcb56618e3066db47b7d02608c8f84';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Response
    bool success                      # 是否成功
    string message                    # 反馈信息
    trajectory_msgs/JointTrajectory ros_trajectory # 规划生成的关节空间轨迹
    
    ================================================================================
    MSG: trajectory_msgs/JointTrajectory
    Header header
    string[] joint_names
    JointTrajectoryPoint[] points
    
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
    MSG: trajectory_msgs/JointTrajectoryPoint
    # Each trajectory point specifies either positions[, velocities[, accelerations]]
    # or positions[, effort] for the trajectory to be executed.
    # All specified values are in the same order as the joint names in JointTrajectory.msg
    
    float64[] positions
    float64[] velocities
    float64[] accelerations
    float64[] effort
    duration time_from_start
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new JointSpaceTrajPlanResponse(null);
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

    if (msg.ros_trajectory !== undefined) {
      resolved.ros_trajectory = trajectory_msgs.msg.JointTrajectory.Resolve(msg.ros_trajectory)
    }
    else {
      resolved.ros_trajectory = new trajectory_msgs.msg.JointTrajectory()
    }

    return resolved;
    }
};

module.exports = {
  Request: JointSpaceTrajPlanRequest,
  Response: JointSpaceTrajPlanResponse,
  md5sum() { return '5cd4107ee238f2568f311bbd0ae619db'; },
  datatype() { return 'manipulation/JointSpaceTrajPlan'; }
};
