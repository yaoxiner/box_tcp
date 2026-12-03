;; Auto-generated. Do not edit!


(when (boundp 'navigation_dbg::Gear)
  (if (not (find-package "NAVIGATION_DBG"))
    (make-package "NAVIGATION_DBG"))
  (shadow 'Gear (find-package "NAVIGATION_DBG")))
(unless (find-package "NAVIGATION_DBG::GEAR")
  (make-package "NAVIGATION_DBG::GEAR"))

(in-package "ROS")
;;//! \htmlinclude Gear.msg.html


(intern "*N*" (find-package "NAVIGATION_DBG::GEAR"))
(shadow '*N* (find-package "NAVIGATION_DBG::GEAR"))
(defconstant navigation_dbg::Gear::*N* 0)
(intern "*D*" (find-package "NAVIGATION_DBG::GEAR"))
(shadow '*D* (find-package "NAVIGATION_DBG::GEAR"))
(defconstant navigation_dbg::Gear::*D* 1)
(intern "*R*" (find-package "NAVIGATION_DBG::GEAR"))
(shadow '*R* (find-package "NAVIGATION_DBG::GEAR"))
(defconstant navigation_dbg::Gear::*R* 2)
(intern "*T*" (find-package "NAVIGATION_DBG::GEAR"))
(shadow '*T* (find-package "NAVIGATION_DBG::GEAR"))
(defconstant navigation_dbg::Gear::*T* 3)
(intern "*O*" (find-package "NAVIGATION_DBG::GEAR"))
(shadow '*O* (find-package "NAVIGATION_DBG::GEAR"))
(defconstant navigation_dbg::Gear::*O* 4)

(defun navigation_dbg::Gear-to-symbol (const)
  (cond
        ((= const 0) 'navigation_dbg::Gear::*N*)
        ((= const 1) 'navigation_dbg::Gear::*D*)
        ((= const 2) 'navigation_dbg::Gear::*R*)
        ((= const 3) 'navigation_dbg::Gear::*T*)
        ((= const 4) 'navigation_dbg::Gear::*O*)
        (t nil)))

(defclass navigation_dbg::Gear
  :super ros::object
  :slots (_value ))

(defmethod navigation_dbg::Gear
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

(setf (get navigation_dbg::Gear :md5sum-) "181ebc4efcf47065780b980a983bb379")
(setf (get navigation_dbg::Gear :datatype-) "navigation_dbg/Gear")
(setf (get navigation_dbg::Gear :definition-)
      "# Gear.msg

uint8 N = 0
uint8 D = 1
uint8 R = 2
uint8 T = 3
uint8 O = 4
uint8 value
")



(provide :navigation_dbg/Gear "181ebc4efcf47065780b980a983bb379")


