;; Auto-generated. Do not edit!


(when (boundp 'navigation_dbg::Trajectory)
  (if (not (find-package "NAVIGATION_DBG"))
    (make-package "NAVIGATION_DBG"))
  (shadow 'Trajectory (find-package "NAVIGATION_DBG")))
(unless (find-package "NAVIGATION_DBG::TRAJECTORY")
  (make-package "NAVIGATION_DBG::TRAJECTORY"))

(in-package "ROS")
;;//! \htmlinclude Trajectory.msg.html


(defclass navigation_dbg::Trajectory
  :super ros::object
  :slots (_stamp _solve_time _segments ))

(defmethod navigation_dbg::Trajectory
  (:init
   (&key
    ((:stamp __stamp) 0)
    ((:solve_time __solve_time) 0)
    ((:segments __segments) ())
    )
   (send-super :init)
   (setq _stamp (round __stamp))
   (setq _solve_time (round __solve_time))
   (setq _segments __segments)
   self)
  (:stamp
   (&optional __stamp)
   (if __stamp (setq _stamp __stamp)) _stamp)
  (:solve_time
   (&optional __solve_time)
   (if __solve_time (setq _solve_time __solve_time)) _solve_time)
  (:segments
   (&rest __segments)
   (if (keywordp (car __segments))
       (send* _segments __segments)
     (progn
       (if __segments (setq _segments (car __segments)))
       _segments)))
  (:serialization-length
   ()
   (+
    ;; uint64 _stamp
    8
    ;; uint64 _solve_time
    8
    ;; navigation_dbg/Segment[] _segments
    (apply #'+ (send-all _segments :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint64 _stamp
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _stamp (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _stamp) (= (length (_stamp . bv)) 2)) ;; bignum
              (write-long (ash (elt (_stamp . bv) 0) 0) s)
              (write-long (ash (elt (_stamp . bv) 1) -1) s))
             ((and (class _stamp) (= (length (_stamp . bv)) 1)) ;; big1
              (write-long (elt (_stamp . bv) 0) s)
              (write-long (if (>= _stamp 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _stamp s)(write-long (if (>= _stamp 0) 0 #xffffffff) s)))
     ;; uint64 _solve_time
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _solve_time (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _solve_time) (= (length (_solve_time . bv)) 2)) ;; bignum
              (write-long (ash (elt (_solve_time . bv) 0) 0) s)
              (write-long (ash (elt (_solve_time . bv) 1) -1) s))
             ((and (class _solve_time) (= (length (_solve_time . bv)) 1)) ;; big1
              (write-long (elt (_solve_time . bv) 0) s)
              (write-long (if (>= _solve_time 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _solve_time s)(write-long (if (>= _solve_time 0) 0 #xffffffff) s)))
     ;; navigation_dbg/Segment[] _segments
     (write-long (length _segments) s)
     (dolist (elem _segments)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint64 _stamp
     
#+(or :alpha :irix6 :x86_64)
      (setf _stamp (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _stamp (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; uint64 _solve_time
     
#+(or :alpha :irix6 :x86_64)
      (setf _solve_time (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _solve_time (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; navigation_dbg/Segment[] _segments
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _segments (let (r) (dotimes (i n) (push (instance navigation_dbg::Segment :init) r)) r))
     (dolist (elem- _segments)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(setf (get navigation_dbg::Trajectory :md5sum-) "b1dfc102adebbe42cda466799a2d0eb5")
(setf (get navigation_dbg::Trajectory :datatype-) "navigation_dbg/Trajectory")
(setf (get navigation_dbg::Trajectory :definition-)
      "# Trajectory.msg

uint64 stamp          # 时间戳(ms)
uint64 solve_time     # 计算耗时(ms)
Segment[] segments    # 轨迹段
================================================================================
MSG: navigation_dbg/Segment
# Segment.msg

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



(provide :navigation_dbg/Trajectory "b1dfc102adebbe42cda466799a2d0eb5")


