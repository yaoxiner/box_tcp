; Auto-generated. Do not edit!


(cl:in-package zj_robot-msg)


;//! \htmlinclude ModulesMonitor.msg.html

(cl:defclass <ModulesMonitor> (roslisp-msg-protocol:ros-message)
  ((upper_limb_ok
    :reader upper_limb_ok
    :initarg :upper_limb_ok
    :type cl:boolean
    :initform cl:nil)
   (dexterous_hand_ok
    :reader dexterous_hand_ok
    :initarg :dexterous_hand_ok
    :type cl:boolean
    :initform cl:nil)
   (lower_limb_ok
    :reader lower_limb_ok
    :initarg :lower_limb_ok
    :type cl:boolean
    :initform cl:nil)
   (cam_a_ok
    :reader cam_a_ok
    :initarg :cam_a_ok
    :type cl:boolean
    :initform cl:nil)
   (cam_b_ok
    :reader cam_b_ok
    :initarg :cam_b_ok
    :type cl:boolean
    :initform cl:nil)
   (cam_c_ok
    :reader cam_c_ok
    :initarg :cam_c_ok
    :type cl:boolean
    :initform cl:nil)
   (cam_d_ok
    :reader cam_d_ok
    :initarg :cam_d_ok
    :type cl:boolean
    :initform cl:nil)
   (realsense_up_ok
    :reader realsense_up_ok
    :initarg :realsense_up_ok
    :type cl:boolean
    :initform cl:nil)
   (realsense_down_ok
    :reader realsense_down_ok
    :initarg :realsense_down_ok
    :type cl:boolean
    :initform cl:nil)
   (localization_module_ok
    :reader localization_module_ok
    :initarg :localization_module_ok
    :type cl:boolean
    :initform cl:nil)
   (navigation_module_ok
    :reader navigation_module_ok
    :initarg :navigation_module_ok
    :type cl:boolean
    :initform cl:nil)
   (voice_module_ok
    :reader voice_module_ok
    :initarg :voice_module_ok
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass ModulesMonitor (<ModulesMonitor>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ModulesMonitor>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ModulesMonitor)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name zj_robot-msg:<ModulesMonitor> is deprecated: use zj_robot-msg:ModulesMonitor instead.")))

(cl:ensure-generic-function 'upper_limb_ok-val :lambda-list '(m))
(cl:defmethod upper_limb_ok-val ((m <ModulesMonitor>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:upper_limb_ok-val is deprecated.  Use zj_robot-msg:upper_limb_ok instead.")
  (upper_limb_ok m))

(cl:ensure-generic-function 'dexterous_hand_ok-val :lambda-list '(m))
(cl:defmethod dexterous_hand_ok-val ((m <ModulesMonitor>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:dexterous_hand_ok-val is deprecated.  Use zj_robot-msg:dexterous_hand_ok instead.")
  (dexterous_hand_ok m))

(cl:ensure-generic-function 'lower_limb_ok-val :lambda-list '(m))
(cl:defmethod lower_limb_ok-val ((m <ModulesMonitor>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:lower_limb_ok-val is deprecated.  Use zj_robot-msg:lower_limb_ok instead.")
  (lower_limb_ok m))

(cl:ensure-generic-function 'cam_a_ok-val :lambda-list '(m))
(cl:defmethod cam_a_ok-val ((m <ModulesMonitor>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:cam_a_ok-val is deprecated.  Use zj_robot-msg:cam_a_ok instead.")
  (cam_a_ok m))

(cl:ensure-generic-function 'cam_b_ok-val :lambda-list '(m))
(cl:defmethod cam_b_ok-val ((m <ModulesMonitor>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:cam_b_ok-val is deprecated.  Use zj_robot-msg:cam_b_ok instead.")
  (cam_b_ok m))

(cl:ensure-generic-function 'cam_c_ok-val :lambda-list '(m))
(cl:defmethod cam_c_ok-val ((m <ModulesMonitor>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:cam_c_ok-val is deprecated.  Use zj_robot-msg:cam_c_ok instead.")
  (cam_c_ok m))

(cl:ensure-generic-function 'cam_d_ok-val :lambda-list '(m))
(cl:defmethod cam_d_ok-val ((m <ModulesMonitor>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:cam_d_ok-val is deprecated.  Use zj_robot-msg:cam_d_ok instead.")
  (cam_d_ok m))

(cl:ensure-generic-function 'realsense_up_ok-val :lambda-list '(m))
(cl:defmethod realsense_up_ok-val ((m <ModulesMonitor>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:realsense_up_ok-val is deprecated.  Use zj_robot-msg:realsense_up_ok instead.")
  (realsense_up_ok m))

(cl:ensure-generic-function 'realsense_down_ok-val :lambda-list '(m))
(cl:defmethod realsense_down_ok-val ((m <ModulesMonitor>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:realsense_down_ok-val is deprecated.  Use zj_robot-msg:realsense_down_ok instead.")
  (realsense_down_ok m))

(cl:ensure-generic-function 'localization_module_ok-val :lambda-list '(m))
(cl:defmethod localization_module_ok-val ((m <ModulesMonitor>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:localization_module_ok-val is deprecated.  Use zj_robot-msg:localization_module_ok instead.")
  (localization_module_ok m))

(cl:ensure-generic-function 'navigation_module_ok-val :lambda-list '(m))
(cl:defmethod navigation_module_ok-val ((m <ModulesMonitor>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:navigation_module_ok-val is deprecated.  Use zj_robot-msg:navigation_module_ok instead.")
  (navigation_module_ok m))

(cl:ensure-generic-function 'voice_module_ok-val :lambda-list '(m))
(cl:defmethod voice_module_ok-val ((m <ModulesMonitor>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:voice_module_ok-val is deprecated.  Use zj_robot-msg:voice_module_ok instead.")
  (voice_module_ok m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ModulesMonitor>) ostream)
  "Serializes a message object of type '<ModulesMonitor>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'upper_limb_ok) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'dexterous_hand_ok) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'lower_limb_ok) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'cam_a_ok) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'cam_b_ok) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'cam_c_ok) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'cam_d_ok) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'realsense_up_ok) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'realsense_down_ok) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'localization_module_ok) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'navigation_module_ok) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'voice_module_ok) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ModulesMonitor>) istream)
  "Deserializes a message object of type '<ModulesMonitor>"
    (cl:setf (cl:slot-value msg 'upper_limb_ok) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'dexterous_hand_ok) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'lower_limb_ok) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'cam_a_ok) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'cam_b_ok) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'cam_c_ok) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'cam_d_ok) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'realsense_up_ok) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'realsense_down_ok) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'localization_module_ok) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'navigation_module_ok) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'voice_module_ok) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ModulesMonitor>)))
  "Returns string type for a message object of type '<ModulesMonitor>"
  "zj_robot/ModulesMonitor")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ModulesMonitor)))
  "Returns string type for a message object of type 'ModulesMonitor"
  "zj_robot/ModulesMonitor")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ModulesMonitor>)))
  "Returns md5sum for a message object of type '<ModulesMonitor>"
  "730cf620ccd633c0c8111e1b2dcbd462")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ModulesMonitor)))
  "Returns md5sum for a message object of type 'ModulesMonitor"
  "730cf620ccd633c0c8111e1b2dcbd462")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ModulesMonitor>)))
  "Returns full string definition for message of type '<ModulesMonitor>"
  (cl:format cl:nil "# 上肢模块状态~%bool upper_limb_ok~%# 灵巧手模块状态~%bool dexterous_hand_ok~%# 下肢模块状态~%bool lower_limb_ok~%# 四目相机（CAM_A - CAM_D）状态~%bool cam_a_ok~%bool cam_b_ok~%bool cam_c_ok~%bool cam_d_ok~%# 深度相机（realsense_up、realsense_down）状态~%bool realsense_up_ok~%bool realsense_down_ok~%# 定位模块状态~%bool localization_module_ok~%# 导航模块状态~%bool navigation_module_ok~%# 语音模块状态~%bool voice_module_ok~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ModulesMonitor)))
  "Returns full string definition for message of type 'ModulesMonitor"
  (cl:format cl:nil "# 上肢模块状态~%bool upper_limb_ok~%# 灵巧手模块状态~%bool dexterous_hand_ok~%# 下肢模块状态~%bool lower_limb_ok~%# 四目相机（CAM_A - CAM_D）状态~%bool cam_a_ok~%bool cam_b_ok~%bool cam_c_ok~%bool cam_d_ok~%# 深度相机（realsense_up、realsense_down）状态~%bool realsense_up_ok~%bool realsense_down_ok~%# 定位模块状态~%bool localization_module_ok~%# 导航模块状态~%bool navigation_module_ok~%# 语音模块状态~%bool voice_module_ok~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ModulesMonitor>))
  (cl:+ 0
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ModulesMonitor>))
  "Converts a ROS message object to a list"
  (cl:list 'ModulesMonitor
    (cl:cons ':upper_limb_ok (upper_limb_ok msg))
    (cl:cons ':dexterous_hand_ok (dexterous_hand_ok msg))
    (cl:cons ':lower_limb_ok (lower_limb_ok msg))
    (cl:cons ':cam_a_ok (cam_a_ok msg))
    (cl:cons ':cam_b_ok (cam_b_ok msg))
    (cl:cons ':cam_c_ok (cam_c_ok msg))
    (cl:cons ':cam_d_ok (cam_d_ok msg))
    (cl:cons ':realsense_up_ok (realsense_up_ok msg))
    (cl:cons ':realsense_down_ok (realsense_down_ok msg))
    (cl:cons ':localization_module_ok (localization_module_ok msg))
    (cl:cons ':navigation_module_ok (navigation_module_ok msg))
    (cl:cons ':voice_module_ok (voice_module_ok msg))
))
