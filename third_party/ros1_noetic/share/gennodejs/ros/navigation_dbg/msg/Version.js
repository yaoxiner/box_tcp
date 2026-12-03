// Auto-generated. Do not edit!

// (in-package navigation_dbg.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class Version {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.version = null;
      this.branch = null;
      this.commit = null;
      this.build_time = null;
    }
    else {
      if (initObj.hasOwnProperty('version')) {
        this.version = initObj.version
      }
      else {
        this.version = '';
      }
      if (initObj.hasOwnProperty('branch')) {
        this.branch = initObj.branch
      }
      else {
        this.branch = '';
      }
      if (initObj.hasOwnProperty('commit')) {
        this.commit = initObj.commit
      }
      else {
        this.commit = '';
      }
      if (initObj.hasOwnProperty('build_time')) {
        this.build_time = initObj.build_time
      }
      else {
        this.build_time = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type Version
    // Serialize message field [version]
    bufferOffset = _serializer.string(obj.version, buffer, bufferOffset);
    // Serialize message field [branch]
    bufferOffset = _serializer.string(obj.branch, buffer, bufferOffset);
    // Serialize message field [commit]
    bufferOffset = _serializer.string(obj.commit, buffer, bufferOffset);
    // Serialize message field [build_time]
    bufferOffset = _serializer.string(obj.build_time, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type Version
    let len;
    let data = new Version(null);
    // Deserialize message field [version]
    data.version = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [branch]
    data.branch = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [commit]
    data.commit = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [build_time]
    data.build_time = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.version);
    length += _getByteLength(object.branch);
    length += _getByteLength(object.commit);
    length += _getByteLength(object.build_time);
    return length + 16;
  }

  static datatype() {
    // Returns string type for a message object
    return 'navigation_dbg/Version';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '66fc96f563678bbc551a5f0d05163bbf';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Version.msg
    
    string version
    string branch
    string commit
    string build_time
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new Version(null);
    if (msg.version !== undefined) {
      resolved.version = msg.version;
    }
    else {
      resolved.version = ''
    }

    if (msg.branch !== undefined) {
      resolved.branch = msg.branch;
    }
    else {
      resolved.branch = ''
    }

    if (msg.commit !== undefined) {
      resolved.commit = msg.commit;
    }
    else {
      resolved.commit = ''
    }

    if (msg.build_time !== undefined) {
      resolved.build_time = msg.build_time;
    }
    else {
      resolved.build_time = ''
    }

    return resolved;
    }
};

module.exports = Version;
