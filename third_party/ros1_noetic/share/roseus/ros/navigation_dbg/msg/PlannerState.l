;; Auto-generated. Do not edit!


(when (boundp 'navigation_dbg::PlannerState)
  (if (not (find-package "NAVIGATION_DBG"))
    (make-package "NAVIGATION_DBG"))
  (shadow 'PlannerState (find-package "NAVIGATION_DBG")))
(unless (find-package "NAVIGATION_DBG::PLANNERSTATE")
  (make-package "NAVIGATION_DBG::PLANNERSTATE"))

(in-package "ROS")
;;//! \htmlinclude PlannerState.msg.html


(intern "*IDLE*" (find-package "NAVIGATION_DBG::PLANNERSTATE"))
(shadow '*IDLE* (find-package "NAVIGATION_DBG::PLANNERSTATE"))
(defconstant navigation_dbg::PlannerState::*IDLE* 0)
(intern "*PLANNING*" (find-package "NAVIGATION_DBG::PLANNERSTATE"))
(shadow '*PLANNING* (find-package "NAVIGATION_DBG::PLANNERSTATE"))
(defconstant navigation_dbg::PlannerState::*PLANNING* 1)
(intern "*REPLANNING*" (find-package "NAVIGATION_DBG::PLANNERSTATE"))
(shadow '*REPLANNING* (find-package "NAVIGATION_DBG::PLANNERSTATE"))
(defconstant navigation_dbg::PlannerState::*REPLANNING* 2)
(intern "*SUCCEEDED*" (find-package "NAVIGATION_DBG::PLANNERSTATE"))
(shadow '*SUCCEEDED* (find-package "NAVIGATION_DBG::PLANNERSTATE"))
(defconstant navigation_dbg::PlannerState::*SUCCEEDED* 3)
(intern "*FAILED*" (find-package "NAVIGATION_DBG::PLANNERSTATE"))
(shadow '*FAILED* (find-package "NAVIGATION_DBG::PLANNERSTATE"))
(defconstant navigation_dbg::PlannerState::*FAILED* 4)

(defun navigation_dbg::PlannerState-to-symbol (const)
  (cond
        ((= const 0) 'navigation_dbg::PlannerState::*Idle*)
        ((= const 1) 'navigation_dbg::PlannerState::*Planning*)
        ((= const 2) 'navigation_dbg::PlannerState::*Replanning*)
        ((= const 3) 'navigation_dbg::PlannerState::*Succeeded*)
        ((= const 4) 'navigation_dbg::PlannerState::*Failed*)
        (t nil)))

(defclass navigation_dbg::PlannerState
  :super ros::object
  :slots (_value ))

(defmethod navigation_dbg::PlannerState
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

(setf (get navigation_dbg::PlannerState :md5sum-) "50a50306cbfa6d20ae9c20e1c63c6f9d")
(setf (get navigation_dbg::PlannerState :datatype-) "navigation_dbg/PlannerState")
(setf (get navigation_dbg::PlannerState :definition-)
      "# PlannerState.msg

uint8 Idle       = 0
uint8 Planning   = 1
uint8 Replanning = 2
uint8 Succeeded  = 3
uint8 Failed     = 4
uint8 value
")



(provide :navigation_dbg/PlannerState "50a50306cbfa6d20ae9c20e1c63c6f9d")


