;; Auto-generated. Do not edit!


(when (boundp 'navigation_dbg::Control)
  (if (not (find-package "NAVIGATION_DBG"))
    (make-package "NAVIGATION_DBG"))
  (shadow 'Control (find-package "NAVIGATION_DBG")))
(unless (find-package "NAVIGATION_DBG::CONTROL")
  (make-package "NAVIGATION_DBG::CONTROL"))

(in-package "ROS")
;;//! \htmlinclude Control.msg.html


(defclass navigation_dbg::Control
  :super ros::object
  :slots (_ax _ay _alpha ))

(defmethod navigation_dbg::Control
  (:init
   (&key
    ((:ax __ax) 0.0)
    ((:ay __ay) 0.0)
    ((:alpha __alpha) 0.0)
    )
   (send-super :init)
   (setq _ax (float __ax))
   (setq _ay (float __ay))
   (setq _alpha (float __alpha))
   self)
  (:ax
   (&optional __ax)
   (if __ax (setq _ax __ax)) _ax)
  (:ay
   (&optional __ay)
   (if __ay (setq _ay __ay)) _ay)
  (:alpha
   (&optional __alpha)
   (if __alpha (setq _alpha __alpha)) _alpha)
  (:serialization-length
   ()
   (+
    ;; float64 _ax
    8
    ;; float64 _ay
    8
    ;; float64 _alpha
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _ax
       (sys::poke _ax (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _ay
       (sys::poke _ay (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _alpha
       (sys::poke _alpha (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _ax
     (setq _ax (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _ay
     (setq _ay (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _alpha
     (setq _alpha (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get navigation_dbg::Control :md5sum-) "f7863adb9feb8ea30660204a3f5e6b8d")
(setf (get navigation_dbg::Control :datatype-) "navigation_dbg/Control")
(setf (get navigation_dbg::Control :definition-)
      "# Control.msg

float64 ax
float64 ay
float64 alpha
")



(provide :navigation_dbg/Control "f7863adb9feb8ea30660204a3f5e6b8d")


