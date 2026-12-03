;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::PayLoadGet)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'PayLoadGet (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::PAYLOADGET")
  (make-package "UPPERLIMB::PAYLOADGET"))
(unless (find-package "UPPERLIMB::PAYLOADGETREQUEST")
  (make-package "UPPERLIMB::PAYLOADGETREQUEST"))
(unless (find-package "UPPERLIMB::PAYLOADGETRESPONSE")
  (make-package "UPPERLIMB::PAYLOADGETRESPONSE"))

(in-package "ROS")





(defclass upperlimb::PayLoadGetRequest
  :super ros::object
  :slots (_arm_type ))

(defmethod upperlimb::PayLoadGetRequest
  (:init
   (&key
    ((:arm_type __arm_type) 0)
    )
   (send-super :init)
   (setq _arm_type (round __arm_type))
   self)
  (:arm_type
   (&optional __arm_type)
   (if __arm_type (setq _arm_type __arm_type)) _arm_type)
  (:serialization-length
   ()
   (+
    ;; int8 _arm_type
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int8 _arm_type
       (write-byte _arm_type s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int8 _arm_type
     (setq _arm_type (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _arm_type 127) (setq _arm_type (- _arm_type 256)))
   ;;
   self)
  )

(defclass upperlimb::PayLoadGetResponse
  :super ros::object
  :slots (_success _message _payload ))

(defmethod upperlimb::PayLoadGetResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:payload __payload) (instance upperlimb::PayLoad :init))
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _payload __payload)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:payload
   (&rest __payload)
   (if (keywordp (car __payload))
       (send* _payload __payload)
     (progn
       (if __payload (setq _payload (car __payload)))
       _payload)))
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; upperlimb/PayLoad _payload
    (send _payload :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; upperlimb/PayLoad _payload
       (send _payload :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; upperlimb/PayLoad _payload
     (send _payload :deserialize buf ptr-) (incf ptr- (send _payload :serialization-length))
   ;;
   self)
  )

(defclass upperlimb::PayLoadGet
  :super ros::object
  :slots ())

(setf (get upperlimb::PayLoadGet :md5sum-) "8da2659085de0fd141e4f7883e9dcb99")
(setf (get upperlimb::PayLoadGet :datatype-) "upperlimb/PayLoadGet")
(setf (get upperlimb::PayLoadGet :request) upperlimb::PayLoadGetRequest)
(setf (get upperlimb::PayLoadGet :response) upperlimb::PayLoadGetResponse)

(defmethod upperlimb::PayLoadGetRequest
  (:response () (instance upperlimb::PayLoadGetResponse :init)))

(setf (get upperlimb::PayLoadGetRequest :md5sum-) "8da2659085de0fd141e4f7883e9dcb99")
(setf (get upperlimb::PayLoadGetRequest :datatype-) "upperlimb/PayLoadGetRequest")
(setf (get upperlimb::PayLoadGetRequest :definition-)
      "int8 arm_type                          # 机器人身体部位。 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg
---
bool success
string message
upperlimb/PayLoad payload              # 负载信息






#* ---------------------
#* | ID | ArmType   | 
#* ---------------------
#* | 1  | LEFT_ARM  | 
#* | 2  | RIGHT_ARM |  
#* | 4  | NECK      |  
#* | 8  | WAIST     |  
#* | 16 | LIFT      |  
#* ----------------------

================================================================================
MSG: upperlimb/PayLoad
float64 mass              # 负载质量  unit:kg
geometry_msgs/Point cog   # 负载质心位置（x,y,z）（末端坐标系为参考） unit:m
================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z
")

(setf (get upperlimb::PayLoadGetResponse :md5sum-) "8da2659085de0fd141e4f7883e9dcb99")
(setf (get upperlimb::PayLoadGetResponse :datatype-) "upperlimb/PayLoadGetResponse")
(setf (get upperlimb::PayLoadGetResponse :definition-)
      "int8 arm_type                          # 机器人身体部位。 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg
---
bool success
string message
upperlimb/PayLoad payload              # 负载信息






#* ---------------------
#* | ID | ArmType   | 
#* ---------------------
#* | 1  | LEFT_ARM  | 
#* | 2  | RIGHT_ARM |  
#* | 4  | NECK      |  
#* | 8  | WAIST     |  
#* | 16 | LIFT      |  
#* ----------------------

================================================================================
MSG: upperlimb/PayLoad
float64 mass              # 负载质量  unit:kg
geometry_msgs/Point cog   # 负载质心位置（x,y,z）（末端坐标系为参考） unit:m
================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z
")



(provide :upperlimb/PayLoadGet "8da2659085de0fd141e4f7883e9dcb99")


