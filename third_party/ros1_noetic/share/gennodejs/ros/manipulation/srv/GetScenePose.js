// Auto-generated. Do not edit!

// (in-package manipulation.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

let geometry_msgs = _finder('geometry_msgs');

//-----------------------------------------------------------

class GetScenePoseRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.scene_id = null;
    }
    else {
      if (initObj.hasOwnProperty('scene_id')) {
        this.scene_id = initObj.scene_id
      }
      else {
        this.scene_id = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type GetScenePoseRequest
    // Serialize message field [scene_id]
    bufferOffset = _serializer.int16(obj.scene_id, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type GetScenePoseRequest
    let len;
    let data = new GetScenePoseRequest(null);
    // Deserialize message field [scene_id]
    data.scene_id = _deserializer.int16(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 2;
  }

  static datatype() {
    // Returns string type for a service object
    return 'manipulation/GetScenePoseRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '702c83033094346a5d70703db67f910a';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Request
    int16 scene_id  # 场景ID
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new GetScenePoseRequest(null);
    if (msg.scene_id !== undefined) {
      resolved.scene_id = msg.scene_id;
    }
    else {
      resolved.scene_id = 0
    }

    return resolved;
    }
};

class GetScenePoseResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
      this.which_scene = null;
      this.scene_poses = null;
    }
    else {
      if (initObj.hasOwnProperty('success')) {
        this.success = initObj.success
      }
      else {
        this.success = [];
      }
      if (initObj.hasOwnProperty('message')) {
        this.message = initObj.message
      }
      else {
        this.message = '';
      }
      if (initObj.hasOwnProperty('which_scene')) {
        this.which_scene = initObj.which_scene
      }
      else {
        this.which_scene = '';
      }
      if (initObj.hasOwnProperty('scene_poses')) {
        this.scene_poses = initObj.scene_poses
      }
      else {
        this.scene_poses = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type GetScenePoseResponse
    // Serialize message field [success]
    bufferOffset = _arraySerializer.bool(obj.success, buffer, bufferOffset, null);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    // Serialize message field [which_scene]
    bufferOffset = _serializer.string(obj.which_scene, buffer, bufferOffset);
    // Serialize message field [scene_poses]
    // Serialize the length for message field [scene_poses]
    bufferOffset = _serializer.uint32(obj.scene_poses.length, buffer, bufferOffset);
    obj.scene_poses.forEach((val) => {
      bufferOffset = geometry_msgs.msg.Pose.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type GetScenePoseResponse
    let len;
    let data = new GetScenePoseResponse(null);
    // Deserialize message field [success]
    data.success = _arrayDeserializer.bool(buffer, bufferOffset, null)
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [which_scene]
    data.which_scene = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [scene_poses]
    // Deserialize array length for message field [scene_poses]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.scene_poses = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.scene_poses[i] = geometry_msgs.msg.Pose.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += object.success.length;
    length += _getByteLength(object.message);
    length += _getByteLength(object.which_scene);
    length += 56 * object.scene_poses.length;
    return length + 16;
  }

  static datatype() {
    // Returns string type for a service object
    return 'manipulation/GetScenePoseResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '2eda0f367d542dc6317164259f4a794f';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Response
    bool[] success  # 是否成功
    string message  # 反馈信息
    string which_scene  # 场景名称
    geometry_msgs/Pose[] scene_poses  # 场景位姿
    
    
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
    const resolved = new GetScenePoseResponse(null);
    if (msg.success !== undefined) {
      resolved.success = msg.success;
    }
    else {
      resolved.success = []
    }

    if (msg.message !== undefined) {
      resolved.message = msg.message;
    }
    else {
      resolved.message = ''
    }

    if (msg.which_scene !== undefined) {
      resolved.which_scene = msg.which_scene;
    }
    else {
      resolved.which_scene = ''
    }

    if (msg.scene_poses !== undefined) {
      resolved.scene_poses = new Array(msg.scene_poses.length);
      for (let i = 0; i < resolved.scene_poses.length; ++i) {
        resolved.scene_poses[i] = geometry_msgs.msg.Pose.Resolve(msg.scene_poses[i]);
      }
    }
    else {
      resolved.scene_poses = []
    }

    return resolved;
    }
};

module.exports = {
  Request: GetScenePoseRequest,
  Response: GetScenePoseResponse,
  md5sum() { return 'aee211f28cd13321c7ad1ed9423cc369'; },
  datatype() { return 'manipulation/GetScenePose'; }
};
