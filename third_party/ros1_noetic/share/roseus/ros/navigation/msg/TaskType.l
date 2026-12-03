;; Auto-generated. Do not edit!


(when (boundp 'navigation::TaskType)
  (if (not (find-package "NAVIGATION"))
    (make-package "NAVIGATION"))
  (shadow 'TaskType (find-package "NAVIGATION")))
(unless (find-package "NAVIGATION::TASKTYPE")
  (make-package "NAVIGATION::TASKTYPE"))

(in-package "ROS")
;;//! \htmlinclude TaskType.msg.html


(intern "*ROUTINE*" (find-package "NAVIGATION::TASKTYPE"))
(shadow '*ROUTINE* (find-package "NAVIGATION::TASKTYPE"))
(defconstant navigation::TaskType::*ROUTINE* 0)
(intern "*CHARGE*" (find-package "NAVIGATION::TASKTYPE"))
(shadow '*CHARGE* (find-package "NAVIGATION::TASKTYPE"))
(defconstant navigation::TaskType::*CHARGE* 1)
(intern "*PARKING*" (find-package "NAVIGATION::TASKTYPE"))
(shadow '*PARKING* (find-package "NAVIGATION::TASKTYPE"))
(defconstant navigation::TaskType::*PARKING* 2)
(intern "*CARRY*" (find-package "NAVIGATION::TASKTYPE"))
(shadow '*CARRY* (find-package "NAVIGATION::TASKTYPE"))
(defconstant navigation::TaskType::*CARRY* 3)
(intern "*PUSHING*" (find-package "NAVIGATION::TASKTYPE"))
(shadow '*PUSHING* (find-package "NAVIGATION::TASKTYPE"))
(defconstant navigation::TaskType::*PUSHING* 4)
(intern "*TOWING*" (find-package "NAVIGATION::TASKTYPE"))
(shadow '*TOWING* (find-package "NAVIGATION::TASKTYPE"))
(defconstant navigation::TaskType::*TOWING* 5)

(defun navigation::TaskType-to-symbol (const)
  (cond
        ((= const 0) 'navigation::TaskType::*Routine*)
        ((= const 1) 'navigation::TaskType::*Charge*)
        ((= const 2) 'navigation::TaskType::*Parking*)
        ((= const 3) 'navigation::TaskType::*Carry*)
        ((= const 4) 'navigation::TaskType::*Pushing*)
        ((= const 5) 'navigation::TaskType::*Towing*)
        (t nil)))

(defclass navigation::TaskType
  :super ros::object
  :slots (_value ))

(defmethod navigation::TaskType
  (:init
   (&key
    ((:value __value) 0)
    )
   (send-super :init)
   (setq _value (round __value))
   self)
  (:value
   (&optional __value)
   (if __value (setq _value __value)) _value)
  (:serialization-length
   ()
   (+
    ;; uint8 _value
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _value
       (write-byte _value s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _value
     (setq _value (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get navigation::TaskType :md5sum-) "ec8903f8beb67f3da33d9c0c52f937e1")
(setf (get navigation::TaskType :datatype-) "navigation/TaskType")
(setf (get navigation::TaskType :definition-)
      "# TaskType.msg

uint8 Routine = 0
uint8 Charge  = 1
uint8 Parking = 2
uint8 Carry   = 3
uint8 Pushing = 4
uint8 Towing  = 5
uint8 value
")



(provide :navigation/TaskType "ec8903f8beb67f3da33d9c0c52f937e1")


