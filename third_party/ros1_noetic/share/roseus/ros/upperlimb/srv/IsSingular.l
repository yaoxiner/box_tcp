;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::IsSingular)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'IsSingular (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::ISSINGULAR")
  (make-package "UPPERLIMB::ISSINGULAR"))
(unless (find-package "UPPERLIMB::ISSINGULARREQUEST")
  (make-package "UPPERLIMB::ISSINGULARREQUEST"))
(unless (find-package "UPPERLIMB::ISSINGULARRESPONSE")
  (make-package "UPPERLIMB::ISSINGULARRESPONSE"))

(in-package "ROS")





(defclass upperlimb::IsSingularRequest
  :super ros::object
  :slots (_joints _arm_type ))

(defmethod upperlimb::IsSingularRequest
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

(defclass upperlimb::IsSingularResponse
  :super ros::object
  :slots (_success _message _is_singular ))

(defmethod upperlimb::IsSingularResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:is_singular __is_singular) nil)
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _is_singular __is_singular)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:is_singular
   (&optional (__is_singular :null))
   (if (not (eq __is_singular :null)) (setq _is_singular __is_singular)) _is_singular)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; bool _is_singular
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; bool _is_singular
       (if _is_singular (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; bool _is_singular
     (setq _is_singular (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass upperlimb::IsSingular
  :super ros::object
  :slots ())

(setf (get upperlimb::IsSingular :md5sum-) "e9f2bdd7acd291d53796d48ba441ff1d")
(setf (get upperlimb::IsSingular :datatype-) "upperlimb/IsSingular")
(setf (get upperlimb::IsSingular :request) upperlimb::IsSingularRequest)
(setf (get upperlimb::IsSingular :response) upperlimb::IsSingularResponse)

(defmethod upperlimb::IsSingularRequest
  (:response () (instance upperlimb::IsSingularResponse :init)))

(setf (get upperlimb::IsSingularRequest :md5sum-) "e9f2bdd7acd291d53796d48ba441ff1d")
(setf (get upperlimb::IsSingularRequest :datatype-) "upperlimb/IsSingularRequest")
(setf (get upperlimb::IsSingularRequest :definition-)
      "float64[] joints                     # 手臂关节数据      [rad]
int8 arm_type                        # 参与笛卡尔空间规划的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+
---
bool success
string message
bool is_singular                     # 请求的手臂关节是否在奇异位置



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

(setf (get upperlimb::IsSingularResponse :md5sum-) "e9f2bdd7acd291d53796d48ba441ff1d")
(setf (get upperlimb::IsSingularResponse :datatype-) "upperlimb/IsSingularResponse")
(setf (get upperlimb::IsSingularResponse :definition-)
      "float64[] joints                     # 手臂关节数据      [rad]
int8 arm_type                        # 参与笛卡尔空间规划的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+
---
bool success
string message
bool is_singular                     # 请求的手臂关节是否在奇异位置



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



(provide :upperlimb/IsSingular "e9f2bdd7acd291d53796d48ba441ff1d")


