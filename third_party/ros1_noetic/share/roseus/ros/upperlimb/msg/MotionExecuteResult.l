;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::MotionExecuteResult)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'MotionExecuteResult (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::MOTIONEXECUTERESULT")
  (make-package "UPPERLIMB::MOTIONEXECUTERESULT"))

(in-package "ROS")
;;//! \htmlinclude MotionExecuteResult.msg.html


(intern "*SUCCESS*" (find-package "UPPERLIMB::MOTIONEXECUTERESULT"))
(shadow '*SUCCESS* (find-package "UPPERLIMB::MOTIONEXECUTERESULT"))
(defconstant upperlimb::MotionExecuteResult::*SUCCESS* 0)
(intern "*MOTION_CANT_EXECUTE*" (find-package "UPPERLIMB::MOTIONEXECUTERESULT"))
(shadow '*MOTION_CANT_EXECUTE* (find-package "UPPERLIMB::MOTIONEXECUTERESULT"))
(defconstant upperlimb::MotionExecuteResult::*MOTION_CANT_EXECUTE* 1)
(intern "*MOTION_NOT_FOUND*" (find-package "UPPERLIMB::MOTIONEXECUTERESULT"))
(shadow '*MOTION_NOT_FOUND* (find-package "UPPERLIMB::MOTIONEXECUTERESULT"))
(defconstant upperlimb::MotionExecuteResult::*MOTION_NOT_FOUND* 2)
(intern "*MOTION_ALREADY_RUNNING*" (find-package "UPPERLIMB::MOTIONEXECUTERESULT"))
(shadow '*MOTION_ALREADY_RUNNING* (find-package "UPPERLIMB::MOTIONEXECUTERESULT"))
(defconstant upperlimb::MotionExecuteResult::*MOTION_ALREADY_RUNNING* 3)
(intern "*MOVE_TO_FIRST_POINT_FAILED*" (find-package "UPPERLIMB::MOTIONEXECUTERESULT"))
(shadow '*MOVE_TO_FIRST_POINT_FAILED* (find-package "UPPERLIMB::MOTIONEXECUTERESULT"))
(defconstant upperlimb::MotionExecuteResult::*MOVE_TO_FIRST_POINT_FAILED* 4)
(intern "*MOTION_START_FAILED*" (find-package "UPPERLIMB::MOTIONEXECUTERESULT"))
(shadow '*MOTION_START_FAILED* (find-package "UPPERLIMB::MOTIONEXECUTERESULT"))
(defconstant upperlimb::MotionExecuteResult::*MOTION_START_FAILED* 5)
(intern "*MOVE_TO_FIRST_POINT_PREEMPTED*" (find-package "UPPERLIMB::MOTIONEXECUTERESULT"))
(shadow '*MOVE_TO_FIRST_POINT_PREEMPTED* (find-package "UPPERLIMB::MOTIONEXECUTERESULT"))
(defconstant upperlimb::MotionExecuteResult::*MOVE_TO_FIRST_POINT_PREEMPTED* 6)
(intern "*MOTION_RUNNING_PREEMPTED*" (find-package "UPPERLIMB::MOTIONEXECUTERESULT"))
(shadow '*MOTION_RUNNING_PREEMPTED* (find-package "UPPERLIMB::MOTIONEXECUTERESULT"))
(defconstant upperlimb::MotionExecuteResult::*MOTION_RUNNING_PREEMPTED* 7)
(intern "*MOTION_EXECUTION_EXCEPTION*" (find-package "UPPERLIMB::MOTIONEXECUTERESULT"))
(shadow '*MOTION_EXECUTION_EXCEPTION* (find-package "UPPERLIMB::MOTIONEXECUTERESULT"))
(defconstant upperlimb::MotionExecuteResult::*MOTION_EXECUTION_EXCEPTION* 8)

(defun upperlimb::MotionExecuteResult-to-symbol (const)
  (cond
        ((= const 0) 'upperlimb::MotionExecuteResult::*SUCCESS*)
        ((= const 1) 'upperlimb::MotionExecuteResult::*MOTION_CANT_EXECUTE*)
        ((= const 2) 'upperlimb::MotionExecuteResult::*MOTION_NOT_FOUND*)
        ((= const 3) 'upperlimb::MotionExecuteResult::*MOTION_ALREADY_RUNNING*)
        ((= const 4) 'upperlimb::MotionExecuteResult::*MOVE_TO_FIRST_POINT_FAILED*)
        ((= const 5) 'upperlimb::MotionExecuteResult::*MOTION_START_FAILED*)
        ((= const 6) 'upperlimb::MotionExecuteResult::*MOVE_TO_FIRST_POINT_PREEMPTED*)
        ((= const 7) 'upperlimb::MotionExecuteResult::*MOTION_RUNNING_PREEMPTED*)
        ((= const 8) 'upperlimb::MotionExecuteResult::*MOTION_EXECUTION_EXCEPTION*)
        (t nil)))

(defclass upperlimb::MotionExecuteResult
  :super ros::object
  :slots (_success _message _state_code ))

(defmethod upperlimb::MotionExecuteResult
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:state_code __state_code) 0)
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _state_code (round __state_code))
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:state_code
   (&optional __state_code)
   (if __state_code (setq _state_code __state_code)) _state_code)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; int32 _state_code
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; int32 _state_code
       (write-long _state_code s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; int32 _state_code
     (setq _state_code (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get upperlimb::MotionExecuteResult :md5sum-) "9cf3e719963baaf71e9ebea7426ce785")
(setf (get upperlimb::MotionExecuteResult :datatype-) "upperlimb/MotionExecuteResult")
(setf (get upperlimb::MotionExecuteResult :definition-)
      "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======
bool success            # 执行结果
string message          # 执行结果信息
int32 state_code        # 状态码

# 状态码定义
byte SUCCESS = 0                            # 执行成功
byte MOTION_CANT_EXECUTE = 1                # 当前无法控制(机器人状态不允许执行动作)
byte MOTION_NOT_FOUND = 2                   # 动作未找到(算法层或ROS层未加载该动作)
byte MOTION_ALREADY_RUNNING = 3             # 已在执行其他动作(需要先停止当前动作)
byte MOVE_TO_FIRST_POINT_FAILED = 4         # [准备阶段] 移动到第一个点失败
byte MOTION_START_FAILED = 5                # [启动阶段] 动作启动失败(preloadedTrajMove调用失败)
byte MOVE_TO_FIRST_POINT_PREEMPTED = 6      # [准备阶段] 移动到第一个点时被抢占
byte MOTION_RUNNING_PREEMPTED = 7           # [执行阶段] 动作运行中被抢占
byte MOTION_EXECUTION_EXCEPTION = 8         # [执行阶段] 动作执行失败(执行过程中轨迹状态异常)

")



(provide :upperlimb/MotionExecuteResult "9cf3e719963baaf71e9ebea7426ce785")


