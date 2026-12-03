;; Auto-generated. Do not edit!


(when (boundp 'navigation::NavigationState)
  (if (not (find-package "NAVIGATION"))
    (make-package "NAVIGATION"))
  (shadow 'NavigationState (find-package "NAVIGATION")))
(unless (find-package "NAVIGATION::NAVIGATIONSTATE")
  (make-package "NAVIGATION::NAVIGATIONSTATE"))

(in-package "ROS")
;;//! \htmlinclude NavigationState.msg.html


(intern "*IDLE*" (find-package "NAVIGATION::NAVIGATIONSTATE"))
(shadow '*IDLE* (find-package "NAVIGATION::NAVIGATIONSTATE"))
(defconstant navigation::NavigationState::*IDLE* 0)
(intern "*ACTIVE*" (find-package "NAVIGATION::NAVIGATIONSTATE"))
(shadow '*ACTIVE* (find-package "NAVIGATION::NAVIGATIONSTATE"))
(defconstant navigation::NavigationState::*ACTIVE* 1)
(intern "*RUNNING*" (find-package "NAVIGATION::NAVIGATIONSTATE"))
(shadow '*RUNNING* (find-package "NAVIGATION::NAVIGATIONSTATE"))
(defconstant navigation::NavigationState::*RUNNING* 2)
(intern "*ARRIVED*" (find-package "NAVIGATION::NAVIGATIONSTATE"))
(shadow '*ARRIVED* (find-package "NAVIGATION::NAVIGATIONSTATE"))
(defconstant navigation::NavigationState::*ARRIVED* 3)
(intern "*CANCELING*" (find-package "NAVIGATION::NAVIGATIONSTATE"))
(shadow '*CANCELING* (find-package "NAVIGATION::NAVIGATIONSTATE"))
(defconstant navigation::NavigationState::*CANCELING* 4)
(intern "*CANCELLED*" (find-package "NAVIGATION::NAVIGATIONSTATE"))
(shadow '*CANCELLED* (find-package "NAVIGATION::NAVIGATIONSTATE"))
(defconstant navigation::NavigationState::*CANCELLED* 5)
(intern "*SUCCEEDED*" (find-package "NAVIGATION::NAVIGATIONSTATE"))
(shadow '*SUCCEEDED* (find-package "NAVIGATION::NAVIGATIONSTATE"))
(defconstant navigation::NavigationState::*SUCCEEDED* 6)
(intern "*FAILED*" (find-package "NAVIGATION::NAVIGATIONSTATE"))
(shadow '*FAILED* (find-package "NAVIGATION::NAVIGATIONSTATE"))
(defconstant navigation::NavigationState::*FAILED* 7)
(intern "*ERROR*" (find-package "NAVIGATION::NAVIGATIONSTATE"))
(shadow '*ERROR* (find-package "NAVIGATION::NAVIGATIONSTATE"))
(defconstant navigation::NavigationState::*ERROR* 8)
(intern "*ABORTED*" (find-package "NAVIGATION::NAVIGATIONSTATE"))
(shadow '*ABORTED* (find-package "NAVIGATION::NAVIGATIONSTATE"))
(defconstant navigation::NavigationState::*ABORTED* 9)

(defun navigation::NavigationState-to-symbol (const)
  (cond
        ((= const 0) 'navigation::NavigationState::*Idle*)
        ((= const 1) 'navigation::NavigationState::*Active*)
        ((= const 2) 'navigation::NavigationState::*Running*)
        ((= const 3) 'navigation::NavigationState::*Arrived*)
        ((= const 4) 'navigation::NavigationState::*Canceling*)
        ((= const 5) 'navigation::NavigationState::*Cancelled*)
        ((= const 6) 'navigation::NavigationState::*Succeeded*)
        ((= const 7) 'navigation::NavigationState::*Failed*)
        ((= const 8) 'navigation::NavigationState::*Error*)
        ((= const 9) 'navigation::NavigationState::*Aborted*)
        (t nil)))

(defclass navigation::NavigationState
  :super ros::object
  :slots (_value ))

(defmethod navigation::NavigationState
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

(setf (get navigation::NavigationState :md5sum-) "c457970d5982fe3f9483680038412654")
(setf (get navigation::NavigationState :datatype-) "navigation/NavigationState")
(setf (get navigation::NavigationState :definition-)
      "# NavigationState.msg

uint8 Idle      = 0
uint8 Active    = 1
uint8 Running   = 2
uint8 Arrived   = 3
uint8 Canceling = 4
uint8 Cancelled = 5
uint8 Succeeded = 6
uint8 Failed    = 7
uint8 Error     = 8
uint8 Aborted   = 9
uint8 value
")



(provide :navigation/NavigationState "c457970d5982fe3f9483680038412654")


