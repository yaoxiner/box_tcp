;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::MoveJByPath)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'MoveJByPath (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::MOVEJBYPATH")
  (make-package "UPPERLIMB::MOVEJBYPATH"))
(unless (find-package "UPPERLIMB::MOVEJBYPATHREQUEST")
  (make-package "UPPERLIMB::MOVEJBYPATHREQUEST"))
(unless (find-package "UPPERLIMB::MOVEJBYPATHRESPONSE")
  (make-package "UPPERLIMB::MOVEJBYPATHRESPONSE"))

(in-package "ROS")





(defclass upperlimb::MoveJByPathRequest
  :super ros::object
  :slots (_path _time _timestamp _is_async _arm_type ))

(defmethod upperlimb::MoveJByPathRequest
  (:init
   (&key
    ((:path __path) ())
    ((:time __time) 0.0)
    ((:timestamp __timestamp) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:is_async __is_async) nil)
    ((:arm_type __arm_type) 0)
    )
   (send-super :init)
   (setq _path __path)
   (setq _time (float __time))
   (setq _timestamp __timestamp)
   (setq _is_async __is_async)
   (setq _arm_type (round __arm_type))
   self)
  (:path
   (&rest __path)
   (if (keywordp (car __path))
       (send* _path __path)
     (progn
       (if __path (setq _path (car __path)))
       _path)))
  (:time
   (&optional __time)
   (if __time (setq _time __time)) _time)
  (:timestamp
   (&optional __timestamp)
   (if __timestamp (setq _timestamp __timestamp)) _timestamp)
  (:is_async
   (&optional (__is_async :null))
   (if (not (eq __is_async :null)) (setq _is_async __is_async)) _is_async)
  (:arm_type
   (&optional __arm_type)
   (if __arm_type (setq _arm_type __arm_type)) _arm_type)
  (:serialization-length
   ()
   (+
    ;; upperlimb/Joints[] _path
    (apply #'+ (send-all _path :serialization-length)) 4
    ;; float64 _time
    8
    ;; float64[] _timestamp
    (* 8    (length _timestamp)) 4
    ;; bool _is_async
    1
    ;; int8 _arm_type
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; upperlimb/Joints[] _path
     (write-long (length _path) s)
     (dolist (elem _path)
       (send elem :serialize s)
       )
     ;; float64 _time
       (sys::poke _time (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64[] _timestamp
     (write-long (length _timestamp) s)
     (dotimes (i (length _timestamp))
       (sys::poke (elt _timestamp i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; bool _is_async
       (if _is_async (write-byte -1 s) (write-byte 0 s))
     ;; int8 _arm_type
       (write-byte _arm_type s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; upperlimb/Joints[] _path
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _path (let (r) (dotimes (i n) (push (instance upperlimb::Joints :init) r)) r))
     (dolist (elem- _path)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;; float64 _time
     (setq _time (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64[] _timestamp
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _timestamp (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _timestamp i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;; bool _is_async
     (setq _is_async (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; int8 _arm_type
     (setq _arm_type (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _arm_type 127) (setq _arm_type (- _arm_type 256)))
   ;;
   self)
  )

(defclass upperlimb::MoveJByPathResponse
  :super ros::object
  :slots (_success _message ))

(defmethod upperlimb::MoveJByPathResponse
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

(defclass upperlimb::MoveJByPath
  :super ros::object
  :slots ())

(setf (get upperlimb::MoveJByPath :md5sum-) "770d852aa850e89cfe3cbfedf0336e3a")
(setf (get upperlimb::MoveJByPath :datatype-) "upperlimb/MoveJByPath")
(setf (get upperlimb::MoveJByPath :request) upperlimb::MoveJByPathRequest)
(setf (get upperlimb::MoveJByPath :response) upperlimb::MoveJByPathResponse)

(defmethod upperlimb::MoveJByPathRequest
  (:response () (instance upperlimb::MoveJByPathResponse :init)))

(setf (get upperlimb::MoveJByPathRequest :md5sum-) "770d852aa850e89cfe3cbfedf0336e3a")
(setf (get upperlimb::MoveJByPathRequest :datatype-) "upperlimb/MoveJByPathRequest")
(setf (get upperlimb::MoveJByPathRequest :definition-)
      "upperlimb/Joints[] path               # 关节角路径,
float64 time                          # 运行总时间。  [s]    到达最后一个路径点所需的时间. 当指定总时间时 忽略时间戳参数
float64[] timestamp                   # 时间戳。     [s]    每一个关节角路径对应的时间戳
bool is_async                         # 是否同步运行
int8 arm_type                         # 机器人身体部位。 仅当使用全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg

================================================================================
MSG: upperlimb/Joints
float64[] joint         # 关节数据. 不同机型不同type对应的数据长度见下表     单位:[rad]




#* robot model - arm type joint data length
#* ------------------------------------------------
#* | ID | ArmType   | WA1 | U1 | I2 | WA2 |
#* ------------------------------------------------
#* | 1  | LEFT_ARM  |  7  | 7  | 7  |  8  |
#* | 2  | RIGHT_ARM |  7  | 7  | 7  |  8  |
#* | 4  | NECK      |  2  | 2  | 2  |  2  |
#* | 8  | WAIST     |  2  | 1  | 2  |  4  |
#* | 16 | LIFT      |  1  | 0  | 0  |  0  |
---
bool success                          # 执行结果,该结果只反映命令的调用结果,并不能代表动作是否执行到位   
string message                        # 提示信息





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

(setf (get upperlimb::MoveJByPathResponse :md5sum-) "770d852aa850e89cfe3cbfedf0336e3a")
(setf (get upperlimb::MoveJByPathResponse :datatype-) "upperlimb/MoveJByPathResponse")
(setf (get upperlimb::MoveJByPathResponse :definition-)
      "upperlimb/Joints[] path               # 关节角路径,
float64 time                          # 运行总时间。  [s]    到达最后一个路径点所需的时间. 当指定总时间时 忽略时间戳参数
float64[] timestamp                   # 时间戳。     [s]    每一个关节角路径对应的时间戳
bool is_async                         # 是否同步运行
int8 arm_type                         # 机器人身体部位。 仅当使用全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg

================================================================================
MSG: upperlimb/Joints
float64[] joint         # 关节数据. 不同机型不同type对应的数据长度见下表     单位:[rad]




#* robot model - arm type joint data length
#* ------------------------------------------------
#* | ID | ArmType   | WA1 | U1 | I2 | WA2 |
#* ------------------------------------------------
#* | 1  | LEFT_ARM  |  7  | 7  | 7  |  8  |
#* | 2  | RIGHT_ARM |  7  | 7  | 7  |  8  |
#* | 4  | NECK      |  2  | 2  | 2  |  2  |
#* | 8  | WAIST     |  2  | 1  | 2  |  4  |
#* | 16 | LIFT      |  1  | 0  | 0  |  0  |
---
bool success                          # 执行结果,该结果只反映命令的调用结果,并不能代表动作是否执行到位   
string message                        # 提示信息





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



(provide :upperlimb/MoveJByPath "770d852aa850e89cfe3cbfedf0336e3a")


