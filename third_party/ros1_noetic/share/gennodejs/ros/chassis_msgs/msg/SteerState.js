// Auto-generated. Do not edit!

// (in-package chassis_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class SteerState {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.wheel_id = null;
      this.steering_angle = null;
      this.travel_speed = null;
    }
    else {
      if (initObj.hasOwnProperty('wheel_id')) {
        this.wheel_id = initObj.wheel_id
      }
      else {
        this.wheel_id = '';
      }
      if (initObj.hasOwnProperty('steering_angle')) {
        this.steering_angle = initObj.steering_angle
      }
      else {
        this.steering_angle = 0.0;
      }
      if (initObj.hasOwnProperty('travel_speed')) {
        this.travel_speed = initObj.travel_speed
      }
      else {
        this.travel_speed = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type SteerState
    // Serialize message field [wheel_id]
    bufferOffset = _serializer.string(obj.wheel_id, buffer, bufferOffset);
    // Serialize message field [steering_angle]
    bufferOffset = _serializer.float64(obj.steering_angle, buffer, bufferOffset);
    // Serialize message field [travel_speed]
    bufferOffset = _serializer.float64(obj.travel_speed, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type SteerState
    let len;
    let data = new SteerState(null);
    // Deserialize message field [wheel_id]
    data.wheel_id = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [steering_angle]
    data.steering_angle = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [travel_speed]
    data.travel_speed = _deserializer.float64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.wheel_id);
    return length + 20;
  }

  static datatype() {
    // Returns string type for a message object
    return 'chassis_msgs/SteerState';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'c04ba3f657a26a50f40252db8bea28b1';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # WheelStatus.msg
    string wheel_id        # 车轮ID（如"front"/"rear_left"）
    float64 steering_angle   # 转向角（rad）
    float64 travel_speed     # 行驶速度（m/s）
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new SteerState(null);
    if (msg.wheel_id !== undefined) {
      resolved.wheel_id = msg.wheel_id;
    }
    else {
      resolved.wheel_id = ''
    }

    if (msg.steering_angle !== undefined) {
      resolved.steering_angle = msg.steering_angle;
    }
    else {
      resolved.steering_angle = 0.0
    }

    if (msg.travel_speed !== undefined) {
      resolved.travel_speed = msg.travel_speed;
    }
    else {
      resolved.travel_speed = 0.0
    }

    return resolved;
    }
};

module.exports = SteerState;
