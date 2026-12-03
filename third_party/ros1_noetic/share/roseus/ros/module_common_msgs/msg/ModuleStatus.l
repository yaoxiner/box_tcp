;; Auto-generated. Do not edit!


(when (boundp 'module_common_msgs::ModuleStatus)
  (if (not (find-package "MODULE_COMMON_MSGS"))
    (make-package "MODULE_COMMON_MSGS"))
  (shadow 'ModuleStatus (find-package "MODULE_COMMON_MSGS")))
(unless (find-package "MODULE_COMMON_MSGS::MODULESTATUS")
  (make-package "MODULE_COMMON_MSGS::MODULESTATUS"))

(in-package "ROS")
;;//! \htmlinclude ModuleStatus.msg.html


(intern "*IDLE*" (find-package "MODULE_COMMON_MSGS::MODULESTATUS"))
(shadow '*IDLE* (find-package "MODULE_COMMON_MSGS::MODULESTATUS"))
(defconstant module_common_msgs::ModuleStatus::*IDLE* 0)
(intern "*INITIALIZING*" (find-package "MODULE_COMMON_MSGS::MODULESTATUS"))
(shadow '*INITIALIZING* (find-package "MODULE_COMMON_MSGS::MODULESTATUS"))
(defconstant module_common_msgs::ModuleStatus::*INITIALIZING* 1)
(intern "*RUNNING*" (find-package "MODULE_COMMON_MSGS::MODULESTATUS"))
(shadow '*RUNNING* (find-package "MODULE_COMMON_MSGS::MODULESTATUS"))
(defconstant module_common_msgs::ModuleStatus::*RUNNING* 2)
(intern "*PAUSED*" (find-package "MODULE_COMMON_MSGS::MODULESTATUS"))
(shadow '*PAUSED* (find-package "MODULE_COMMON_MSGS::MODULESTATUS"))
(defconstant module_common_msgs::ModuleStatus::*PAUSED* 3)
(intern "*COMPLETED*" (find-package "MODULE_COMMON_MSGS::MODULESTATUS"))
(shadow '*COMPLETED* (find-package "MODULE_COMMON_MSGS::MODULESTATUS"))
(defconstant module_common_msgs::ModuleStatus::*COMPLETED* 4)
(intern "*DEGRADED*" (find-package "MODULE_COMMON_MSGS::MODULESTATUS"))
(shadow '*DEGRADED* (find-package "MODULE_COMMON_MSGS::MODULESTATUS"))
(defconstant module_common_msgs::ModuleStatus::*DEGRADED* 5)
(intern "*ERROR*" (find-package "MODULE_COMMON_MSGS::MODULESTATUS"))
(shadow '*ERROR* (find-package "MODULE_COMMON_MSGS::MODULESTATUS"))
(defconstant module_common_msgs::ModuleStatus::*ERROR* 6)
(intern "*RECOVERING*" (find-package "MODULE_COMMON_MSGS::MODULESTATUS"))
(shadow '*RECOVERING* (find-package "MODULE_COMMON_MSGS::MODULESTATUS"))
(defconstant module_common_msgs::ModuleStatus::*RECOVERING* 7)
(intern "*SYNCING*" (find-package "MODULE_COMMON_MSGS::MODULESTATUS"))
(shadow '*SYNCING* (find-package "MODULE_COMMON_MSGS::MODULESTATUS"))
(defconstant module_common_msgs::ModuleStatus::*SYNCING* 8)

(defun module_common_msgs::ModuleStatus-to-symbol (const)
  (cond
        ((= const 0) 'module_common_msgs::ModuleStatus::*IDLE*)
        ((= const 1) 'module_common_msgs::ModuleStatus::*INITIALIZING*)
        ((= const 2) 'module_common_msgs::ModuleStatus::*RUNNING*)
        ((= const 3) 'module_common_msgs::ModuleStatus::*PAUSED*)
        ((= const 4) 'module_common_msgs::ModuleStatus::*COMPLETED*)
        ((= const 5) 'module_common_msgs::ModuleStatus::*DEGRADED*)
        ((= const 6) 'module_common_msgs::ModuleStatus::*ERROR*)
        ((= const 7) 'module_common_msgs::ModuleStatus::*RECOVERING*)
        ((= const 8) 'module_common_msgs::ModuleStatus::*SYNCING*)
        (t nil)))

(defclass module_common_msgs::ModuleStatus
  :super ros::object
  :slots (_status _error_info ))

(defmethod module_common_msgs::ModuleStatus
  (:init
   (&key
    ((:status __status) 0)
    ((:error_info __error_info) ())
    )
   (send-super :init)
   (setq _status (round __status))
   (setq _error_info __error_info)
   self)
  (:status
   (&optional __status)
   (if __status (setq _status __status)) _status)
  (:error_info
   (&rest __error_info)
   (if (keywordp (car __error_info))
       (send* _error_info __error_info)
     (progn
       (if __error_info (setq _error_info (car __error_info)))
       _error_info)))
  (:serialization-length
   ()
   (+
    ;; int32 _status
    4
    ;; module_common_msgs/ErrorInfo[] _error_info
    (apply #'+ (send-all _error_info :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _status
       (write-long _status s)
     ;; module_common_msgs/ErrorInfo[] _error_info
     (write-long (length _error_info) s)
     (dolist (elem _error_info)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _status
     (setq _status (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; module_common_msgs/ErrorInfo[] _error_info
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _error_info (let (r) (dotimes (i n) (push (instance module_common_msgs::ErrorInfo :init) r)) r))
     (dolist (elem- _error_info)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(setf (get module_common_msgs::ModuleStatus :md5sum-) "d41b0e68657ab3a0e0501d5aec5e571e")
(setf (get module_common_msgs::ModuleStatus :datatype-) "module_common_msgs/ModuleStatus")
(setf (get module_common_msgs::ModuleStatus :definition-)
      "int32 IDLE =         0 # 算法未启动 / 无任务分配
int32 INITIALIZING = 1 # 算法启动阶段
int32 RUNNING =      2 # 算法正常迭代
int32 PAUSED =       3 # 算法临时暂停
int32 COMPLETED =    4 # 单次任务结束
int32 DEGRADED =     5 # 算法非最优运行
int32 ERROR =        6 # 算法核心故障
int32 RECOVERING =   7 # 异常后尝试恢复
int32 SYNCING =      8 # 算法等待上下游数据


int32 status        # 算法运行状态
ErrorInfo[] error_info
  
================================================================================
MSG: module_common_msgs/ErrorInfo
int32 code          # 算法错误码
string message      # 错误码详细信息
")



(provide :module_common_msgs/ModuleStatus "d41b0e68657ab3a0e0501d5aec5e571e")


