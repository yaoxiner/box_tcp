;; Auto-generated. Do not edit!


(when (boundp 'zj_robot::RobotState)
  (if (not (find-package "ZJ_ROBOT"))
    (make-package "ZJ_ROBOT"))
  (shadow 'RobotState (find-package "ZJ_ROBOT")))
(unless (find-package "ZJ_ROBOT::ROBOTSTATE")
  (make-package "ZJ_ROBOT::ROBOTSTATE"))

(in-package "ROS")
;;//! \htmlinclude RobotState.msg.html


(intern "*STATE_ROBOT_NULL*" (find-package "ZJ_ROBOT::ROBOTSTATE"))
(shadow '*STATE_ROBOT_NULL* (find-package "ZJ_ROBOT::ROBOTSTATE"))
(defconstant zj_robot::RobotState::*STATE_ROBOT_NULL* 0)
(intern "*STATE_ROBOT_CONFIG*" (find-package "ZJ_ROBOT::ROBOTSTATE"))
(shadow '*STATE_ROBOT_CONFIG* (find-package "ZJ_ROBOT::ROBOTSTATE"))
(defconstant zj_robot::RobotState::*STATE_ROBOT_CONFIG* 1)
(intern "*STATE_ROBOT_ON*" (find-package "ZJ_ROBOT::ROBOTSTATE"))
(shadow '*STATE_ROBOT_ON* (find-package "ZJ_ROBOT::ROBOTSTATE"))
(defconstant zj_robot::RobotState::*STATE_ROBOT_ON* 2)
(intern "*STATE_ROBOT_START*" (find-package "ZJ_ROBOT::ROBOTSTATE"))
(shadow '*STATE_ROBOT_START* (find-package "ZJ_ROBOT::ROBOTSTATE"))
(defconstant zj_robot::RobotState::*STATE_ROBOT_START* 3)
(intern "*STATE_ROBOT_INIT*" (find-package "ZJ_ROBOT::ROBOTSTATE"))
(shadow '*STATE_ROBOT_INIT* (find-package "ZJ_ROBOT::ROBOTSTATE"))
(defconstant zj_robot::RobotState::*STATE_ROBOT_INIT* 4)
(intern "*STATE_ROBOT_RUN*" (find-package "ZJ_ROBOT::ROBOTSTATE"))
(shadow '*STATE_ROBOT_RUN* (find-package "ZJ_ROBOT::ROBOTSTATE"))
(defconstant zj_robot::RobotState::*STATE_ROBOT_RUN* 5)
(intern "*STATE_ROBOT_HALT*" (find-package "ZJ_ROBOT::ROBOTSTATE"))
(shadow '*STATE_ROBOT_HALT* (find-package "ZJ_ROBOT::ROBOTSTATE"))
(defconstant zj_robot::RobotState::*STATE_ROBOT_HALT* 6)
(intern "*STATE_ROBOT_STOP*" (find-package "ZJ_ROBOT::ROBOTSTATE"))
(shadow '*STATE_ROBOT_STOP* (find-package "ZJ_ROBOT::ROBOTSTATE"))
(defconstant zj_robot::RobotState::*STATE_ROBOT_STOP* 7)
(intern "*STATE_ROBOT_OFF*" (find-package "ZJ_ROBOT::ROBOTSTATE"))
(shadow '*STATE_ROBOT_OFF* (find-package "ZJ_ROBOT::ROBOTSTATE"))
(defconstant zj_robot::RobotState::*STATE_ROBOT_OFF* 8)
(intern "*STATE_ROBOT_ERR*" (find-package "ZJ_ROBOT::ROBOTSTATE"))
(shadow '*STATE_ROBOT_ERR* (find-package "ZJ_ROBOT::ROBOTSTATE"))
(defconstant zj_robot::RobotState::*STATE_ROBOT_ERR* 9)

(defun zj_robot::RobotState-to-symbol (const)
  (cond
        ((= const 0) 'zj_robot::RobotState::*STATE_ROBOT_NULL*)
        ((= const 1) 'zj_robot::RobotState::*STATE_ROBOT_CONFIG*)
        ((= const 2) 'zj_robot::RobotState::*STATE_ROBOT_ON*)
        ((= const 3) 'zj_robot::RobotState::*STATE_ROBOT_START*)
        ((= const 4) 'zj_robot::RobotState::*STATE_ROBOT_INIT*)
        ((= const 5) 'zj_robot::RobotState::*STATE_ROBOT_RUN*)
        ((= const 6) 'zj_robot::RobotState::*STATE_ROBOT_HALT*)
        ((= const 7) 'zj_robot::RobotState::*STATE_ROBOT_STOP*)
        ((= const 8) 'zj_robot::RobotState::*STATE_ROBOT_OFF*)
        ((= const 9) 'zj_robot::RobotState::*STATE_ROBOT_ERR*)
        (t nil)))

(defclass zj_robot::RobotState
  :super ros::object
  :slots (_state _state_info ))

(defmethod zj_robot::RobotState
  (:init
   (&key
    ((:state __state) 0)
    ((:state_info __state_info) "")
    )
   (send-super :init)
   (setq _state (round __state))
   (setq _state_info (string __state_info))
   self)
  (:state
   (&optional __state)
   (if __state (setq _state __state)) _state)
  (:state_info
   (&optional __state_info)
   (if __state_info (setq _state_info __state_info)) _state_info)
  (:serialization-length
   ()
   (+
    ;; uint8 _state
    1
    ;; string _state_info
    4 (length _state_info)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _state
       (write-byte _state s)
     ;; string _state_info
       (write-long (length _state_info) s) (princ _state_info s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _state
     (setq _state (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; string _state_info
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _state_info (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get zj_robot::RobotState :md5sum-) "4427d21eeeb9f8b2c936a015a6519e37")
(setf (get zj_robot::RobotState :datatype-) "zj_robot/RobotState")
(setf (get zj_robot::RobotState :definition-)
      "uint8 state         # State enums ; state: 5
string state_info   # 打印目前获取的状态 ；state_info: \"STATE_ROBOT_RUN\"

# State enums
uint8 STATE_ROBOT_NULL = 0
uint8 STATE_ROBOT_CONFIG = 1
uint8 STATE_ROBOT_ON = 2
uint8 STATE_ROBOT_START = 3
uint8 STATE_ROBOT_INIT = 4
uint8 STATE_ROBOT_RUN = 5
uint8 STATE_ROBOT_HALT = 6
uint8 STATE_ROBOT_STOP = 7
uint8 STATE_ROBOT_OFF = 8
uint8 STATE_ROBOT_ERR = 9
")



(provide :zj_robot/RobotState "4427d21eeeb9f8b2c936a015a6519e37")


