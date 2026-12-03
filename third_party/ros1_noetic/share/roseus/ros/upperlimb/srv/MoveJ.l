;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::MoveJ)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'MoveJ (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::MOVEJ")
  (make-package "UPPERLIMB::MOVEJ"))
(unless (find-package "UPPERLIMB::MOVEJREQUEST")
  (make-package "UPPERLIMB::MOVEJREQUEST"))
(unless (find-package "UPPERLIMB::MOVEJRESPONSE")
  (make-package "UPPERLIMB::MOVEJRESPONSE"))

(in-package "ROS")





(defclass upperlimb::MoveJRequest
  :super ros::object
  :slots (_joints _v _acc _t _is_async _arm_type ))

(defmethod upperlimb::MoveJRequest
  (:init
   (&key
    ((:joints __joints) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:v __v) 0.0)
    ((:acc __acc) 0.0)
    ((:t __t) 0.0)
    ((:is_async __is_async) nil)
    ((:arm_type __arm_type) 0)
    )
   (send-super :init)
   (setq _joints __joints)
   (setq _v (float __v))
   (setq _acc (float __acc))
   (setq _t (float __t))
   (setq _is_async __is_async)
   (setq _arm_type (round __arm_type))
   self)
  (:joints
   (&optional __joints)
   (if __joints (setq _joints __joints)) _joints)
  (:v
   (&optional __v)
   (if __v (setq _v __v)) _v)
  (:acc
   (&optional __acc)
   (if __acc (setq _acc __acc)) _acc)
  (:t
   (&optional __t)
   (if __t (setq _t __t)) _t)
  (:is_async
   (&optional (__is_async :null))
   (if (not (eq __is_async :null)) (setq _is_async __is_async)) _is_async)
  (:arm_type
   (&optional __arm_type)
   (if __arm_type (setq _arm_type __arm_type)) _arm_type)
  (:serialization-length
   ()
   (+
    ;; float64[] _joints
    (* 8    (length _joints)) 4
    ;; float64 _v
    8
    ;; float64 _acc
    8
    ;; float64 _t
    8
    ;; bool _is_async
    1
    ;; int8 _arm_type
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64[] _joints
     (write-long (length _joints) s)
     (dotimes (i (length _joints))
       (sys::poke (elt _joints i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64 _v
       (sys::poke _v (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _acc
       (sys::poke _acc (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _t
       (sys::poke _t (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; bool _is_async
       (if _is_async (write-byte -1 s) (write-byte 0 s))
     ;; int8 _arm_type
       (write-byte _arm_type s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64[] _joints
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _joints (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _joints i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;; float64 _v
     (setq _v (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _acc
     (setq _acc (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _t
     (setq _t (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; bool _is_async
     (setq _is_async (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; int8 _arm_type
     (setq _arm_type (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _arm_type 127) (setq _arm_type (- _arm_type 256)))
   ;;
   self)
  )

(defclass upperlimb::MoveJResponse
  :super ros::object
  :slots (_success _message ))

(defmethod upperlimb::MoveJResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass upperlimb::MoveJ
  :super ros::object
  :slots ())

(setf (get upperlimb::MoveJ :md5sum-) "38f1681aa87b271456debfce30cfbc09")
(setf (get upperlimb::MoveJ :datatype-) "upperlimb/MoveJ")
(setf (get upperlimb::MoveJ :request) upperlimb::MoveJRequest)
(setf (get upperlimb::MoveJ :response) upperlimb::MoveJResponse)

(defmethod upperlimb::MoveJRequest
  (:response () (instance upperlimb::MoveJResponse :init)))

(setf (get upperlimb::MoveJRequest :md5sum-) "38f1681aa87b271456debfce30cfbc09")
(setf (get upperlimb::MoveJRequest :datatype-) "upperlimb/MoveJRequest")
(setf (get upperlimb::MoveJRequest :definition-)
      "float64[] joints                       # 关节数据,对应的关节数据维度,详情参考下方  [rad]
float64 v                              # 最大速度    [rad/s]
float64 acc                            # 最大加速度  [rad/s^2]
float64 t                              # 从当前位置到目标位置的总时长;当给定该参数的时候,忽略v和acc参数.    [s]
bool is_async                          # 执行方式 true:立即返回,并且可以被打断;false:阻塞执行,等待执行完成后返回.
int8 arm_type                          # 机器人身体部位。 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg
---
bool success                            # 执行结果,该结果只反映命令的调用结果,并不能代表动作是否执行到位   
string message                          # 提示信息




#* robot model - arm type joint data length
#* ------------------------------------------------
#* | ID | ArmType   | WA1 | U1 | I2 | WA2 |
#* ------------------------------------------------
#* | 1  | LEFT_ARM  |  7  | 7  | 7  |  8  |
#* | 2  | RIGHT_ARM |  7  | 7  | 7  |  8  |
#* | 4  | NECK      |  2  | 2  | 2  |  2  |
#* | 8  | WAIST     |  2  | 1  | 2  |  4  |
#* | 16 | LIFT      |  1  | 0  | 0  |  0  |
#* ------------------------------------------------
")

(setf (get upperlimb::MoveJResponse :md5sum-) "38f1681aa87b271456debfce30cfbc09")
(setf (get upperlimb::MoveJResponse :datatype-) "upperlimb/MoveJResponse")
(setf (get upperlimb::MoveJResponse :definition-)
      "float64[] joints                       # 关节数据,对应的关节数据维度,详情参考下方  [rad]
float64 v                              # 最大速度    [rad/s]
float64 acc                            # 最大加速度  [rad/s^2]
float64 t                              # 从当前位置到目标位置的总时长;当给定该参数的时候,忽略v和acc参数.    [s]
bool is_async                          # 执行方式 true:立即返回,并且可以被打断;false:阻塞执行,等待执行完成后返回.
int8 arm_type                          # 机器人身体部位。 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg
---
bool success                            # 执行结果,该结果只反映命令的调用结果,并不能代表动作是否执行到位   
string message                          # 提示信息




#* robot model - arm type joint data length
#* ------------------------------------------------
#* | ID | ArmType   | WA1 | U1 | I2 | WA2 |
#* ------------------------------------------------
#* | 1  | LEFT_ARM  |  7  | 7  | 7  |  8  |
#* | 2  | RIGHT_ARM |  7  | 7  | 7  |  8  |
#* | 4  | NECK      |  2  | 2  | 2  |  2  |
#* | 8  | WAIST     |  2  | 1  | 2  |  4  |
#* | 16 | LIFT      |  1  | 0  | 0  |  0  |
#* ------------------------------------------------
")



(provide :upperlimb/MoveJ "38f1681aa87b271456debfce30cfbc09")


