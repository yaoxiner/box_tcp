// Auto-generated. Do not edit!

// (in-package manipulation.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let DetItem = require('../msg/DetItem.js');
let sensor_msgs = _finder('sensor_msgs');

//-----------------------------------------------------------

let ObjPose = require('../msg/ObjPose.js');

//-----------------------------------------------------------

class PoseEstRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.color_image = null;
      this.depth_image = null;
      this.items = null;
    }
    else {
      if (initObj.hasOwnProperty('color_image')) {
        this.color_image = initObj.color_image
      }
      else {
        this.color_image = new sensor_msgs.msg.Image();
      }
      if (initObj.hasOwnProperty('depth_image')) {
        this.depth_image = initObj.depth_image
      }
      else {
        this.depth_image = new sensor_msgs.msg.Image();
      }
      if (initObj.hasOwnProperty('items')) {
        this.items = initObj.items
      }
      else {
        this.items = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type PoseEstRequest
    // Serialize message field [color_image]
    bufferOffset = sensor_msgs.msg.Image.serialize(obj.color_image, buffer, bufferOffset);
    // Serialize message field [depth_image]
    bufferOffset = sensor_msgs.msg.Image.serialize(obj.depth_image, buffer, bufferOffset);
    // Serialize message field [items]
    // Serialize the length for message field [items]
    bufferOffset = _serializer.uint32(obj.items.length, buffer, bufferOffset);
    obj.items.forEach((val) => {
      bufferOffset = DetItem.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type PoseEstRequest
    let len;
    let data = new PoseEstRequest(null);
    // Deserialize message field [color_image]
    data.color_image = sensor_msgs.msg.Image.deserialize(buffer, bufferOffset);
    // Deserialize message field [depth_image]
    data.depth_image = sensor_msgs.msg.Image.deserialize(buffer, bufferOffset);
    // Deserialize message field [items]
    // Deserialize array length for message field [items]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.items = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.items[i] = DetItem.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += sensor_msgs.msg.Image.getMessageSize(object.color_image);
    length += sensor_msgs.msg.Image.getMessageSize(object.depth_image);
    object.items.forEach((val) => {
      length += DetItem.getMessageSize(val);
    });
    return length + 4;
  }

  static datatype() {
    // Returns string type for a service object
    return 'manipulation/PoseEstRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'ad0ecb4c1e56579d0c1d7192784246fd';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Request
    sensor_msgs/Image color_image   # 场景彩色图像
    sensor_msgs/Image depth_image   # 场景深度图像
    manipulation/DetItem[] items    # 分割消息，每个项目包括标签、置信度、边界框和掩码
    
    ================================================================================
    MSG: sensor_msgs/Image
    # This message contains an uncompressed image
    # (0, 0) is at top-left corner of image
    #
    
    Header header        # Header timestamp should be acquisition time of image
                         # Header frame_id should be optical frame of camera
                         # origin of frame should be optical center of camera
                         # +x should point to the right in the image
                         # +y should point down in the image
                         # +z should point into to plane of the image
                         # If the frame_id here and the frame_id of the CameraInfo
                         # message associated with the image conflict
                         # the behavior is undefined
    
    uint32 height         # image height, that is, number of rows
    uint32 width          # image width, that is, number of columns
    
    # The legal values for encoding are in file src/image_encodings.cpp
    # If you want to standardize a new string format, join
    # ros-users@lists.sourceforge.net and send an email proposing a new encoding.
    
    string encoding       # Encoding of pixels -- channel meaning, ordering, size
                          # taken from the list of strings in include/sensor_msgs/image_encodings.h
    
    uint8 is_bigendian    # is this data bigendian?
    uint32 step           # Full row length in bytes
    uint8[] data          # actual matrix data, size is (step * rows)
    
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
    MSG: manipulation/DetItem
    # ros message for one detect result
    
    string label   # 搜索到的物品名称
    float32 confidence   # 检测置信度
    int16[4] bbox   # 检测边界框, [x1, y1, x2, y2]
    sensor_msgs/Image mask   # 掩码图像
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new PoseEstRequest(null);
    if (msg.color_image !== undefined) {
      resolved.color_image = sensor_msgs.msg.Image.Resolve(msg.color_image)
    }
    else {
      resolved.color_image = new sensor_msgs.msg.Image()
    }

    if (msg.depth_image !== undefined) {
      resolved.depth_image = sensor_msgs.msg.Image.Resolve(msg.depth_image)
    }
    else {
      resolved.depth_image = new sensor_msgs.msg.Image()
    }

    if (msg.items !== undefined) {
      resolved.items = new Array(msg.items.length);
      for (let i = 0; i < resolved.items.length; ++i) {
        resolved.items[i] = DetItem.Resolve(msg.items[i]);
      }
    }
    else {
      resolved.items = []
    }

    return resolved;
    }
};

class PoseEstResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
      this.obj_poses = null;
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
      if (initObj.hasOwnProperty('obj_poses')) {
        this.obj_poses = initObj.obj_poses
      }
      else {
        this.obj_poses = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type PoseEstResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    // Serialize message field [obj_poses]
    // Serialize the length for message field [obj_poses]
    bufferOffset = _serializer.uint32(obj.obj_poses.length, buffer, bufferOffset);
    obj.obj_poses.forEach((val) => {
      bufferOffset = ObjPose.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type PoseEstResponse
    let len;
    let data = new PoseEstResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [obj_poses]
    // Deserialize array length for message field [obj_poses]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.obj_poses = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.obj_poses[i] = ObjPose.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    object.obj_poses.forEach((val) => {
      length += ObjPose.getMessageSize(val);
    });
    return length + 9;
  }

  static datatype() {
    // Returns string type for a service object
    return 'manipulation/PoseEstResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '3a98b7517f054cbaa866467e530738ba';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Response
    bool success  # 是否成功
    string message  # 反馈信息
    manipulation/ObjPose[] obj_poses   # 估计的物体位姿列表，包括物体标签和估计的位姿
    
    
    ================================================================================
    MSG: manipulation/ObjPose
    # ros message for object pose 
    
    string label  # 物品名称
    geometry_msgs/Pose pose  # 物体位姿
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
    const resolved = new PoseEstResponse(null);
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

    if (msg.obj_poses !== undefined) {
      resolved.obj_poses = new Array(msg.obj_poses.length);
      for (let i = 0; i < resolved.obj_poses.length; ++i) {
        resolved.obj_poses[i] = ObjPose.Resolve(msg.obj_poses[i]);
      }
    }
    else {
      resolved.obj_poses = []
    }

    return resolved;
    }
};

module.exports = {
  Request: PoseEstRequest,
  Response: PoseEstResponse,
  md5sum() { return '9a62e23425a1f609ed893e77c4b8313b'; },
  datatype() { return 'manipulation/PoseEst'; }
};
