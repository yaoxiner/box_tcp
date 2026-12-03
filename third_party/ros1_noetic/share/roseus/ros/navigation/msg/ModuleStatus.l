;; Auto-generated. Do not edit!


(when (boundp 'navigation::ModuleStatus)
  (if (not (find-package "NAVIGATION"))
    (make-package "NAVIGATION"))
  (shadow 'ModuleStatus (find-package "NAVIGATION")))
(unless (find-package "NAVIGATION::MODULESTATUS")
  (make-package "NAVIGATION::MODULESTATUS"))

(in-package "ROS")
;;//! \htmlinclude ModuleStatus.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(intern "*IDLE*" (find-package "NAVIGATION::MODULESTATUS"))
(shadow '*IDLE* (find-package "NAVIGATION::MODULESTATUS"))
(defconstant navigation::ModuleStatus::*IDLE* 0)
(intern "*RUNNING*" (find-package "NAVIGATION::MODULESTATUS"))
(shadow '*RUNNING* (find-package "NAVIGATION::MODULESTATUS"))
(defconstant navigation::ModuleStatus::*RUNNING* 1)
(intern "*PAUSED*" (find-package "NAVIGATION::MODULESTATUS"))
(shadow '*PAUSED* (find-package "NAVIGATION::MODULESTATUS"))
(defconstant navigation::ModuleStatus::*PAUSED* 2)
(intern "*COMPLETED*" (find-package "NAVIGATION::MODULESTATUS"))
(shadow '*COMPLETED* (find-package "NAVIGATION::MODULESTATUS"))
(defconstant navigation::ModuleStatus::*COMPLETED* 3)
(intern "*ERROR*" (find-package "NAVIGATION::MODULESTATUS"))
(shadow '*ERROR* (find-package "NAVIGATION::MODULESTATUS"))
(defconstant navigation::ModuleStatus::*ERROR* 4)

(defun navigation::ModuleStatus-to-symbol (const)
  (cond
        ((= const 0) 'navigation::ModuleStatus::*IDLE*)
        ((= const 1) 'navigation::ModuleStatus::*RUNNING*)
        ((= const 2) 'navigation::ModuleStatus::*PAUSED*)
        ((= const 3) 'navigation::ModuleStatus::*COMPLETED*)
        ((= const 4) 'navigation::ModuleStatus::*ERROR*)
        (t nil)))

(defclass navigation::ModuleStatus
  :super ros::object
  :slots (_header _status _faults ))

(defmethod navigation::ModuleStatus
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:status __status) 0)
    ((:faults __faults) ())
    )
   (send-super :init)
   (setq _header __header)
   (setq _status (round __status))
   (setq _faults __faults)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:status
   (&optional __status)
   (if __status (setq _status __status)) _status)
  (:faults
   (&rest __faults)
   (if (keywordp (car __faults))
       (send* _faults __faults)
     (progn
       (if __faults (setq _faults (car __faults)))
       _faults)))
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; uint8 _status
    1
    ;; navigation/ErrorInfo[] _faults
    (apply #'+ (send-all _faults :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; uint8 _status
       (write-byte _status s)
     ;; navigation/ErrorInfo[] _faults
     (write-long (length _faults) s)
     (dolist (elem _faults)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; uint8 _status
     (setq _status (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; navigation/ErrorInfo[] _faults
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _faults (let (r) (dotimes (i n) (push (instance navigation::ErrorInfo :init) r)) r))
     (dolist (elem- _faults)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(setf (get navigation::ModuleStatus :md5sum-) "367c91f9d44e377e82e80e05d3bf0146")
(setf (get navigation::ModuleStatus :datatype-) "navigation/ModuleStatus")
(setf (get navigation::ModuleStatus :definition-)
      "# ModuleStatus.msg

std_msgs/Header header
uint8 IDLE      = 0   # 空闲
uint8 RUNNING   = 1   # 任务中
uint8 PAUSED    = 2   # 暂停
uint8 COMPLETED = 3   # 任务结束
uint8 ERROR     = 4   # 故障

uint8 status          # 模块状态
ErrorInfo[] faults    # 故障信息
================================================================================
MSG: std_msgs/Header
# Standard metadata for higher-level stamped data types.
# This is generally used to communicate timestamped data 
# in a particular coordinate frame.
# 
# sequence ID: consecutively increasing ID 
uint32 seq
#Two-integer timestamp that is expressed as:
# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')
# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')
# time-handling sugar is provided by the client library
time stamp
#Frame this data is associated with
string frame_id

================================================================================
MSG: navigation/ErrorInfo
# ErrorInfo.msg

int32 code    # 故障码
string msg    # 故障描述
")



(provide :navigation/ModuleStatus "367c91f9d44e377e82e80e05d3bf0146")


