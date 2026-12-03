;; Auto-generated. Do not edit!


(when (boundp 'navigation_dbg::BrakeType)
  (if (not (find-package "NAVIGATION_DBG"))
    (make-package "NAVIGATION_DBG"))
  (shadow 'BrakeType (find-package "NAVIGATION_DBG")))
(unless (find-package "NAVIGATION_DBG::BRAKETYPE")
  (make-package "NAVIGATION_DBG::BRAKETYPE"))

(in-package "ROS")
;;//! \htmlinclude BrakeType.msg.html


(intern "*NONE*" (find-package "NAVIGATION_DBG::BRAKETYPE"))
(shadow '*NONE* (find-package "NAVIGATION_DBG::BRAKETYPE"))
(defconstant navigation_dbg::BrakeType::*NONE* 0)
(intern "*BRAKE*" (find-package "NAVIGATION_DBG::BRAKETYPE"))
(shadow '*BRAKE* (find-package "NAVIGATION_DBG::BRAKETYPE"))
(defconstant navigation_dbg::BrakeType::*BRAKE* 1)
(intern "*EMGBRAKE*" (find-package "NAVIGATION_DBG::BRAKETYPE"))
(shadow '*EMGBRAKE* (find-package "NAVIGATION_DBG::BRAKETYPE"))
(defconstant navigation_dbg::BrakeType::*EMGBRAKE* 2)
(intern "*CFTBRAKE*" (find-package "NAVIGATION_DBG::BRAKETYPE"))
(shadow '*CFTBRAKE* (find-package "NAVIGATION_DBG::BRAKETYPE"))
(defconstant navigation_dbg::BrakeType::*CFTBRAKE* 3)

(defun navigation_dbg::BrakeType-to-symbol (const)
  (cond
        ((= const 0) 'navigation_dbg::BrakeType::*None*)
        ((= const 1) 'navigation_dbg::BrakeType::*Brake*)
        ((= const 2) 'navigation_dbg::BrakeType::*EmgBrake*)
        ((= const 3) 'navigation_dbg::BrakeType::*CftBrake*)
        (t nil)))

(defclass navigation_dbg::BrakeType
  :super ros::object
  :slots (_value ))

(defmethod navigation_dbg::BrakeType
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

(setf (get navigation_dbg::BrakeType :md5sum-) "10619af4d403d2c73f6ee65502faa729")
(setf (get navigation_dbg::BrakeType :datatype-) "navigation_dbg/BrakeType")
(setf (get navigation_dbg::BrakeType :definition-)
      "# BrakeType.msg

uint8 None     = 0
uint8 Brake    = 1
uint8 EmgBrake = 2
uint8 CftBrake = 3
uint8 value
")



(provide :navigation_dbg/BrakeType "10619af4d403d2c73f6ee65502faa729")


