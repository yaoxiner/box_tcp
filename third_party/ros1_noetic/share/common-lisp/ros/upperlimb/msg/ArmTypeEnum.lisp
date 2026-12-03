; Auto-generated. Do not edit!


(cl:in-package upperlimb-msg)


;//! \htmlinclude ArmTypeEnum.msg.html

(cl:defclass <ArmTypeEnum> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass ArmTypeEnum (<ArmTypeEnum>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ArmTypeEnum>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ArmTypeEnum)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-msg:<ArmTypeEnum> is deprecated: use upperlimb-msg:ArmTypeEnum instead.")))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<ArmTypeEnum>)))
    "Constants for message type '<ArmTypeEnum>"
  '((:LEFT_ARM . 1)
    (:RIGHT_ARM . 2)
    (:NECK . 4)
    (:WAIST . 8)
    (:LIFT . 16))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'ArmTypeEnum)))
    "Constants for message type 'ArmTypeEnum"
  '((:LEFT_ARM . 1)
    (:RIGHT_ARM . 2)
    (:NECK . 4)
    (:WAIST . 8)
    (:LIFT . 16))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ArmTypeEnum>) ostream)
  "Serializes a message object of type '<ArmTypeEnum>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ArmTypeEnum>) istream)
  "Deserializes a message object of type '<ArmTypeEnum>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ArmTypeEnum>)))
  "Returns string type for a message object of type '<ArmTypeEnum>"
  "upperlimb/ArmTypeEnum")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ArmTypeEnum)))
  "Returns string type for a message object of type 'ArmTypeEnum"
  "upperlimb/ArmTypeEnum")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ArmTypeEnum>)))
  "Returns md5sum for a message object of type '<ArmTypeEnum>"
  "169f1e48625e550472ce4dbff116864f")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ArmTypeEnum)))
  "Returns md5sum for a message object of type 'ArmTypeEnum"
  "169f1e48625e550472ce4dbff116864f")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ArmTypeEnum>)))
  "Returns full string definition for message of type '<ArmTypeEnum>"
  (cl:format cl:nil "byte LEFT_ARM  = 1          # 左臂ID~%byte RIGHT_ARM = 2          # 右臂ID~%byte NECK      = 4          # 颈部ID~%byte WAIST     = 8          # 腰部ID~%byte LIFT      = 16         # 升降ID~%~%~%#* armtype可以进行叠加使用，如：~%#* LEFT_ARM + RIGHT_ARM + WAIST~%#* LEFT_ARM | RIGHT_ARM | WAIST~%~%#* 当进行叠加使用的时候,对应的数据长度也响应调整~%#* 不同ArmType对应的数据长度见下表~%#* 当指定机型ArmType的数据长度为0时,说明该ID对该机型不可用~%~%#* 当使用对应ArmType进行控制,即使只控制该ID中的个别关节,那么剩下的数据长度也需要补全长度,如:~%#* 当只控制U1型号左臂的第一个关节时,实际传入的数据为7个,剩余的6个关节数据需要根据实际情况进行填充,~%#* 不同的时间周期中,第一个关节数据变化,其他的6个关节数据保持不变~%~%~%#* robot model - arm type joint data length~%#* ------------------------------------------------~%#* | ID | ArmType   | WA1 | U1 | I2 | WA2 |~%#* ------------------------------------------------~%#* | 1  | LEFT_ARM  |  7  | 7  | 7  |  8  |~%#* | 2  | RIGHT_ARM |  7  | 7  | 7  |  8  |~%#* | 4  | NECK      |  2  | 2  | 2  |  2  |~%#* | 8  | WAIST     |  2  | 1  | 2  |  4  |~%#* | 16 | LIFT      |  1  | 0  | 0  |  0  |~%#* ------------------------------------------------~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ArmTypeEnum)))
  "Returns full string definition for message of type 'ArmTypeEnum"
  (cl:format cl:nil "byte LEFT_ARM  = 1          # 左臂ID~%byte RIGHT_ARM = 2          # 右臂ID~%byte NECK      = 4          # 颈部ID~%byte WAIST     = 8          # 腰部ID~%byte LIFT      = 16         # 升降ID~%~%~%#* armtype可以进行叠加使用，如：~%#* LEFT_ARM + RIGHT_ARM + WAIST~%#* LEFT_ARM | RIGHT_ARM | WAIST~%~%#* 当进行叠加使用的时候,对应的数据长度也响应调整~%#* 不同ArmType对应的数据长度见下表~%#* 当指定机型ArmType的数据长度为0时,说明该ID对该机型不可用~%~%#* 当使用对应ArmType进行控制,即使只控制该ID中的个别关节,那么剩下的数据长度也需要补全长度,如:~%#* 当只控制U1型号左臂的第一个关节时,实际传入的数据为7个,剩余的6个关节数据需要根据实际情况进行填充,~%#* 不同的时间周期中,第一个关节数据变化,其他的6个关节数据保持不变~%~%~%#* robot model - arm type joint data length~%#* ------------------------------------------------~%#* | ID | ArmType   | WA1 | U1 | I2 | WA2 |~%#* ------------------------------------------------~%#* | 1  | LEFT_ARM  |  7  | 7  | 7  |  8  |~%#* | 2  | RIGHT_ARM |  7  | 7  | 7  |  8  |~%#* | 4  | NECK      |  2  | 2  | 2  |  2  |~%#* | 8  | WAIST     |  2  | 1  | 2  |  4  |~%#* | 16 | LIFT      |  1  | 0  | 0  |  0  |~%#* ------------------------------------------------~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ArmTypeEnum>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ArmTypeEnum>))
  "Converts a ROS message object to a list"
  (cl:list 'ArmTypeEnum
))
