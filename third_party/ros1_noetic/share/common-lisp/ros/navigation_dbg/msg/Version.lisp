; Auto-generated. Do not edit!


(cl:in-package navigation_dbg-msg)


;//! \htmlinclude Version.msg.html

(cl:defclass <Version> (roslisp-msg-protocol:ros-message)
  ((version
    :reader version
    :initarg :version
    :type cl:string
    :initform "")
   (branch
    :reader branch
    :initarg :branch
    :type cl:string
    :initform "")
   (commit
    :reader commit
    :initarg :commit
    :type cl:string
    :initform "")
   (build_time
    :reader build_time
    :initarg :build_time
    :type cl:string
    :initform ""))
)

(cl:defclass Version (<Version>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Version>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Version)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name navigation_dbg-msg:<Version> is deprecated: use navigation_dbg-msg:Version instead.")))

(cl:ensure-generic-function 'version-val :lambda-list '(m))
(cl:defmethod version-val ((m <Version>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:version-val is deprecated.  Use navigation_dbg-msg:version instead.")
  (version m))

(cl:ensure-generic-function 'branch-val :lambda-list '(m))
(cl:defmethod branch-val ((m <Version>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:branch-val is deprecated.  Use navigation_dbg-msg:branch instead.")
  (branch m))

(cl:ensure-generic-function 'commit-val :lambda-list '(m))
(cl:defmethod commit-val ((m <Version>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:commit-val is deprecated.  Use navigation_dbg-msg:commit instead.")
  (commit m))

(cl:ensure-generic-function 'build_time-val :lambda-list '(m))
(cl:defmethod build_time-val ((m <Version>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:build_time-val is deprecated.  Use navigation_dbg-msg:build_time instead.")
  (build_time m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Version>) ostream)
  "Serializes a message object of type '<Version>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'version))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'version))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'branch))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'branch))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'commit))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'commit))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'build_time))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'build_time))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Version>) istream)
  "Deserializes a message object of type '<Version>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'version) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'version) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'branch) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'branch) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'commit) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'commit) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'build_time) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'build_time) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Version>)))
  "Returns string type for a message object of type '<Version>"
  "navigation_dbg/Version")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Version)))
  "Returns string type for a message object of type 'Version"
  "navigation_dbg/Version")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Version>)))
  "Returns md5sum for a message object of type '<Version>"
  "66fc96f563678bbc551a5f0d05163bbf")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Version)))
  "Returns md5sum for a message object of type 'Version"
  "66fc96f563678bbc551a5f0d05163bbf")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Version>)))
  "Returns full string definition for message of type '<Version>"
  (cl:format cl:nil "# Version.msg~%~%string version~%string branch~%string commit~%string build_time~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Version)))
  "Returns full string definition for message of type 'Version"
  (cl:format cl:nil "# Version.msg~%~%string version~%string branch~%string commit~%string build_time~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Version>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'version))
     4 (cl:length (cl:slot-value msg 'branch))
     4 (cl:length (cl:slot-value msg 'commit))
     4 (cl:length (cl:slot-value msg 'build_time))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Version>))
  "Converts a ROS message object to a list"
  (cl:list 'Version
    (cl:cons ':version (version msg))
    (cl:cons ':branch (branch msg))
    (cl:cons ':commit (commit msg))
    (cl:cons ':build_time (build_time msg))
))
