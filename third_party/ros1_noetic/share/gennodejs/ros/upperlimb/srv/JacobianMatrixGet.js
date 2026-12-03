// Auto-generated. Do not edit!

// (in-package upperlimb.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class JacobianMatrixGetRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.arm_type = null;
    }
    else {
      if (initObj.hasOwnProperty('arm_type')) {
        this.arm_type = initObj.arm_type
      }
      else {
        this.arm_type = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type JacobianMatrixGetRequest
    // Serialize message field [arm_type]
    bufferOffset = _serializer.int8(obj.arm_type, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type JacobianMatrixGetRequest
    let len;
    let data = new JacobianMatrixGetRequest(null);
    // Deserialize message field [arm_type]
    data.arm_type = _deserializer.int8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 1;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/JacobianMatrixGetRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '14b7b73dd91f1a8565ae1f7e403e7da1';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    int8 arm_type                               # 需要获取雅可比矩阵的机器人身体部位。参考 ArmTypeEnum.msg，通常为左臂或右臂
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new JacobianMatrixGetRequest(null);
    if (msg.arm_type !== undefined) {
      resolved.arm_type = msg.arm_type;
    }
    else {
      resolved.arm_type = 0
    }

    return resolved;
    }
};

class JacobianMatrixGetResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
      this.jacobian_matrix = null;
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
      if (initObj.hasOwnProperty('jacobian_matrix')) {
        this.jacobian_matrix = initObj.jacobian_matrix
      }
      else {
        this.jacobian_matrix = new Array(2).fill(new std_msgs.msg.Float64MultiArray());
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type JacobianMatrixGetResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    // Check that the constant length array field [jacobian_matrix] has the right length
    if (obj.jacobian_matrix.length !== 2) {
      throw new Error('Unable to serialize array field jacobian_matrix - length must be 2')
    }
    // Serialize message field [jacobian_matrix]
    obj.jacobian_matrix.forEach((val) => {
      bufferOffset = std_msgs.msg.Float64MultiArray.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type JacobianMatrixGetResponse
    let len;
    let data = new JacobianMatrixGetResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [jacobian_matrix]
    len = 2;
    data.jacobian_matrix = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.jacobian_matrix[i] = std_msgs.msg.Float64MultiArray.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    object.jacobian_matrix.forEach((val) => {
      length += std_msgs.msg.Float64MultiArray.getMessageSize(val);
    });
    return length + 5;
  }

  static datatype() {
    // Returns string type for a service object
    return 'upperlimb/JacobianMatrixGetResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'b1e58c335f363528efefb54f9b0ee1c0';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool success
    string message
    std_msgs/Float64MultiArray[2] jacobian_matrix  # 指定身体部位对应的雅可比矩阵数据,0对应左臂, 1对应右臂
    
    
    ================================================================================
    MSG: std_msgs/Float64MultiArray
    # Please look at the MultiArrayLayout message definition for
    # documentation on all multiarrays.
    
    MultiArrayLayout  layout        # specification of data layout
    float64[]         data          # array of data
    
    
    ================================================================================
    MSG: std_msgs/MultiArrayLayout
    # The multiarray declares a generic multi-dimensional array of a
    # particular data type.  Dimensions are ordered from outer most
    # to inner most.
    
    MultiArrayDimension[] dim # Array of dimension properties
    uint32 data_offset        # padding elements at front of data
    
    # Accessors should ALWAYS be written in terms of dimension stride
    # and specified outer-most dimension first.
    # 
    # multiarray(i,j,k) = data[data_offset + dim_stride[1]*i + dim_stride[2]*j + k]
    #
    # A standard, 3-channel 640x480 image with interleaved color channels
    # would be specified as:
    #
    # dim[0].label  = "height"
    # dim[0].size   = 480
    # dim[0].stride = 3*640*480 = 921600  (note dim[0] stride is just size of image)
    # dim[1].label  = "width"
    # dim[1].size   = 640
    # dim[1].stride = 3*640 = 1920
    # dim[2].label  = "channel"
    # dim[2].size   = 3
    # dim[2].stride = 3
    #
    # multiarray(i,j,k) refers to the ith row, jth column, and kth channel.
    
    ================================================================================
    MSG: std_msgs/MultiArrayDimension
    string label   # label of given dimension
    uint32 size    # size of given dimension (in type units)
    uint32 stride  # stride of given dimension
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new JacobianMatrixGetResponse(null);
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

    if (msg.jacobian_matrix !== undefined) {
      resolved.jacobian_matrix = new Array(2)
      for (let i = 0; i < resolved.jacobian_matrix.length; ++i) {
        if (msg.jacobian_matrix.length > i) {
          resolved.jacobian_matrix[i] = std_msgs.msg.Float64MultiArray.Resolve(msg.jacobian_matrix[i]);
        }
        else {
          resolved.jacobian_matrix[i] = new std_msgs.msg.Float64MultiArray();
        }
      }
    }
    else {
      resolved.jacobian_matrix = new Array(2).fill(new std_msgs.msg.Float64MultiArray())
    }

    return resolved;
    }
};

module.exports = {
  Request: JacobianMatrixGetRequest,
  Response: JacobianMatrixGetResponse,
  md5sum() { return '151936197d1e69c9ac38b858781597a6'; },
  datatype() { return 'upperlimb/JacobianMatrixGet'; }
};
