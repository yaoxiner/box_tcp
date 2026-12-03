; Auto-generated. Do not edit!


(cl:in-package zj_robot-msg)


;//! \htmlinclude Errors.msg.html

(cl:defclass <Errors> (roslisp-msg-protocol:ros-message)
  ((over_temp
    :reader over_temp
    :initarg :over_temp
    :type cl:boolean
    :initform cl:nil)
   (over_cpu
    :reader over_cpu
    :initarg :over_cpu
    :type cl:boolean
    :initform cl:nil)
   (over_mem
    :reader over_mem
    :initarg :over_mem
    :type cl:boolean
    :initform cl:nil)
   (over_disk
    :reader over_disk
    :initarg :over_disk
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass Errors (<Errors>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Errors>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Errors)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name zj_robot-msg:<Errors> is deprecated: use zj_robot-msg:Errors instead.")))

(cl:ensure-generic-function 'over_temp-val :lambda-list '(m))
(cl:defmethod over_temp-val ((m <Errors>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:over_temp-val is deprecated.  Use zj_robot-msg:over_temp instead.")
  (over_temp m))

(cl:ensure-generic-function 'over_cpu-val :lambda-list '(m))
(cl:defmethod over_cpu-val ((m <Errors>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:over_cpu-val is deprecated.  Use zj_robot-msg:over_cpu instead.")
  (over_cpu m))

(cl:ensure-generic-function 'over_mem-val :lambda-list '(m))
(cl:defmethod over_mem-val ((m <Errors>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:over_mem-val is deprecated.  Use zj_robot-msg:over_mem instead.")
  (over_mem m))

(cl:ensure-generic-function 'over_disk-val :lambda-list '(m))
(cl:defmethod over_disk-val ((m <Errors>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:over_disk-val is deprecated.  Use zj_robot-msg:over_disk instead.")
  (over_disk m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Errors>) ostream)
  "Serializes a message object of type '<Errors>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'over_temp) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'over_cpu) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'over_mem) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'over_disk) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Errors>) istream)
  "Deserializes a message object of type '<Errors>"
    (cl:setf (cl:slot-value msg 'over_temp) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'over_cpu) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'over_mem) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'over_disk) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Errors>)))
  "Returns string type for a message object of type '<Errors>"
  "zj_robot/Errors")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Errors)))
  "Returns string type for a message object of type 'Errors"
  "zj_robot/Errors")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Errors>)))
  "Returns md5sum for a message object of type '<Errors>"
  "d419079b819d74930dcf9ff03c0e6513")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Errors)))
  "Returns md5sum for a message object of type 'Errors"
  "d419079b819d74930dcf9ff03c0e6513")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Errors>)))
  "Returns full string definition for message of type '<Errors>"
  (cl:format cl:nil "bool over_temp~%bool over_cpu~%bool over_mem~%bool over_disk~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Errors)))
  "Returns full string definition for message of type 'Errors"
  (cl:format cl:nil "bool over_temp~%bool over_cpu~%bool over_mem~%bool over_disk~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Errors>))
  (cl:+ 0
     1
     1
     1
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Errors>))
  "Converts a ROS message object to a list"
  (cl:list 'Errors
    (cl:cons ':over_temp (over_temp msg))
    (cl:cons ':over_cpu (over_cpu msg))
    (cl:cons ':over_mem (over_mem msg))
    (cl:cons ':over_disk (over_disk msg))
))
