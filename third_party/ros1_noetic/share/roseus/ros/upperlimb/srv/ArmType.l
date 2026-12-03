;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::ArmType)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'ArmType (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::ARMTYPE")
  (make-package "UPPERLIMB::ARMTYPE"))
(unless (find-package "UPPERLIMB::ARMTYPEREQUEST")
  (make-package "UPPERLIMB::ARMTYPEREQUEST"))
(unless (find-package "UPPERLIMB::ARMTYPERESPONSE")
  (make-package "UPPERLIMB::ARMTYPERESPONSE"))

(in-package "ROS")





(intern "*LEFT_ARM*" (find-package "UPPERLIMB::ARMTYPEREQUEST"))
(shadow '*LEFT_ARM* (find-package "UPPERLIMB::ARMTYPEREQUEST"))
(defconstant upperlimb::ArmTypeRequest::*LEFT_ARM* 1)
(intern "*RIGHT_ARM*" (find-package "UPPERLIMB::ARMTYPEREQUEST"))
(shadow '*RIGHT_ARM* (find-package "UPPERLIMB::ARMTYPEREQUEST"))
(defconstant upperlimb::ArmTypeRequest::*RIGHT_ARM* 2)
(intern "*NECK*" (find-package "UPPERLIMB::ARMTYPEREQUEST"))
(shadow '*NECK* (find-package "UPPERLIMB::ARMTYPEREQUEST"))
(defconstant upperlimb::ArmTypeRequest::*NECK* 4)
(intern "*WAIST*" (find-package "UPPERLIMB::ARMTYPEREQUEST"))
(shadow '*WAIST* (find-package "UPPERLIMB::ARMTYPEREQUEST"))
(defconstant upperlimb::ArmTypeRequest::*WAIST* 8)
(intern "*LIFT*" (find-package "UPPERLIMB::ARMTYPEREQUEST"))
(shadow '*LIFT* (find-package "UPPERLIMB::ARMTYPEREQUEST"))
(defconstant upperlimb::ArmTypeRequest::*LIFT* 16)

(defun upperlimb::ArmTypeRequest-to-symbol (const)
  (cond
        ((= const 1) 'upperlimb::ArmTypeRequest::*LEFT_ARM*)
        ((= const 2) 'upperlimb::ArmTypeRequest::*RIGHT_ARM*)
        ((= const 4) 'upperlimb::ArmTypeRequest::*NECK*)
        ((= const 8) 'upperlimb::ArmTypeRequest::*WAIST*)
        ((= const 16) 'upperlimb::ArmTypeRequest::*LIFT*)
        (t nil)))

(defclass upperlimb::ArmTypeRequest
  :super ros::object
  :slots (_arm_type ))

(defmethod upperlimb::ArmTypeRequest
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

(defclass upperlimb::ArmTypeResponse
  :super ros::object
  :slots (_success _message ))

(defmethod upperlimb::ArmTypeResponse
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

(defclass upperlimb::ArmType
  :super ros::object
  :slots ())

(setf (get upperlimb::ArmType :md5sum-) "c503e896901249b2b880f094c078d4e6")
(setf (get upperlimb::ArmType :datatype-) "upperlimb/ArmType")
(setf (get upperlimb::ArmType :request) upperlimb::ArmTypeRequest)
(setf (get upperlimb::ArmType :response) upperlimb::ArmTypeResponse)

(defmethod upperlimb::ArmTypeRequest
  (:response () (instance upperlimb::ArmTypeResponse :init)))

(setf (get upperlimb::ArmTypeRequest :md5sum-) "c503e896901249b2b880f094c078d4e6")
(setf (get upperlimb::ArmTypeRequest :datatype-) "upperlimb/ArmTypeRequest")
(setf (get upperlimb::ArmTypeRequest :definition-)
      "int8 arm_type               # 机器人类型,使用8421叠加使用。参考 ArmTypeEnum.msg

byte LEFT_ARM  = 1          # 左臂ID
byte RIGHT_ARM = 2          # 右臂ID
byte NECK      = 4          # 颈部ID
byte WAIST     = 8          # 腰部ID
byte LIFT      = 16         # 升降ID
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

(setf (get upperlimb::ArmTypeResponse :md5sum-) "c503e896901249b2b880f094c078d4e6")
(setf (get upperlimb::ArmTypeResponse :datatype-) "upperlimb/ArmTypeResponse")
(setf (get upperlimb::ArmTypeResponse :definition-)
      "int8 arm_type               # 机器人类型,使用8421叠加使用。参考 ArmTypeEnum.msg

byte LEFT_ARM  = 1          # 左臂ID
byte RIGHT_ARM = 2          # 右臂ID
byte NECK      = 4          # 颈部ID
byte WAIST     = 8          # 腰部ID
byte LIFT      = 16         # 升降ID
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



(provide :upperlimb/ArmType "c503e896901249b2b880f094c078d4e6")


