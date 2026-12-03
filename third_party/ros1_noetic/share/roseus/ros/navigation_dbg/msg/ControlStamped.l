;; Auto-generated. Do not edit!


(when (boundp 'navigation_dbg::ControlStamped)
  (if (not (find-package "NAVIGATION_DBG"))
    (make-package "NAVIGATION_DBG"))
  (shadow 'ControlStamped (find-package "NAVIGATION_DBG")))
(unless (find-package "NAVIGATION_DBG::CONTROLSTAMPED")
  (make-package "NAVIGATION_DBG::CONTROLSTAMPED"))

(in-package "ROS")
;;//! \htmlinclude ControlStamped.msg.html


(defclass navigation_dbg::ControlStamped
  :super ros::object
  :slots (_control _t ))

(defmethod navigation_dbg::ControlStamped
  (:init
   (&key
    ((:control __control) (instance navigation_dbg::Control :init))
    ((:t __t) 0.0)
    )
   (send-super :init)
   (setq _control __control)
   (setq _t (float __t))
   self)
  (:control
   (&rest __control)
   (if (keywordp (car __control))
       (send* _control __control)
     (progn
       (if __control (setq _control (car __control)))
       _control)))
  (:t
   (&optional __t)
   (if __t (setq _t __t)) _t)
  (:serialization-length
   ()
   (+
    ;; navigation_dbg/Control _control
    (send _control :serialization-length)
    ;; float64 _t
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; navigation_dbg/Control _control
       (send _control :serialize s)
     ;; float64 _t
       (sys::poke _t (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; navigation_dbg/Control _control
     (send _control :deserialize buf ptr-) (incf ptr- (send _control :serialization-length))
   ;; float64 _t
     (setq _t (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get navigation_dbg::ControlStamped :md5sum-) "8e4c5b0804572f065bd7ddb849e0c2f6")
(setf (get navigation_dbg::ControlStamped :datatype-) "navigation_dbg/ControlStamped")
(setf (get navigation_dbg::ControlStamped :definition-)
      "# ControlStamped.msg

Control control
float64 t
================================================================================
MSG: navigation_dbg/Control
# Control.msg

float64 ax
float64 ay
float64 alpha
")



(provide :navigation_dbg/ControlStamped "8e4c5b0804572f065bd7ddb849e0c2f6")


