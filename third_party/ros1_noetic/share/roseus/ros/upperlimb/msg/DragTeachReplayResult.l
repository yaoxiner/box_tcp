;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::DragTeachReplayResult)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'DragTeachReplayResult (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT")
  (make-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))

(in-package "ROS")
;;//! \htmlinclude DragTeachReplayResult.msg.html


(intern "*SUCCESS*" (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(shadow '*SUCCESS* (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(defconstant upperlimb::DragTeachReplayResult::*SUCCESS* 0)
(intern "*ROBOT_CONTROL_STATE_EXCEPTION*" (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(shadow '*ROBOT_CONTROL_STATE_EXCEPTION* (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(defconstant upperlimb::DragTeachReplayResult::*ROBOT_CONTROL_STATE_EXCEPTION* 1)
(intern "*FILE_NAME_INVALID*" (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(shadow '*FILE_NAME_INVALID* (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(defconstant upperlimb::DragTeachReplayResult::*FILE_NAME_INVALID* 2)
(intern "*FILE_NOT_FOUND*" (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(shadow '*FILE_NOT_FOUND* (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(defconstant upperlimb::DragTeachReplayResult::*FILE_NOT_FOUND* 3)
(intern "*FILE_INVALID*" (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(shadow '*FILE_INVALID* (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(defconstant upperlimb::DragTeachReplayResult::*FILE_INVALID* 4)
(intern "*FILE_READ_FAILED*" (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(shadow '*FILE_READ_FAILED* (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(defconstant upperlimb::DragTeachReplayResult::*FILE_READ_FAILED* 5)
(intern "*REPLAY_START_FAILED*" (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(shadow '*REPLAY_START_FAILED* (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(defconstant upperlimb::DragTeachReplayResult::*REPLAY_START_FAILED* 6)
(intern "*USER_OPERATION_EXCEPTION*" (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(shadow '*USER_OPERATION_EXCEPTION* (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(defconstant upperlimb::DragTeachReplayResult::*USER_OPERATION_EXCEPTION* 7)
(intern "*REPLAY_INTERRUPTED*" (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(shadow '*REPLAY_INTERRUPTED* (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(defconstant upperlimb::DragTeachReplayResult::*REPLAY_INTERRUPTED* 8)
(intern "*MOVE_TO_FIRST_POINT_FAILED*" (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(shadow '*MOVE_TO_FIRST_POINT_FAILED* (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(defconstant upperlimb::DragTeachReplayResult::*MOVE_TO_FIRST_POINT_FAILED* 9)
(intern "*MOVE_TO_FIRST_POINT_PREEMPTED*" (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(shadow '*MOVE_TO_FIRST_POINT_PREEMPTED* (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(defconstant upperlimb::DragTeachReplayResult::*MOVE_TO_FIRST_POINT_PREEMPTED* 10)
(intern "*INPUT_PARAM_INVALID*" (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(shadow '*INPUT_PARAM_INVALID* (find-package "UPPERLIMB::DRAGTEACHREPLAYRESULT"))
(defconstant upperlimb::DragTeachReplayResult::*INPUT_PARAM_INVALID* 11)

(defun upperlimb::DragTeachReplayResult-to-symbol (const)
  (cond
        ((= const 0) 'upperlimb::DragTeachReplayResult::*SUCCESS*)
        ((= const 1) 'upperlimb::DragTeachReplayResult::*ROBOT_CONTROL_STATE_EXCEPTION*)
        ((= const 2) 'upperlimb::DragTeachReplayResult::*FILE_NAME_INVALID*)
        ((= const 3) 'upperlimb::DragTeachReplayResult::*FILE_NOT_FOUND*)
        ((= const 4) 'upperlimb::DragTeachReplayResult::*FILE_INVALID*)
        ((= const 5) 'upperlimb::DragTeachReplayResult::*FILE_READ_FAILED*)
        ((= const 6) 'upperlimb::DragTeachReplayResult::*REPLAY_START_FAILED*)
        ((= const 7) 'upperlimb::DragTeachReplayResult::*USER_OPERATION_EXCEPTION*)
        ((= const 8) 'upperlimb::DragTeachReplayResult::*REPLAY_INTERRUPTED*)
        ((= const 9) 'upperlimb::DragTeachReplayResult::*MOVE_TO_FIRST_POINT_FAILED*)
        ((= const 10) 'upperlimb::DragTeachReplayResult::*MOVE_TO_FIRST_POINT_PREEMPTED*)
        ((= const 11) 'upperlimb::DragTeachReplayResult::*INPUT_PARAM_INVALID*)
        (t nil)))

(defclass upperlimb::DragTeachReplayResult
  :super ros::object
  :slots (_success _message _state_code ))

(defmethod upperlimb::DragTeachReplayResult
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

(setf (get upperlimb::DragTeachReplayResult :md5sum-) "9d11514c6a87b00c9b4b7387792dd015")
(setf (get upperlimb::DragTeachReplayResult :datatype-) "upperlimb/DragTeachReplayResult")
(setf (get upperlimb::DragTeachReplayResult :definition-)
      "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======
bool success            # 执行结果
string message          # 执行结果信息
int32 state_code        # 状态码


byte SUCCESS                          = 0           # 执行成功
byte ROBOT_CONTROL_STATE_EXCEPTION    = 1           # 机器人控制状态异常，无法执行动作
byte FILE_NAME_INVALID                = 2           # 文件名无效
byte FILE_NOT_FOUND                   = 3           # 指定的文件不存在
byte FILE_INVALID                     = 4           # 文件无效或损坏
byte FILE_READ_FAILED                 = 5           # 文件读取失败
byte REPLAY_START_FAILED              = 6           # 回放启动失败
byte USER_OPERATION_EXCEPTION         = 7           # 用户操作异常(取消/新数据等)
byte REPLAY_INTERRUPTED               = 8           # 回放被中断
byte MOVE_TO_FIRST_POINT_FAILED       = 9           # 移动到第一个点失败
byte MOVE_TO_FIRST_POINT_PREEMPTED    = 10          # 移动到第一个点被抢占
byte INPUT_PARAM_INVALID              = 11          # 输入参数无效


")



(provide :upperlimb/DragTeachReplayResult "9d11514c6a87b00c9b4b7387792dd015")


