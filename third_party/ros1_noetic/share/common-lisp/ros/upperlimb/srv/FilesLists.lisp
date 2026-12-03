; Auto-generated. Do not edit!


(cl:in-package upperlimb-srv)


;//! \htmlinclude FilesLists-request.msg.html

(cl:defclass <FilesLists-request> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass FilesLists-request (<FilesLists-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <FilesLists-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'FilesLists-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<FilesLists-request> is deprecated: use upperlimb-srv:FilesLists-request instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <FilesLists-request>) ostream)
  "Serializes a message object of type '<FilesLists-request>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <FilesLists-request>) istream)
  "Deserializes a message object of type '<FilesLists-request>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<FilesLists-request>)))
  "Returns string type for a service object of type '<FilesLists-request>"
  "upperlimb/FilesListsRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'FilesLists-request)))
  "Returns string type for a service object of type 'FilesLists-request"
  "upperlimb/FilesListsRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<FilesLists-request>)))
  "Returns md5sum for a message object of type '<FilesLists-request>"
  "7239bbb06702c2149bb47439dbd32802")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'FilesLists-request)))
  "Returns md5sum for a message object of type 'FilesLists-request"
  "7239bbb06702c2149bb47439dbd32802")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<FilesLists-request>)))
  "Returns full string definition for message of type '<FilesLists-request>"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'FilesLists-request)))
  "Returns full string definition for message of type 'FilesLists-request"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <FilesLists-request>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <FilesLists-request>))
  "Converts a ROS message object to a list"
  (cl:list 'FilesLists-request
))
;//! \htmlinclude FilesLists-response.msg.html

(cl:defclass <FilesLists-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform "")
   (files
    :reader files
    :initarg :files
    :type (cl:vector cl:string)
   :initform (cl:make-array 0 :element-type 'cl:string :initial-element "")))
)

(cl:defclass FilesLists-response (<FilesLists-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <FilesLists-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'FilesLists-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<FilesLists-response> is deprecated: use upperlimb-srv:FilesLists-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <FilesLists-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:success-val is deprecated.  Use upperlimb-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <FilesLists-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:message-val is deprecated.  Use upperlimb-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'files-val :lambda-list '(m))
(cl:defmethod files-val ((m <FilesLists-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:files-val is deprecated.  Use upperlimb-srv:files instead.")
  (files m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <FilesLists-response>) ostream)
  "Serializes a message object of type '<FilesLists-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'files))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((__ros_str_len (cl:length ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) ele))
   (cl:slot-value msg 'files))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <FilesLists-response>) istream)
  "Deserializes a message object of type '<FilesLists-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'files) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'files)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:aref vals i) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:aref vals i) __ros_str_idx) (cl:code-char (cl:read-byte istream))))))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<FilesLists-response>)))
  "Returns string type for a service object of type '<FilesLists-response>"
  "upperlimb/FilesListsResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'FilesLists-response)))
  "Returns string type for a service object of type 'FilesLists-response"
  "upperlimb/FilesListsResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<FilesLists-response>)))
  "Returns md5sum for a message object of type '<FilesLists-response>"
  "7239bbb06702c2149bb47439dbd32802")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'FilesLists-response)))
  "Returns md5sum for a message object of type 'FilesLists-response"
  "7239bbb06702c2149bb47439dbd32802")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<FilesLists-response>)))
  "Returns full string definition for message of type '<FilesLists-response>"
  (cl:format cl:nil "bool success~%string message~%string[] files        # 返回符合要求的文件名称~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'FilesLists-response)))
  "Returns full string definition for message of type 'FilesLists-response"
  (cl:format cl:nil "bool success~%string message~%string[] files        # 返回符合要求的文件名称~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <FilesLists-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'files) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4 (cl:length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <FilesLists-response>))
  "Converts a ROS message object to a list"
  (cl:list 'FilesLists-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':files (files msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'FilesLists)))
  'FilesLists-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'FilesLists)))
  'FilesLists-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'FilesLists)))
  "Returns string type for a service object of type '<FilesLists>"
  "upperlimb/FilesLists")