;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::IK)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'IK (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::IK")
  (make-package "UPPERLIMB::IK"))
(unless (find-package "UPPERLIMB::IKREQUEST")
  (make-package "UPPERLIMB::IKREQUEST"))
(unless (find-package "UPPERLIMB::IKRESPONSE")
  (make-package "UPPERLIMB::IKRESPONSE"))

(in-package "ROS")

(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))




(defclass upperlimb::IKRequest
  :super ros::object
  :slots (_pose _q7 _q_init _q_ref _arm_type ))

(defmethod upperlimb::IKRequest
  (:init
   (&key
    ((:pose __pose) (instance geometry_msgs::Pose :init))
    ((:q7 __q7) 0.0)
    ((:q_init __q_init) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:q_ref __q_ref) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:arm_type __arm_type) 0)
    )
   (send-super :init)
   (setq _pose __pose)
   (setq _q7 (float __q7))
   (setq _q_init __q_init)
   (setq _q_ref __q_ref)
   (setq _arm_type (round __arm_type))
   self)
  (:pose
   (&rest __pose)
   (if (keywordp (car __pose))
       (send* _pose __pose)
     (progn
       (if __pose (setq _pose (car __pose)))
       _pose)))
  (:q7
   (&optional __q7)
   (if __q7 (setq _q7 __q7)) _q7)
  (:q_init
   (&optional __q_init)
   (if __q_init (setq _q_init __q_init)) _q_init)
  (:q_ref
   (&optional __q_ref)
   (if __q_ref (setq _q_ref __q_ref)) _q_ref)
  (:arm_type
   (&optional __arm_type)
   (if __arm_type (setq _arm_type __arm_type)) _arm_type)
  (:serialization-length
   ()
   (+
    ;; geometry_msgs/Pose _pose
    (send _pose :serialization-length)
    ;; float64 _q7
    8
    ;; float64[] _q_init
    (* 8    (length _q_init)) 4
    ;; float64[] _q_ref
    (* 8    (length _q_ref)) 4
    ;; int8 _arm_type
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; geometry_msgs/Pose _pose
       (send _pose :serialize s)
     ;; float64 _q7
       (sys::poke _q7 (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64[] _q_init
     (write-long (length _q_init) s)
     (dotimes (i (length _q_init))
       (sys::poke (elt _q_init i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[] _q_ref
     (write-long (length _q_ref) s)
     (dotimes (i (length _q_ref))
       (sys::poke (elt _q_ref i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; int8 _arm_type
       (write-byte _arm_type s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; geometry_msgs/Pose _pose
     (send _pose :deserialize buf ptr-) (incf ptr- (send _pose :serialization-length))
   ;; float64 _q7
     (setq _q7 (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64[] _q_init
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _q_init (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _q_init i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;; float64[] _q_ref
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _q_ref (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _q_ref i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;; int8 _arm_type
     (setq _arm_type (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _arm_type 127) (setq _arm_type (- _arm_type 256)))
   ;;
   self)
  )

(defclass upperlimb::IKResponse
  :super ros::object
  :slots (_success _message _nums _joints _arm_type _phi ))

(defmethod upperlimb::IKResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:nums __nums) 0)
    ((:joints __joints) ())
    ((:arm_type __arm_type) (make-array 0 :initial-element 0 :element-type :integer))
    ((:phi __phi) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _nums (round __nums))
   (setq _joints __joints)
   (setq _arm_type __arm_type)
   (setq _phi __phi)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:nums
   (&optional __nums)
   (if __nums (setq _nums __nums)) _nums)
  (:joints
   (&rest __joints)
   (if (keywordp (car __joints))
       (send* _joints __joints)
     (progn
       (if __joints (setq _joints (car __joints)))
       _joints)))
  (:arm_type
   (&optional __arm_type)
   (if __arm_type (setq _arm_type __arm_type)) _arm_type)
  (:phi
   (&optional __phi)
   (if __phi (setq _phi __phi)) _phi)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; int32 _nums
    4
    ;; upperlimb/Joints[] _joints
    (apply #'+ (send-all _joints :serialization-length)) 4
    ;; int8[] _arm_type
    (* 1    (length _arm_type)) 4
    ;; float64[] _phi
    (* 8    (length _phi)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; int32 _nums
       (write-long _nums s)
     ;; upperlimb/Joints[] _joints
     (write-long (length _joints) s)
     (dolist (elem _joints)
       (send elem :serialize s)
       )
     ;; int8[] _arm_type
     (write-long (length _arm_type) s)
     (dotimes (i (length _arm_type))
       (write-byte (elt _arm_type i) s)
       )
     ;; float64[] _phi
     (write-long (length _phi) s)
     (dotimes (i (length _phi))
       (sys::poke (elt _phi i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; int32 _nums
     (setq _nums (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; upperlimb/Joints[] _joints
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _joints (let (r) (dotimes (i n) (push (instance upperlimb::Joints :init) r)) r))
     (dolist (elem- _joints)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;; int8[] _arm_type
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _arm_type (instantiate integer-vector n))
     (dotimes (i n)
     (setf (elt _arm_type i) (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> (elt _arm_type i) 127) (setf (elt _arm_type i) (- (elt _arm_type i) 256)))
     ))
   ;; float64[] _phi
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _phi (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _phi i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;;
   self)
  )

(defclass upperlimb::IK
  :super ros::object
  :slots ())

(setf (get upperlimb::IK :md5sum-) "2477994b7179f746f7bc1537e8efa32f")
(setf (get upperlimb::IK :datatype-) "upperlimb/IK")
(setf (get upperlimb::IK :request) upperlimb::IKRequest)
(setf (get upperlimb::IK :response) upperlimb::IKResponse)

(defmethod upperlimb::IKRequest
  (:response () (instance upperlimb::IKResponse :init)))

(setf (get upperlimb::IKRequest :md5sum-) "2477994b7179f746f7bc1537e8efa32f")
(setf (get upperlimb::IKRequest :datatype-) "upperlimb/IKRequest")
(setf (get upperlimb::IKRequest :definition-)
      "geometry_msgs/Pose pose           # tcp的位姿       xyz:[m]
float64 q7                        # 第七关节角       [rad]       Deprecated on 1.4.0, 该参数传入不影响实际使用
float64[] q_init                  # 起始关节角                   Add on 1.4.0, 该参数不传入默认使用当前关节位置,建议根据实际情况传入
float64[] q_ref                   # 参考关节角                   Add on 1.4.0, 该参数不传入默认使用当前关节位置,建议根据实际情况传入
int8 arm_type                     # 参与逆解的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg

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
bool success                      # 是否有解
string message                    # 提示信息
int32 nums                        # 解的数量
upperlimb/Joints[] joints         # 关节角          [rad]
int8[] arm_type                   # 对应关节角对应的arm_type编码  Add on 1.4.0
float64[] phi                     # 臂角,索引与逆解后的关节角对应   Deprecated on 1.4.0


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
")

(setf (get upperlimb::IKResponse :md5sum-) "2477994b7179f746f7bc1537e8efa32f")
(setf (get upperlimb::IKResponse :datatype-) "upperlimb/IKResponse")
(setf (get upperlimb::IKResponse :definition-)
      "geometry_msgs/Pose pose           # tcp的位姿       xyz:[m]
float64 q7                        # 第七关节角       [rad]       Deprecated on 1.4.0, 该参数传入不影响实际使用
float64[] q_init                  # 起始关节角                   Add on 1.4.0, 该参数不传入默认使用当前关节位置,建议根据实际情况传入
float64[] q_ref                   # 参考关节角                   Add on 1.4.0, 该参数不传入默认使用当前关节位置,建议根据实际情况传入
int8 arm_type                     # 参与逆解的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg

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
bool success                      # 是否有解
string message                    # 提示信息
int32 nums                        # 解的数量
upperlimb/Joints[] joints         # 关节角          [rad]
int8[] arm_type                   # 对应关节角对应的arm_type编码  Add on 1.4.0
float64[] phi                     # 臂角,索引与逆解后的关节角对应   Deprecated on 1.4.0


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
")



(provide :upperlimb/IK "2477994b7179f746f7bc1537e8efa32f")


