;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::MoveLByPath)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'MoveLByPath (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::MOVELBYPATH")
  (make-package "UPPERLIMB::MOVELBYPATH"))
(unless (find-package "UPPERLIMB::MOVELBYPATHREQUEST")
  (make-package "UPPERLIMB::MOVELBYPATHREQUEST"))
(unless (find-package "UPPERLIMB::MOVELBYPATHRESPONSE")
  (make-package "UPPERLIMB::MOVELBYPATHRESPONSE"))

(in-package "ROS")

(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))




(defclass upperlimb::MoveLByPathRequest
  :super ros::object
  :slots (_left_arm_path _right_arm_path _time _timestamp _is_async _arm_type ))

(defmethod upperlimb::MoveLByPathRequest
  (:init
   (&key
    ((:left_arm_path __left_arm_path) ())
    ((:right_arm_path __right_arm_path) ())
    ((:time __time) 0.0)
    ((:timestamp __timestamp) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:is_async __is_async) nil)
    ((:arm_type __arm_type) 0)
    )
   (send-super :init)
   (setq _left_arm_path __left_arm_path)
   (setq _right_arm_path __right_arm_path)
   (setq _time (float __time))
   (setq _timestamp __timestamp)
   (setq _is_async __is_async)
   (setq _arm_type (round __arm_type))
   self)
  (:left_arm_path
   (&rest __left_arm_path)
   (if (keywordp (car __left_arm_path))
       (send* _left_arm_path __left_arm_path)
     (progn
       (if __left_arm_path (setq _left_arm_path (car __left_arm_path)))
       _left_arm_path)))
  (:right_arm_path
   (&rest __right_arm_path)
   (if (keywordp (car __right_arm_path))
       (send* _right_arm_path __right_arm_path)
     (progn
       (if __right_arm_path (setq _right_arm_path (car __right_arm_path)))
       _right_arm_path)))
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
    ;; geometry_msgs/Pose[] _left_arm_path
    (apply #'+ (send-all _left_arm_path :serialization-length)) 4
    ;; geometry_msgs/Pose[] _right_arm_path
    (apply #'+ (send-all _right_arm_path :serialization-length)) 4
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
     ;; geometry_msgs/Pose[] _left_arm_path
     (write-long (length _left_arm_path) s)
     (dolist (elem _left_arm_path)
       (send elem :serialize s)
       )
     ;; geometry_msgs/Pose[] _right_arm_path
     (write-long (length _right_arm_path) s)
     (dolist (elem _right_arm_path)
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
   ;; geometry_msgs/Pose[] _left_arm_path
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _left_arm_path (let (r) (dotimes (i n) (push (instance geometry_msgs::Pose :init) r)) r))
     (dolist (elem- _left_arm_path)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;; geometry_msgs/Pose[] _right_arm_path
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _right_arm_path (let (r) (dotimes (i n) (push (instance geometry_msgs::Pose :init) r)) r))
     (dolist (elem- _right_arm_path)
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

(defclass upperlimb::MoveLByPathResponse
  :super ros::object
  :slots (_success _message ))

(defmethod upperlimb::MoveLByPathResponse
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

(defclass upperlimb::MoveLByPath
  :super ros::object
  :slots ())

(setf (get upperlimb::MoveLByPath :md5sum-) "873f41e5f1e990d9cb6b45548e8191b9")
(setf (get upperlimb::MoveLByPath :datatype-) "upperlimb/MoveLByPath")
(setf (get upperlimb::MoveLByPath :request) upperlimb::MoveLByPathRequest)
(setf (get upperlimb::MoveLByPath :response) upperlimb::MoveLByPathResponse)

(defmethod upperlimb::MoveLByPathRequest
  (:response () (instance upperlimb::MoveLByPathResponse :init)))

(setf (get upperlimb::MoveLByPathRequest :md5sum-) "873f41e5f1e990d9cb6b45548e8191b9")
(setf (get upperlimb::MoveLByPathRequest :datatype-) "upperlimb/MoveLByPathRequest")
(setf (get upperlimb::MoveLByPathRequest :definition-)
      "geometry_msgs/Pose[] left_arm_path              # 位姿数组,当控制单臂时始终使用索引为0的数据,当控制双臂时索引0为左臂,索引1为右臂 
geometry_msgs/Pose[] right_arm_path             # 位姿数组,当控制单臂时始终使用索引为0的数据,当控制双臂时索引0为左臂,索引1为右臂 
float64 time                                    # 运行总时间 [s]    当指定总时间时 忽略时间戳参数
float64[] timestamp                             # 每一个关节角路径对应的时间戳 [s]
bool is_async                                   # 是否同步运行
int8 arm_type                                   # 参与笛卡尔空间规划的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+

================================================================================
MSG: geometry_msgs/Pose
# A representation of pose in free space, composed of position and orientation. 
Point position
Quaternion orientation

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

================================================================================
MSG: geometry_msgs/Quaternion
# This represents an orientation in free space in quaternion form.

float64 x
float64 y
float64 z
float64 w
---
bool success
string message
")

(setf (get upperlimb::MoveLByPathResponse :md5sum-) "873f41e5f1e990d9cb6b45548e8191b9")
(setf (get upperlimb::MoveLByPathResponse :datatype-) "upperlimb/MoveLByPathResponse")
(setf (get upperlimb::MoveLByPathResponse :definition-)
      "geometry_msgs/Pose[] left_arm_path              # 位姿数组,当控制单臂时始终使用索引为0的数据,当控制双臂时索引0为左臂,索引1为右臂 
geometry_msgs/Pose[] right_arm_path             # 位姿数组,当控制单臂时始终使用索引为0的数据,当控制双臂时索引0为左臂,索引1为右臂 
float64 time                                    # 运行总时间 [s]    当指定总时间时 忽略时间戳参数
float64[] timestamp                             # 每一个关节角路径对应的时间戳 [s]
bool is_async                                   # 是否同步运行
int8 arm_type                                   # 参与笛卡尔空间规划的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+

================================================================================
MSG: geometry_msgs/Pose
# A representation of pose in free space, composed of position and orientation. 
Point position
Quaternion orientation

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

================================================================================
MSG: geometry_msgs/Quaternion
# This represents an orientation in free space in quaternion form.

float64 x
float64 y
float64 z
float64 w
---
bool success
string message
")



(provide :upperlimb/MoveLByPath "873f41e5f1e990d9cb6b45548e8191b9")


