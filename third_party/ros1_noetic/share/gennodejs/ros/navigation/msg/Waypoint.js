// Auto-generated. Do not edit!

// (in-package navigation.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let geometry_msgs = _finder('geometry_msgs');

//-----------------------------------------------------------

class Waypoint {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.pose = null;
      this.distance_tolerance = null;
      this.heading_tolerance = null;
    }
    else {
      if (initObj.hasOwnProperty('pose')) {
        this.pose = initObj.pose
      }
      else {
        this.pose = new geometry_msgs.msg.Pose();
      }
      if (initObj.hasOwnProperty('distance_tolerance')) {
        this.distance_tolerance = initObj.distance_tolerance
      }
      else {
        this.distance_tolerance = 0.0;
      }
      if (initObj.hasOwnProperty('heading_tolerance')) {
        this.heading_tolerance = initObj.heading_tolerance
      }
      else {
        this.heading_tolerance = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type Waypoint
    // Serialize message field [pose]
    bufferOffset = geometry_msgs.msg.Pose.serialize(obj.pose, buffer, bufferOffset);
    // Serialize message field [distance_tolerance]
    bufferOffset = _serializer.float64(obj.distance_tolerance, buffer, bufferOffset);
    // Serialize message field [heading_tolerance]
    bufferOffset = _serializer.float64(obj.heading_tolerance, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type Waypoint
    let len;
    let data = new Waypoint(null);
    // Deserialize message field [pose]
    data.pose = geometry_msgs.msg.Pose.deserialize(buffer, bufferOffset);
    // Deserialize message field [distance_tolerance]
    data.distance_tolerance = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [heading_tolerance]
    data.heading_tolerance = _deserializer.float64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 72;
  }

  static datatype() {
    // Returns string type for a message object
    return 'navigation/Waypoint';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '833646c3fc8e227d032bff321ec14ca9';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Waypoint.msg
    
    geometry_msgs/Pose pose       # 位姿
    float64 distance_tolerance    # 最大到达距离偏差(m)
    float64 heading_tolerance     # 最大到达偏航偏差(rad)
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
    const resolved = new Waypoint(null);
    if (msg.pose !== undefined) {
      resolved.pose = geometry_msgs.msg.Pose.Resolve(msg.pose)
    }
    else {
      resolved.pose = new geometry_msgs.msg.Pose()
    }

    if (msg.distance_tolerance !== undefined) {
      resolved.distance_tolerance = msg.distance_tolerance;
    }
    else {
      resolved.distance_tolerance = 0.0
    }

    if (msg.heading_tolerance !== undefined) {
      resolved.heading_tolerance = msg.heading_tolerance;
    }
    else {
      resolved.heading_tolerance = 0.0
    }

    return resolved;
    }
};

module.exports = Waypoint;
