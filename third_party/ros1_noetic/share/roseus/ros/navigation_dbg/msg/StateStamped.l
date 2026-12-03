;; Auto-generated. Do not edit!


(when (boundp 'navigation_dbg::StateStamped)
  (if (not (find-package "NAVIGATION_DBG"))
    (make-package "NAVIGATION_DBG"))
  (shadow 'StateStamped (find-package "NAVIGATION_DBG")))
(unless (find-package "NAVIGATION_DBG::STATESTAMPED")
  (make-package "NAVIGATION_DBG::STATESTAMPED"))

(in-package "ROS")
;;//! \htmlinclude StateStamped.msg.html


(defclass navigation_dbg::StateStamped
  :super ros::object
  :slots (_state _t ))

(defmethod navigation_dbg::StateStamped
  (:init
   (&key
    ((:state __state) (instance navigation_dbg::State :init))
    ((:t __t) 0.0)
    )
   (send-super :init)
   (setq _state __state)
   (setq _t (float __t))
   self)
  (:state
   (&rest __state)
   (if (keywordp (car __state))
       (send* _state __state)
     (progn
       (if __state (setq _state (car __state)))
       _state)))
  (:t
   (&optional __t)
   (if __t (setq _t __t)) _t)
  (:serialization-length
   ()
   (+
    ;; navigation_dbg/State _state
    (send _state :serialization-length)
    ;; float64 _t
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; navigation_dbg/State _state
       (send _state :serialize s)
     ;; float64 _t
       (sys::poke _t (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; navigation_dbg/State _state
     (send _state :deserialize buf ptr-) (incf ptr- (send _state :serialization-length))
   ;; float64 _t
     (setq _t (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get navigation_dbg::StateStamped :md5sum-) "df6a578084deb366bd08ab65ed9517a6")
(setf (get navigation_dbg::StateStamped :datatype-) "navigation_dbg/StateStamped")
(setf (get navigation_dbg::StateStamped :definition-)
      "# StateStamped.msg

State state
float64 t
================================================================================
MSG: navigation_dbg/State
# State.msg

float64 x
float64 y
float64 phi
float64 u
float64 v
float64 r
")



(provide :navigation_dbg/StateStamped "df6a578084deb366bd08ab65ed9517a6")


