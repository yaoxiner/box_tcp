;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::Servo)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'Servo (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::SERVO")
  (make-package "UPPERLIMB::SERVO"))
(unless (find-package "UPPERLIMB::SERVOREQUEST")
  (make-package "UPPERLIMB::SERVOREQUEST"))
(unless (find-package "UPPERLIMB::SERVORESPONSE")
  (make-package "UPPERLIMB::SERVORESPONSE"))

(in-package "ROS")





(defclass upperlimb::ServoRequest
  :super ros::object
  :slots (_v _acc _time _lookahead_time _gain _arm_type ))

(defmethod upperlimb::ServoRequest
  (:init
   (&key
    ((:v __v) 0.0)
    ((:acc __acc) 0.0)
    ((:time __time) 0.0)
    ((:lookahead_time __lookahead_time) 0.0)
    ((:gain __gain) 0)
    ((:arm_type __arm_type) 0)
    )
   (send-super :init)
   (setq _v (float __v))
   (setq _acc (float __acc))
   (setq _time (float __time))
   (setq _lookahead_time (float __lookahead_time))
   (setq _gain (round __gain))
   (setq _arm_type (round __arm_type))
   self)
  (:v
   (&optional __v)
   (if __v (setq _v __v)) _v)
  (:acc
   (&optional __acc)
   (if __acc (setq _acc __acc)) _acc)
  (:time
   (&optional __time)
   (if __time (setq _time __time)) _time)
  (:lookahead_time
   (&optional __lookahead_time)
   (if __lookahead_time (setq _lookahead_time __lookahead_time)) _lookahead_time)
  (:gain
   (&optional __gain)
   (if __gain (setq _gain __gain)) _gain)
  (:arm_type
   (&optional __arm_type)
   (if __arm_type (setq _arm_type __arm_type)) _arm_type)
  (:serialization-length
   ()
   (+
    ;; float64 _v
    8
    ;; float64 _acc
    8
    ;; float64 _time
    8
    ;; float64 _lookahead_time
    8
    ;; int32 _gain
    4
    ;; int8 _arm_type
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _v
       (sys::poke _v (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _acc
       (sys::poke _acc (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _time
       (sys::poke _time (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _lookahead_time
       (sys::poke _lookahead_time (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; int32 _gain
       (write-long _gain s)
     ;; int8 _arm_type
       (write-byte _arm_type s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _v
     (setq _v (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _acc
     (setq _acc (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _time
     (setq _time (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _lookahead_time
     (setq _lookahead_time (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; int32 _gain
     (setq _gain (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int8 _arm_type
     (setq _arm_type (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _arm_type 127) (setq _arm_type (- _arm_type 256)))
   ;;
   self)
  )

(defclass upperlimb::ServoResponse
  :super ros::object
  :slots (_success _message ))

(defmethod upperlimb::ServoResponse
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

(defclass upperlimb::Servo
  :super ros::object
  :slots ())

(setf (get upperlimb::Servo :md5sum-) "992cf4ddc47238255c568b8d81b1aac2")
(setf (get upperlimb::Servo :datatype-) "upperlimb/Servo")
(setf (get upperlimb::Servo :request) upperlimb::ServoRequest)
(setf (get upperlimb::Servo :response) upperlimb::ServoResponse)

(defmethod upperlimb::ServoRequest
  (:response () (instance upperlimb::ServoResponse :init)))

(setf (get upperlimb::ServoRequest :md5sum-) "992cf4ddc47238255c568b8d81b1aac2")
(setf (get upperlimb::ServoRequest :datatype-) "upperlimb/ServoRequest")
(setf (get upperlimb::ServoRequest :definition-)
      "float64 v                       # 最大速度, 最大速度，此版本无效，默认写入0.0。  [rad/s]
float64 acc                     # 最大加速度，此版本无效，默认写入0.0。 [rad/s^2]
float64 time                    # 执行时间, 间隔点之间的运行时间        [s]
float64 lookahead_time          # 前瞻时间, 此版本无效, 默认写入0.2     [s]
int32 gain                      # 位置跟踪参数，该参数越大，跟踪越慢，超调量越小，范围[100, 1000]
int8 arm_type                   # 机器人身体部位。 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg
---
bool success
string message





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

(setf (get upperlimb::ServoResponse :md5sum-) "992cf4ddc47238255c568b8d81b1aac2")
(setf (get upperlimb::ServoResponse :datatype-) "upperlimb/ServoResponse")
(setf (get upperlimb::ServoResponse :definition-)
      "float64 v                       # 最大速度, 最大速度，此版本无效，默认写入0.0。  [rad/s]
float64 acc                     # 最大加速度，此版本无效，默认写入0.0。 [rad/s^2]
float64 time                    # 执行时间, 间隔点之间的运行时间        [s]
float64 lookahead_time          # 前瞻时间, 此版本无效, 默认写入0.2     [s]
int32 gain                      # 位置跟踪参数，该参数越大，跟踪越慢，超调量越小，范围[100, 1000]
int8 arm_type                   # 机器人身体部位。 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg
---
bool success
string message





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



(provide :upperlimb/Servo "992cf4ddc47238255c568b8d81b1aac2")


