;; Auto-generated. Do not edit!


(when (boundp 'navigation_dbg::Segment)
  (if (not (find-package "NAVIGATION_DBG"))
    (make-package "NAVIGATION_DBG"))
  (shadow 'Segment (find-package "NAVIGATION_DBG")))
(unless (find-package "NAVIGATION_DBG::SEGMENT")
  (make-package "NAVIGATION_DBG::SEGMENT"))

(in-package "ROS")
;;//! \htmlinclude Segment.msg.html


(defclass navigation_dbg::Segment
  :super ros::object
  :slots (_gear _samples _length _rotation _is_terminal ))

(defmethod navigation_dbg::Segment
  (:init
   (&key
    ((:gear __gear) (instance navigation_dbg::Gear :init))
    ((:samples __samples) ())
    ((:length __length) 0.0)
    ((:rotation __rotation) 0.0)
    ((:is_terminal __is_terminal) nil)
    )
   (send-super :init)
   (setq _gear __gear)
   (setq _samples __samples)
   (setq _length (float __length))
   (setq _rotation (float __rotation))
   (setq _is_terminal __is_terminal)
   self)
  (:gear
   (&rest __gear)
   (if (keywordp (car __gear))
       (send* _gear __gear)
     (progn
       (if __gear (setq _gear (car __gear)))
       _gear)))
  (:samples
   (&rest __samples)
   (if (keywordp (car __samples))
       (send* _samples __samples)
     (progn
       (if __samples (setq _samples (car __samples)))
       _samples)))
  (:length
   (&optional __length)
   (if __length (setq _length __length)) _length)
  (:rotation
   (&optional __rotation)
   (if __rotation (setq _rotation __rotation)) _rotation)
  (:is_terminal
   (&optional (__is_terminal :null))
   (if (not (eq __is_terminal :null)) (setq _is_terminal __is_terminal)) _is_terminal)
  (:serialization-length
   ()
   (+
    ;; navigation_dbg/Gear _gear
    (send _gear :serialization-length)
    ;; navigation_dbg/StateStamped[] _samples
    (apply #'+ (send-all _samples :serialization-length)) 4
    ;; float64 _length
    8
    ;; float64 _rotation
    8
    ;; bool _is_terminal
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; navigation_dbg/Gear _gear
       (send _gear :serialize s)
     ;; navigation_dbg/StateStamped[] _samples
     (write-long (length _samples) s)
     (dolist (elem _samples)
       (send elem :serialize s)
       )
     ;; float64 _length
       (sys::poke _length (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _rotation
       (sys::poke _rotation (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; bool _is_terminal
       (if _is_terminal (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; navigation_dbg/Gear _gear
     (send _gear :deserialize buf ptr-) (incf ptr- (send _gear :serialization-length))
   ;; navigation_dbg/StateStamped[] _samples
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _samples (let (r) (dotimes (i n) (push (instance navigation_dbg::StateStamped :init) r)) r))
     (dolist (elem- _samples)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;; float64 _length
     (setq _length (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _rotation
     (setq _rotation (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; bool _is_terminal
     (setq _is_terminal (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(setf (get navigation_dbg::Segment :md5sum-) "4008249883f7e923fe47a953b7c13574")
(setf (get navigation_dbg::Segment :datatype-) "navigation_dbg/Segment")
(setf (get navigation_dbg::Segment :definition-)
      "# Segment.msg

Gear gear                 # 挡位
StateStamped[] samples    # 采样点
float64 length            # 移动弧长(m)
float64 rotation          # 转向角度(rad)
bool is_terminal          # 是否为末端段
================================================================================
MSG: navigation_dbg/Gear
# Gear.msg

uint8 N = 0
uint8 D = 1
uint8 R = 2
uint8 T = 3
uint8 O = 4
uint8 value
================================================================================
MSG: navigation_dbg/StateStamped
# StateStamped.msg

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



(provide :navigation_dbg/Segment "4008249883f7e923fe47a953b7c13574")


