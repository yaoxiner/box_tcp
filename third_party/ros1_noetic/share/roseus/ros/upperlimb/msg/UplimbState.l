;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::UplimbState)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'UplimbState (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::UPLIMBSTATE")
  (make-package "UPPERLIMB::UPLIMBSTATE"))

(in-package "ROS")
;;//! \htmlinclude UplimbState.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(intern "*STOPPED*" (find-package "UPPERLIMB::UPLIMBSTATE"))
(shadow '*STOPPED* (find-package "UPPERLIMB::UPLIMBSTATE"))
(defconstant upperlimb::UplimbState::*STOPPED* 0)
(intern "*MOVEJ*" (find-package "UPPERLIMB::UPLIMBSTATE"))
(shadow '*MOVEJ* (find-package "UPPERLIMB::UPLIMBSTATE"))
(defconstant upperlimb::UplimbState::*MOVEJ* 1)
(intern "*MOVEJ_PATH*" (find-package "UPPERLIMB::UPLIMBSTATE"))
(shadow '*MOVEJ_PATH* (find-package "UPPERLIMB::UPLIMBSTATE"))
(defconstant upperlimb::UplimbState::*MOVEJ_PATH* 2)
(intern "*MOVEL_NULLSPACE*" (find-package "UPPERLIMB::UPLIMBSTATE"))
(shadow '*MOVEL_NULLSPACE* (find-package "UPPERLIMB::UPLIMBSTATE"))
(defconstant upperlimb::UplimbState::*MOVEL_NULLSPACE* 3)
(intern "*MOVEL*" (find-package "UPPERLIMB::UPLIMBSTATE"))
(shadow '*MOVEL* (find-package "UPPERLIMB::UPLIMBSTATE"))
(defconstant upperlimb::UplimbState::*MOVEL* 4)
(intern "*MOVEL_PATH*" (find-package "UPPERLIMB::UPLIMBSTATE"))
(shadow '*MOVEL_PATH* (find-package "UPPERLIMB::UPLIMBSTATE"))
(defconstant upperlimb::UplimbState::*MOVEL_PATH* 5)
(intern "*SPEEDJ*" (find-package "UPPERLIMB::UPLIMBSTATE"))
(shadow '*SPEEDJ* (find-package "UPPERLIMB::UPLIMBSTATE"))
(defconstant upperlimb::UplimbState::*SPEEDJ* 6)
(intern "*SPEEDL*" (find-package "UPPERLIMB::UPLIMBSTATE"))
(shadow '*SPEEDL* (find-package "UPPERLIMB::UPLIMBSTATE"))
(defconstant upperlimb::UplimbState::*SPEEDL* 7)
(intern "*SPEED_STOP*" (find-package "UPPERLIMB::UPLIMBSTATE"))
(shadow '*SPEED_STOP* (find-package "UPPERLIMB::UPLIMBSTATE"))
(defconstant upperlimb::UplimbState::*SPEED_STOP* 8)
(intern "*MOVECSVFILE*" (find-package "UPPERLIMB::UPLIMBSTATE"))
(shadow '*MOVECSVFILE* (find-package "UPPERLIMB::UPLIMBSTATE"))
(defconstant upperlimb::UplimbState::*MOVECSVFILE* 9)
(intern "*MOVEFOURIER*" (find-package "UPPERLIMB::UPLIMBSTATE"))
(shadow '*MOVEFOURIER* (find-package "UPPERLIMB::UPLIMBSTATE"))
(defconstant upperlimb::UplimbState::*MOVEFOURIER* 10)
(intern "*MOVEJ_SPLINE*" (find-package "UPPERLIMB::UPLIMBSTATE"))
(shadow '*MOVEJ_SPLINE* (find-package "UPPERLIMB::UPLIMBSTATE"))
(defconstant upperlimb::UplimbState::*MOVEJ_SPLINE* 11)
(intern "*TEACH*" (find-package "UPPERLIMB::UPLIMBSTATE"))
(shadow '*TEACH* (find-package "UPPERLIMB::UPLIMBSTATE"))
(defconstant upperlimb::UplimbState::*TEACH* 12)
(intern "*SERVOJ*" (find-package "UPPERLIMB::UPLIMBSTATE"))
(shadow '*SERVOJ* (find-package "UPPERLIMB::UPLIMBSTATE"))
(defconstant upperlimb::UplimbState::*SERVOJ* 13)
(intern "*SERVOL*" (find-package "UPPERLIMB::UPLIMBSTATE"))
(shadow '*SERVOL* (find-package "UPPERLIMB::UPLIMBSTATE"))
(defconstant upperlimb::UplimbState::*SERVOL* 14)
(intern "*PROTECTED*" (find-package "UPPERLIMB::UPLIMBSTATE"))
(shadow '*PROTECTED* (find-package "UPPERLIMB::UPLIMBSTATE"))
(defconstant upperlimb::UplimbState::*PROTECTED* 15)

(defun upperlimb::UplimbState-to-symbol (const)
  (cond
        ((= const 0) 'upperlimb::UplimbState::*STOPPED*)
        ((= const 1) 'upperlimb::UplimbState::*MOVEJ*)
        ((= const 2) 'upperlimb::UplimbState::*MOVEJ_PATH*)
        ((= const 3) 'upperlimb::UplimbState::*MOVEL_NULLSPACE*)
        ((= const 4) 'upperlimb::UplimbState::*MOVEL*)
        ((= const 5) 'upperlimb::UplimbState::*MOVEL_PATH*)
        ((= const 6) 'upperlimb::UplimbState::*SPEEDJ*)
        ((= const 7) 'upperlimb::UplimbState::*SPEEDL*)
        ((= const 8) 'upperlimb::UplimbState::*SPEED_STOP*)
        ((= const 9) 'upperlimb::UplimbState::*MOVECSVFILE*)
        ((= const 10) 'upperlimb::UplimbState::*MOVEFOURIER*)
        ((= const 11) 'upperlimb::UplimbState::*MOVEJ_SPLINE*)
        ((= const 12) 'upperlimb::UplimbState::*TEACH*)
        ((= const 13) 'upperlimb::UplimbState::*SERVOJ*)
        ((= const 14) 'upperlimb::UplimbState::*SERVOL*)
        ((= const 15) 'upperlimb::UplimbState::*PROTECTED*)
        (t nil)))

(defclass upperlimb::UplimbState
  :super ros::object
  :slots (_header _cmd_num _cmd_name _left_arm_is_singular _right_arm_is_singular _iddp_status ))

(defmethod upperlimb::UplimbState
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:cmd_num __cmd_num) 0)
    ((:cmd_name __cmd_name) "")
    ((:left_arm_is_singular __left_arm_is_singular) nil)
    ((:right_arm_is_singular __right_arm_is_singular) nil)
    ((:iddp_status __iddp_status) nil)
    )
   (send-super :init)
   (setq _header __header)
   (setq _cmd_num (round __cmd_num))
   (setq _cmd_name (string __cmd_name))
   (setq _left_arm_is_singular __left_arm_is_singular)
   (setq _right_arm_is_singular __right_arm_is_singular)
   (setq _iddp_status __iddp_status)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:cmd_num
   (&optional __cmd_num)
   (if __cmd_num (setq _cmd_num __cmd_num)) _cmd_num)
  (:cmd_name
   (&optional __cmd_name)
   (if __cmd_name (setq _cmd_name __cmd_name)) _cmd_name)
  (:left_arm_is_singular
   (&optional (__left_arm_is_singular :null))
   (if (not (eq __left_arm_is_singular :null)) (setq _left_arm_is_singular __left_arm_is_singular)) _left_arm_is_singular)
  (:right_arm_is_singular
   (&optional (__right_arm_is_singular :null))
   (if (not (eq __right_arm_is_singular :null)) (setq _right_arm_is_singular __right_arm_is_singular)) _right_arm_is_singular)
  (:iddp_status
   (&optional (__iddp_status :null))
   (if (not (eq __iddp_status :null)) (setq _iddp_status __iddp_status)) _iddp_status)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; int8 _cmd_num
    1
    ;; string _cmd_name
    4 (length _cmd_name)
    ;; bool _left_arm_is_singular
    1
    ;; bool _right_arm_is_singular
    1
    ;; bool _iddp_status
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; int8 _cmd_num
       (write-byte _cmd_num s)
     ;; string _cmd_name
       (write-long (length _cmd_name) s) (princ _cmd_name s)
     ;; bool _left_arm_is_singular
       (if _left_arm_is_singular (write-byte -1 s) (write-byte 0 s))
     ;; bool _right_arm_is_singular
       (if _right_arm_is_singular (write-byte -1 s) (write-byte 0 s))
     ;; bool _iddp_status
       (if _iddp_status (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; int8 _cmd_num
     (setq _cmd_num (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _cmd_num 127) (setq _cmd_num (- _cmd_num 256)))
   ;; string _cmd_name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _cmd_name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; bool _left_arm_is_singular
     (setq _left_arm_is_singular (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _right_arm_is_singular
     (setq _right_arm_is_singular (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _iddp_status
     (setq _iddp_status (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(setf (get upperlimb::UplimbState :md5sum-) "353d008c2993f0848f6dcf46e3f0190a")
(setf (get upperlimb::UplimbState :datatype-) "upperlimb/UplimbState")
(setf (get upperlimb::UplimbState :definition-)
      "Header header                      # 当前时间戳
int8 cmd_num                       # 当前运行状态码
string cmd_name                    # 当前运行状态名称
bool left_arm_is_singular          # 当前左臂是否奇异
bool right_arm_is_singular         # 当前右臂是否奇异
bool iddp_status                   # iddp链接状态







byte STOPPED=0
byte MOVEJ=1
byte MOVEJ_PATH=2
byte MOVEL_NULLSPACE=3
byte MOVEL=4
byte MOVEL_PATH=5
byte SPEEDJ=6
byte SPEEDL=7
byte SPEED_STOP=8
byte MOVECSVFILE=9
byte MOVEFOURIER=10
byte MOVEJ_SPLINE=11
byte TEACH=12
byte SERVOJ=13
byte SERVOL=14
byte PROTECTED=15


# -----------------------------------------------------------------
# 0为停止状态，
# 1为MOVEJ，
# 2为MOVEJ_PATH，
# 3为MOVEL_NULLSPACE，
# 4为MOVEL， 
# 5为MOVEL_PATH，
# 6为SPEEDJ，
# 7为SPEEDL，
# 8为SPEED_STOP，
# 9为MOVECSVFILE，
# 10为MOVEFOURIER，
# 11为MOVEJ_SPLINE，
# 12为TEACH，
# 13为SERVOJ，
# 14为SERVOL。
# -----------------------------------------------------------------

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

")



(provide :upperlimb/UplimbState "353d008c2993f0848f6dcf46e3f0190a")


