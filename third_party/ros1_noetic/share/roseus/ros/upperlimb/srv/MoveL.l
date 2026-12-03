;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::MoveL)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'MoveL (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::MOVEL")
  (make-package "UPPERLIMB::MOVEL"))
(unless (find-package "UPPERLIMB::MOVELREQUEST")
  (make-package "UPPERLIMB::MOVELREQUEST"))
(unless (find-package "UPPERLIMB::MOVELRESPONSE")
  (make-package "UPPERLIMB::MOVELRESPONSE"))

(in-package "ROS")

(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))




(defclass upperlimb::MoveLRequest
  :super ros::object
  :slots (_pose _v _acc _is_async _arm_type ))

(defmethod upperlimb::MoveLRequest
  (:init
   (&key
    ((:pose __pose) (let (r) (dotimes (i 2) (push (instance geometry_msgs::Pose :init) r)) r))
    ((:v __v) 0.0)
    ((:acc __acc) 0.0)
    ((:is_async __is_async) nil)
    ((:arm_type __arm_type) 0)
    )
   (send-super :init)
   (setq _pose __pose)
   (setq _v (float __v))
   (setq _acc (float __acc))
   (setq _is_async __is_async)
   (setq _arm_type (round __arm_type))
   self)
  (:pose
   (&rest __pose)
   (if (keywordp (car __pose))
       (send* _pose __pose)
     (progn
       (if __pose (setq _pose (car __pose)))
       _pose)))
  (:v
   (&optional __v)
   (if __v (setq _v __v)) _v)
  (:acc
   (&optional __acc)
   (if __acc (setq _acc __acc)) _acc)
  (:is_async
   (&optional (__is_async :null))
   (if (not (eq __is_async :null)) (setq _is_async __is_async)) _is_async)
  (:arm_type
   (&optional __arm_type)
   (if __arm_type (setq _arm_type __arm_type)) _arm_type)
  (:serialization-length
   ()
   (+
    ;; geometry_msgs/Pose[2] _pose
    (apply #'+ (send-all _pose :serialization-length))
    ;; float64 _v
    8
    ;; float64 _acc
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
     ;; geometry_msgs/Pose[2] _pose
     (dolist (elem _pose)
       (send elem :serialize s)
       )
     ;; float64 _v
       (sys::poke _v (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _acc
       (sys::poke _acc (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; bool _is_async
       (if _is_async (write-byte -1 s) (write-byte 0 s))
     ;; int8 _arm_type
       (write-byte _arm_type s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; geometry_msgs/Pose[2] _pose
   (dotimes (i 2)
     (send (elt _pose i) :deserialize buf ptr-) (incf ptr- (send (elt _pose i) :serialization-length))
     )
   ;; float64 _v
     (setq _v (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _acc
     (setq _acc (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; bool _is_async
     (setq _is_async (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; int8 _arm_type
     (setq _arm_type (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _arm_type 127) (setq _arm_type (- _arm_type 256)))
   ;;
   self)
  )

(defclass upperlimb::MoveLResponse
  :super ros::object
  :slots (_success _message ))

(defmethod upperlimb::MoveLResponse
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

(defclass upperlimb::MoveL
  :super ros::object
  :slots ())

(setf (get upperlimb::MoveL :md5sum-) "b76ef52d2f279041cd02d7d551d3f504")
(setf (get upperlimb::MoveL :datatype-) "upperlimb/MoveL")
(setf (get upperlimb::MoveL :request) upperlimb::MoveLRequest)
(setf (get upperlimb::MoveL :response) upperlimb::MoveLResponse)

(defmethod upperlimb::MoveLRequest
  (:response () (instance upperlimb::MoveLResponse :init)))

(setf (get upperlimb::MoveLRequest :md5sum-) "b76ef52d2f279041cd02d7d551d3f504")
(setf (get upperlimb::MoveLRequest :datatype-) "upperlimb/MoveLRequest")
(setf (get upperlimb::MoveLRequest :definition-)
      "geometry_msgs/Pose[2] pose              # 位姿数组,当控制单臂时始终使用索引为0的数据,当控制双臂时索引0为左臂,索引1为右臂    xyz 单位:m
float64 v                               # 最大关节速度  [rad/s]
float64 acc                             # 最大加速度    [rad/s^2]
bool is_async                           # 执行方式 true:立即返回,并且可以被打断;false:阻塞执行,等待执行完成后返回.
int8 arm_type                           # 参与笛卡尔空间规划的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+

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
bool success                            # 执行结果,该结果只反映命令的调用结果,并不能代表动作是否执行到位   
string message                          # 提示信息





# 
# 注意
#   - 基坐标系位于URDF中的第一个连杆的坐标系，左臂末端坐标系位于“TCP_L”，右臂末端坐标系位于“TCP_R”。

")

(setf (get upperlimb::MoveLResponse :md5sum-) "b76ef52d2f279041cd02d7d551d3f504")
(setf (get upperlimb::MoveLResponse :datatype-) "upperlimb/MoveLResponse")
(setf (get upperlimb::MoveLResponse :definition-)
      "geometry_msgs/Pose[2] pose              # 位姿数组,当控制单臂时始终使用索引为0的数据,当控制双臂时索引0为左臂,索引1为右臂    xyz 单位:m
float64 v                               # 最大关节速度  [rad/s]
float64 acc                             # 最大加速度    [rad/s^2]
bool is_async                           # 执行方式 true:立即返回,并且可以被打断;false:阻塞执行,等待执行完成后返回.
int8 arm_type                           # 参与笛卡尔空间规划的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+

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
bool success                            # 执行结果,该结果只反映命令的调用结果,并不能代表动作是否执行到位   
string message                          # 提示信息





# 
# 注意
#   - 基坐标系位于URDF中的第一个连杆的坐标系，左臂末端坐标系位于“TCP_L”，右臂末端坐标系位于“TCP_R”。

")



(provide :upperlimb/MoveL "b76ef52d2f279041cd02d7d551d3f504")


