;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::PayLoadSet)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'PayLoadSet (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::PAYLOADSET")
  (make-package "UPPERLIMB::PAYLOADSET"))
(unless (find-package "UPPERLIMB::PAYLOADSETREQUEST")
  (make-package "UPPERLIMB::PAYLOADSETREQUEST"))
(unless (find-package "UPPERLIMB::PAYLOADSETRESPONSE")
  (make-package "UPPERLIMB::PAYLOADSETRESPONSE"))

(in-package "ROS")





(defclass upperlimb::PayLoadSetRequest
  :super ros::object
  :slots (_payload _arm_type ))

(defmethod upperlimb::PayLoadSetRequest
  (:init
   (&key
    ((:payload __payload) (instance upperlimb::PayLoad :init))
    ((:arm_type __arm_type) 0)
    )
   (send-super :init)
   (setq _payload __payload)
   (setq _arm_type (round __arm_type))
   self)
  (:payload
   (&rest __payload)
   (if (keywordp (car __payload))
       (send* _payload __payload)
     (progn
       (if __payload (setq _payload (car __payload)))
       _payload)))
  (:arm_type
   (&optional __arm_type)
   (if __arm_type (setq _arm_type __arm_type)) _arm_type)
  (:serialization-length
   ()
   (+
    ;; upperlimb/PayLoad _payload
    (send _payload :serialization-length)
    ;; int8 _arm_type
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; upperlimb/PayLoad _payload
       (send _payload :serialize s)
     ;; int8 _arm_type
       (write-byte _arm_type s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; upperlimb/PayLoad _payload
     (send _payload :deserialize buf ptr-) (incf ptr- (send _payload :serialization-length))
   ;; int8 _arm_type
     (setq _arm_type (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _arm_type 127) (setq _arm_type (- _arm_type 256)))
   ;;
   self)
  )

(defclass upperlimb::PayLoadSetResponse
  :super ros::object
  :slots (_success _message ))

(defmethod upperlimb::PayLoadSetResponse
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

(defclass upperlimb::PayLoadSet
  :super ros::object
  :slots ())

(setf (get upperlimb::PayLoadSet :md5sum-) "9599171d90445f31bc16153e62a0127c")
(setf (get upperlimb::PayLoadSet :datatype-) "upperlimb/PayLoadSet")
(setf (get upperlimb::PayLoadSet :request) upperlimb::PayLoadSetRequest)
(setf (get upperlimb::PayLoadSet :response) upperlimb::PayLoadSetResponse)

(defmethod upperlimb::PayLoadSetRequest
  (:response () (instance upperlimb::PayLoadSetResponse :init)))

(setf (get upperlimb::PayLoadSetRequest :md5sum-) "9599171d90445f31bc16153e62a0127c")
(setf (get upperlimb::PayLoadSetRequest :datatype-) "upperlimb/PayLoadSetRequest")
(setf (get upperlimb::PayLoadSetRequest :definition-)
      "upperlimb/PayLoad payload              # 负载信息
int8 arm_type                          # 该数据结构只支持左臂或右臂,参考 ArmTypeEnum.msg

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
---
bool success
string message





#* ---------------------
#* | ID | ArmType   | 
#* ---------------------
#* | 1  | LEFT_ARM  | 
#* | 2  | RIGHT_ARM |  
#* | 4  | NECK      |  
#* | 8  | WAIST     |  
#* | 16 | LIFT      |  
#* ----------------------
")

(setf (get upperlimb::PayLoadSetResponse :md5sum-) "9599171d90445f31bc16153e62a0127c")
(setf (get upperlimb::PayLoadSetResponse :datatype-) "upperlimb/PayLoadSetResponse")
(setf (get upperlimb::PayLoadSetResponse :definition-)
      "upperlimb/PayLoad payload              # 负载信息
int8 arm_type                          # 该数据结构只支持左臂或右臂,参考 ArmTypeEnum.msg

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
---
bool success
string message





#* ---------------------
#* | ID | ArmType   | 
#* ---------------------
#* | 1  | LEFT_ARM  | 
#* | 2  | RIGHT_ARM |  
#* | 4  | NECK      |  
#* | 8  | WAIST     |  
#* | 16 | LIFT      |  
#* ----------------------
")



(provide :upperlimb/PayLoadSet "9599171d90445f31bc16153e62a0127c")


