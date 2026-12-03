;; Auto-generated. Do not edit!


(when (boundp 'navigation_dbg::PhaseStamped)
  (if (not (find-package "NAVIGATION_DBG"))
    (make-package "NAVIGATION_DBG"))
  (shadow 'PhaseStamped (find-package "NAVIGATION_DBG")))
(unless (find-package "NAVIGATION_DBG::PHASESTAMPED")
  (make-package "NAVIGATION_DBG::PHASESTAMPED"))

(in-package "ROS")
;;//! \htmlinclude PhaseStamped.msg.html


(defclass navigation_dbg::PhaseStamped
  :super ros::object
  :slots (_phase _t ))

(defmethod navigation_dbg::PhaseStamped
  (:init
   (&key
    ((:phase __phase) (instance navigation_dbg::Phase :init))
    ((:t __t) 0.0)
    )
   (send-super :init)
   (setq _phase __phase)
   (setq _t (float __t))
   self)
  (:phase
   (&rest __phase)
   (if (keywordp (car __phase))
       (send* _phase __phase)
     (progn
       (if __phase (setq _phase (car __phase)))
       _phase)))
  (:t
   (&optional __t)
   (if __t (setq _t __t)) _t)
  (:serialization-length
   ()
   (+
    ;; navigation_dbg/Phase _phase
    (send _phase :serialization-length)
    ;; float64 _t
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; navigation_dbg/Phase _phase
       (send _phase :serialize s)
     ;; float64 _t
       (sys::poke _t (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; navigation_dbg/Phase _phase
     (send _phase :deserialize buf ptr-) (incf ptr- (send _phase :serialization-length))
   ;; float64 _t
     (setq _t (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get navigation_dbg::PhaseStamped :md5sum-) "82bfcb348042af648667edf26c1a105e")
(setf (get navigation_dbg::PhaseStamped :datatype-) "navigation_dbg/PhaseStamped")
(setf (get navigation_dbg::PhaseStamped :definition-)
      "# PhaseStamped.msg

Phase phase
float64 t
================================================================================
MSG: navigation_dbg/Phase
# Phase.msg

State state
Control control
================================================================================
MSG: navigation_dbg/State
# State.msg

float64 x
float64 y
float64 phi
float64 u
float64 v
float64 r
================================================================================
MSG: navigation_dbg/Control
# Control.msg

float64 ax
float64 ay
float64 alpha
")



(provide :navigation_dbg/PhaseStamped "82bfcb348042af648667edf26c1a105e")


