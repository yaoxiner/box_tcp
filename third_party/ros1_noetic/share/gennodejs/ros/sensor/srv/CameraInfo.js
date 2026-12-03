// Auto-generated. Do not edit!

// (in-package sensor.srv)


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

class CameraInfoRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
    }
    else {
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type CameraInfoRequest
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type CameraInfoRequest
    let len;
    let data = new CameraInfoRequest(null);
    return data;
  }

  static getMessageSize(object) {
    return 0;
  }

  static datatype() {
    // Returns string type for a service object
    return 'sensor/CameraInfoRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'd41d8cd98f00b204e9800998ecf8427e';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Request
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new CameraInfoRequest(null);
    return resolved;
    }
};

class CameraInfoResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
      this.camera_name = null;
      this.height = null;
      this.width = null;
      this.distortion_model = null;
      this.D = null;
      this.K = null;
      this.T_cam_body = null;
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
      if (initObj.hasOwnProperty('camera_name')) {
        this.camera_name = initObj.camera_name
      }
      else {
        this.camera_name = '';
      }
      if (initObj.hasOwnProperty('height')) {
        this.height = initObj.height
      }
      else {
        this.height = 0;
      }
      if (initObj.hasOwnProperty('width')) {
        this.width = initObj.width
      }
      else {
        this.width = 0;
      }
      if (initObj.hasOwnProperty('distortion_model')) {
        this.distortion_model = initObj.distortion_model
      }
      else {
        this.distortion_model = '';
      }
      if (initObj.hasOwnProperty('D')) {
        this.D = initObj.D
      }
      else {
        this.D = [];
      }
      if (initObj.hasOwnProperty('K')) {
        this.K = initObj.K
      }
      else {
        this.K = new Array(9).fill(0);
      }
      if (initObj.hasOwnProperty('T_cam_body')) {
        this.T_cam_body = initObj.T_cam_body
      }
      else {
        this.T_cam_body = new geometry_msgs.msg.Transform();
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type CameraInfoResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    // Serialize message field [camera_name]
    bufferOffset = _serializer.string(obj.camera_name, buffer, bufferOffset);
    // Serialize message field [height]
    bufferOffset = _serializer.uint32(obj.height, buffer, bufferOffset);
    // Serialize message field [width]
    bufferOffset = _serializer.uint32(obj.width, buffer, bufferOffset);
    // Serialize message field [distortion_model]
    bufferOffset = _serializer.string(obj.distortion_model, buffer, bufferOffset);
    // Serialize message field [D]
    bufferOffset = _arraySerializer.float64(obj.D, buffer, bufferOffset, null);
    // Check that the constant length array field [K] has the right length
    if (obj.K.length !== 9) {
      throw new Error('Unable to serialize array field K - length must be 9')
    }
    // Serialize message field [K]
    bufferOffset = _arraySerializer.float64(obj.K, buffer, bufferOffset, 9);
    // Serialize message field [T_cam_body]
    bufferOffset = geometry_msgs.msg.Transform.serialize(obj.T_cam_body, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type CameraInfoResponse
    let len;
    let data = new CameraInfoResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [camera_name]
    data.camera_name = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [height]
    data.height = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [width]
    data.width = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [distortion_model]
    data.distortion_model = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [D]
    data.D = _arrayDeserializer.float64(buffer, bufferOffset, null)
    // Deserialize message field [K]
    data.K = _arrayDeserializer.float64(buffer, bufferOffset, 9)
    // Deserialize message field [T_cam_body]
    data.T_cam_body = geometry_msgs.msg.Transform.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    length += _getByteLength(object.camera_name);
    length += _getByteLength(object.distortion_model);
    length += 8 * object.D.length;
    return length + 153;
  }

  static datatype() {
    // Returns string type for a service object
    return 'sensor/CameraInfoResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '0f2a9246811145d0564149ffa158c040';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Response
    bool success   # 是否成功
    string message # 返回消息
    string camera_name  # 相机名称/ID, ["CAM_A", "CAM_B", "CAM_C", "CAM_D"]
    uint32 height  # 图像分辨率
    uint32 width   # 图像分辨率
    string distortion_model  # 失真模型, e.g., "plumb_bob", "radtan"
    float64[] D  # 失真系数 D (k1, k2, p1, p2, k3, ...)
    # [fx, 0,  cx]
    # [0,  fy, cy]
    # [0,  0,  1 ]
    float64[9] K  # 内参矩阵 K (3x3), 以行主序展开为9个元素的数组
    geometry_msgs/Transform T_cam_body  # 外参: 相机在机器人本体坐标系下的位姿 (T_cam_body: Transform from body frame to camera frame)
    
    ================================================================================
    MSG: geometry_msgs/Transform
    # This represents the transform between two coordinate frames in free space.
    
    Vector3 translation
    Quaternion rotation
    
    ================================================================================
    MSG: geometry_msgs/Vector3
    # This represents a vector in free space. 
    # It is only meant to represent a direction. Therefore, it does not
    # make sense to apply a translation to it (e.g., when applying a 
    # generic rigid transformation to a Vector3, tf2 will only apply the
    # rotation). If you want your data to be translatable too, use the
    # geometry_msgs/Point message instead.
    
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
    const resolved = new CameraInfoResponse(null);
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

    if (msg.camera_name !== undefined) {
      resolved.camera_name = msg.camera_name;
    }
    else {
      resolved.camera_name = ''
    }

    if (msg.height !== undefined) {
      resolved.height = msg.height;
    }
    else {
      resolved.height = 0
    }

    if (msg.width !== undefined) {
      resolved.width = msg.width;
    }
    else {
      resolved.width = 0
    }

    if (msg.distortion_model !== undefined) {
      resolved.distortion_model = msg.distortion_model;
    }
    else {
      resolved.distortion_model = ''
    }

    if (msg.D !== undefined) {
      resolved.D = msg.D;
    }
    else {
      resolved.D = []
    }

    if (msg.K !== undefined) {
      resolved.K = msg.K;
    }
    else {
      resolved.K = new Array(9).fill(0)
    }

    if (msg.T_cam_body !== undefined) {
      resolved.T_cam_body = geometry_msgs.msg.Transform.Resolve(msg.T_cam_body)
    }
    else {
      resolved.T_cam_body = new geometry_msgs.msg.Transform()
    }

    return resolved;
    }
};

module.exports = {
  Request: CameraInfoRequest,
  Response: CameraInfoResponse,
  md5sum() { return '0f2a9246811145d0564149ffa158c040'; },
  datatype() { return 'sensor/CameraInfo'; }
};
