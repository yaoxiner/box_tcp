;; Auto-generated. Do not edit!


(when (boundp 'navigation_dbg::Phase)
  (if (not (find-package "NAVIGATION_DBG"))
    (make-package "NAVIGATION_DBG"))
  (shadow 'Phase (find-package "NAVIGATION_DBG")))
(unless (find-package "NAVIGATION_DBG::PHASE")
  (make-package "NAVIGATION_DBG::PHASE"))

(in-package "ROS")
;;//! \htmlinclude Phase.msg.html


(defclass navigation_dbg::Phase
  :super ros::object
  :slots (_state _control ))

(defmethod navigation_dbg::Phase
  (:init
   (&key
    ((:state __state) (instance navigation_dbg::State :init))
    ((:control __control) (instance navigation_dbg::Control :init))
    )
   (send-super :init)
   (setq _state __state)
   (setq _control __control)
   self)
  (:state
   (&rest __state)
   (if (keywordp (car __state))
       (send* _state __state)
     (progn
       (if __state (setq _state (car __state)))
       _state)))
  (:control
   (&rest __control)
   (if (keywordp (car __control))
       (send* _control __control)
     (progn
       (if __control (setq _control (car __control)))
       _control)))
  (:serialization-length
   ()
   (+
    ;; navigation_dbg/State _state
    (send _state :serialization-length)
    ;; navigation_dbg/Control _control
    (send _control :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; navigation_dbg/State _state
       (send _state :serialize s)
     ;; navigation_dbg/Control _control
       (send _control :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; navigation_dbg/State _state
     (send _state :deserialize buf ptr-) (incf ptr- (send _state :serialization-length))
   ;; navigation_dbg/Control _control
     (send _control :deserialize buf ptr-) (incf ptr- (send _control :serialization-length))
   ;;
   self)
  )

(setf (get navigation_dbg::Phase :md5sum-) "ddab28a9b47f3a35fd2f38c0d0260d13")
(setf (get navigation_dbg::Phase :datatype-) "navigation_dbg/Phase")
(setf (get navigation_dbg::Phase :definition-)
      "# Phase.msg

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



(provide :navigation_dbg/Phase "ddab28a9b47f3a35fd2f38c0d0260d13")


