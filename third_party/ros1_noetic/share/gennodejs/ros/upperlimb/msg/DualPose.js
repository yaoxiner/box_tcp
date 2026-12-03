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

//-----------------------------------------------------------

class DualPose {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.left_arm_pose = null;
      this.right_arm_pose = null;
    }
    else {
      if (initObj.hasOwnProperty('left_arm_pose')) {
        this.left_arm_pose = initObj.left_arm_pose
      }
      else {
        this.left_arm_pose = new geometry_msgs.msg.Pose();
      }
      if (initObj.hasOwnProperty('right_arm_pose')) {
        this.right_arm_pose = initObj.right_arm_pose
      }
      else {
        this.right_arm_pose = new geometry_msgs.msg.Pose();
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type DualPose
    // Serialize message field [left_arm_pose]
    bufferOffset = geometry_msgs.msg.Pose.serialize(obj.left_arm_pose, buffer, bufferOffset);
    // Serialize message field [right_arm_pose]
    bufferOffset = geometry_msgs.msg.Pose.serialize(obj.right_arm_pose, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type DualPose
    let len;
    let data = new DualPose(null);
    // Deserialize message field [left_arm_pose]
    data.left_arm_pose = geometry_msgs.msg.Pose.deserialize(buffer, bufferOffset);
    // Deserialize message field [right_arm_pose]
    data.right_arm_pose = geometry_msgs.msg.Pose.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 112;
  }

  static datatype() {
    // Returns string type for a message object
    return 'upperlimb/DualPose';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'ba481e92093bce0dede07342f6f67adb';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    geometry_msgs/Pose left_arm_pose        # 左臂数据      xyz 单位:m
    geometry_msgs/Pose right_arm_pose       # 右臂数据      xyz 单位:m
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
    const resolved = new DualPose(null);
    if (msg.left_arm_pose !== undefined) {
      resolved.left_arm_pose = geometry_msgs.msg.Pose.Resolve(msg.left_arm_pose)
    }
    else {
      resolved.left_arm_pose = new geometry_msgs.msg.Pose()
    }

    if (msg.right_arm_pose !== undefined) {
      resolved.right_arm_pose = geometry_msgs.msg.Pose.Resolve(msg.right_arm_pose)
    }
    else {
      resolved.right_arm_pose = new geometry_msgs.msg.Pose()
    }

    return resolved;
    }
};

module.exports = DualPose;
