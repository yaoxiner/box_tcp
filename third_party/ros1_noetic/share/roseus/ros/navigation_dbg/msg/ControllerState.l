;; Auto-generated. Do not edit!


(when (boundp 'navigation_dbg::ControllerState)
  (if (not (find-package "NAVIGATION_DBG"))
    (make-package "NAVIGATION_DBG"))
  (shadow 'ControllerState (find-package "NAVIGATION_DBG")))
(unless (find-package "NAVIGATION_DBG::CONTROLLERSTATE")
  (make-package "NAVIGATION_DBG::CONTROLLERSTATE"))

(in-package "ROS")
;;//! \htmlinclude ControllerState.msg.html


(intern "*IDLE*" (find-package "NAVIGATION_DBG::CONTROLLERSTATE"))
(shadow '*IDLE* (find-package "NAVIGATION_DBG::CONTROLLERSTATE"))
(defconstant navigation_dbg::ControllerState::*IDLE* 0)
(intern "*TRACKING*" (find-package "NAVIGATION_DBG::CONTROLLERSTATE"))
(shadow '*TRACKING* (find-package "NAVIGATION_DBG::CONTROLLERSTATE"))
(defconstant navigation_dbg::ControllerState::*TRACKING* 1)
(intern "*BRAKING*" (find-package "NAVIGATION_DBG::CONTROLLERSTATE"))
(shadow '*BRAKING* (find-package "NAVIGATION_DBG::CONTROLLERSTATE"))
(defconstant navigation_dbg::ControllerState::*BRAKING* 2)
(intern "*CFTBRAKING*" (find-package "NAVIGATION_DBG::CONTROLLERSTATE"))
(shadow '*CFTBRAKING* (find-package "NAVIGATION_DBG::CONTROLLERSTATE"))
(defconstant navigation_dbg::ControllerState::*CFTBRAKING* 3)
(intern "*EMGBRAKING*" (find-package "NAVIGATION_DBG::CONTROLLERSTATE"))
(shadow '*EMGBRAKING* (find-package "NAVIGATION_DBG::CONTROLLERSTATE"))
(defconstant navigation_dbg::ControllerState::*EMGBRAKING* 4)
(intern "*STOPPED*" (find-package "NAVIGATION_DBG::CONTROLLERSTATE"))
(shadow '*STOPPED* (find-package "NAVIGATION_DBG::CONTROLLERSTATE"))
(defconstant navigation_dbg::ControllerState::*STOPPED* 5)

(defun navigation_dbg::ControllerState-to-symbol (const)
  (cond
        ((= const 0) 'navigation_dbg::ControllerState::*Idle*)
        ((= const 1) 'navigation_dbg::ControllerState::*Tracking*)
        ((= const 2) 'navigation_dbg::ControllerState::*Braking*)
        ((= const 3) 'navigation_dbg::ControllerState::*CftBraking*)
        ((= const 4) 'navigation_dbg::ControllerState::*EmgBraking*)
        ((= const 5) 'navigation_dbg::ControllerState::*Stopped*)
        (t nil)))

(defclass navigation_dbg::ControllerState
  :super ros::object
  :slots (_value ))

(defmethod navigation_dbg::ControllerState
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

(setf (get navigation_dbg::ControllerState :md5sum-) "fc0d62fc5e716b50ffdcf4446fe41e4a")
(setf (get navigation_dbg::ControllerState :datatype-) "navigation_dbg/ControllerState")
(setf (get navigation_dbg::ControllerState :definition-)
      "# ControllerState.msg

uint8 Idle       = 0
uint8 Tracking   = 1
uint8 Braking    = 2
uint8 CftBraking = 3
uint8 EmgBraking = 4
uint8 Stopped    = 5
uint8 value
")



(provide :navigation_dbg/ControllerState "fc0d62fc5e716b50ffdcf4446fe41e4a")


