;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::FK)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'FK (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::FK")
  (make-package "UPPERLIMB::FK"))
(unless (find-package "UPPERLIMB::FKREQUEST")
  (make-package "UPPERLIMB::FKREQUEST"))
(unless (find-package "UPPERLIMB::FKRESPONSE")
  (make-package "UPPERLIMB::FKRESPONSE"))

(in-package "ROS")



(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))


(defclass upperlimb::FKRequest
  :super ros::object
  :slots (_joints _arm_type ))

(defmethod upperlimb::FKRequest
  (:init
   (&key
    ((:joints __joints) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:arm_type __arm_type) 0)
    )
   (send-super :init)
   (setq _joints __joints)
   (setq _arm_type (round __arm_type))
   self)
  (:joints
   (&optional __joints)
   (if __joints (setq _joints __joints)) _joints)
  (:arm_type
   (&optional __arm_type)
   (if __arm_type (setq _arm_type __arm_type)) _arm_type)
  (:serialization-length
   ()
   (+
    ;; float64[] _joints
    (* 8    (length _joints)) 4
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
   ;; int8 _arm_type
     (setq _arm_type (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _arm_type 127) (setq _arm_type (- _arm_type 256)))
   ;;
   self)
  )

(defclass upperlimb::FKResponse
  :super ros::object
  :slots (_success _message _pose _pose_array ))

(defmethod upperlimb::FKResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:pose __pose) (instance geometry_msgs::Pose :init))
    ((:pose_array __pose_array) ())
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _pose __pose)
   (setq _pose_array __pose_array)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:pose
   (&rest __pose)
   (if (keywordp (car __pose))
       (send* _pose __pose)
     (progn
       (if __pose (setq _pose (car __pose)))
       _pose)))
  (:pose_array
   (&rest __pose_array)
   (if (keywordp (car __pose_array))
       (send* _pose_array __pose_array)
     (progn
       (if __pose_array (setq _pose_array (car __pose_array)))
       _pose_array)))
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; geometry_msgs/Pose _pose
    (send _pose :serialization-length)
    ;; geometry_msgs/Pose[] _pose_array
    (apply #'+ (send-all _pose_array :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; geometry_msgs/Pose _pose
       (send _pose :serialize s)
     ;; geometry_msgs/Pose[] _pose_array
     (write-long (length _pose_array) s)
     (dolist (elem _pose_array)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; geometry_msgs/Pose _pose
     (send _pose :deserialize buf ptr-) (incf ptr- (send _pose :serialization-length))
   ;; geometry_msgs/Pose[] _pose_array
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _pose_array (let (r) (dotimes (i n) (push (instance geometry_msgs::Pose :init) r)) r))
     (dolist (elem- _pose_array)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(defclass upperlimb::FK
  :super ros::object
  :slots ())

(setf (get upperlimb::FK :md5sum-) "7032c927edd95e29e7a70d64459c964b")
(setf (get upperlimb::FK :datatype-) "upperlimb/FK")
(setf (get upperlimb::FK :request) upperlimb::FKRequest)
(setf (get upperlimb::FK :response) upperlimb::FKResponse)

(defmethod upperlimb::FKRequest
  (:response () (instance upperlimb::FKResponse :init)))

(setf (get upperlimb::FKRequest :md5sum-) "7032c927edd95e29e7a70d64459c964b")
(setf (get upperlimb::FKRequest :datatype-) "upperlimb/FKRequest")
(setf (get upperlimb::FKRequest :definition-)
      "float64[] joints                # 关节角       [rad]
int8 arm_type                   # 参与笛卡尔空间规划的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+
---
bool success
string message
geometry_msgs/Pose pose         # tcp的位姿     xyz:[m]
geometry_msgs/Pose[] pose_array # 对应的位姿数组  xyz:[m] 仅当全身控制时在pose_array中返回数据,当指定的armtype为多部位时,该数组对应各个部位的pose



# 关节角需要补全所有的数据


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
")

(setf (get upperlimb::FKResponse :md5sum-) "7032c927edd95e29e7a70d64459c964b")
(setf (get upperlimb::FKResponse :datatype-) "upperlimb/FKResponse")
(setf (get upperlimb::FKResponse :definition-)
      "float64[] joints                # 关节角       [rad]
int8 arm_type                   # 参与笛卡尔空间规划的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+
---
bool success
string message
geometry_msgs/Pose pose         # tcp的位姿     xyz:[m]
geometry_msgs/Pose[] pose_array # 对应的位姿数组  xyz:[m] 仅当全身控制时在pose_array中返回数据,当指定的armtype为多部位时,该数组对应各个部位的pose



# 关节角需要补全所有的数据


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
")



(provide :upperlimb/FK "7032c927edd95e29e7a70d64459c964b")


