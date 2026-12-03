;; Auto-generated. Do not edit!


(when (boundp 'navigation_dbg::MpcTrajectory)
  (if (not (find-package "NAVIGATION_DBG"))
    (make-package "NAVIGATION_DBG"))
  (shadow 'MpcTrajectory (find-package "NAVIGATION_DBG")))
(unless (find-package "NAVIGATION_DBG::MPCTRAJECTORY")
  (make-package "NAVIGATION_DBG::MPCTRAJECTORY"))

(in-package "ROS")
;;//! \htmlinclude MpcTrajectory.msg.html


(defclass navigation_dbg::MpcTrajectory
  :super ros::object
  :slots (_stamp _solve_time _ref_trajectory _pred_trajectory ))

(defmethod navigation_dbg::MpcTrajectory
  (:init
   (&key
    ((:stamp __stamp) 0)
    ((:solve_time __solve_time) 0)
    ((:ref_trajectory __ref_trajectory) ())
    ((:pred_trajectory __pred_trajectory) ())
    )
   (send-super :init)
   (setq _stamp (round __stamp))
   (setq _solve_time (round __solve_time))
   (setq _ref_trajectory __ref_trajectory)
   (setq _pred_trajectory __pred_trajectory)
   self)
  (:stamp
   (&optional __stamp)
   (if __stamp (setq _stamp __stamp)) _stamp)
  (:solve_time
   (&optional __solve_time)
   (if __solve_time (setq _solve_time __solve_time)) _solve_time)
  (:ref_trajectory
   (&rest __ref_trajectory)
   (if (keywordp (car __ref_trajectory))
       (send* _ref_trajectory __ref_trajectory)
     (progn
       (if __ref_trajectory (setq _ref_trajectory (car __ref_trajectory)))
       _ref_trajectory)))
  (:pred_trajectory
   (&rest __pred_trajectory)
   (if (keywordp (car __pred_trajectory))
       (send* _pred_trajectory __pred_trajectory)
     (progn
       (if __pred_trajectory (setq _pred_trajectory (car __pred_trajectory)))
       _pred_trajectory)))
  (:serialization-length
   ()
   (+
    ;; uint64 _stamp
    8
    ;; uint64 _solve_time
    8
    ;; navigation_dbg/StateStamped[] _ref_trajectory
    (apply #'+ (send-all _ref_trajectory :serialization-length)) 4
    ;; navigation_dbg/PhaseStamped[] _pred_trajectory
    (apply #'+ (send-all _pred_trajectory :serialization-length)) 4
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
     ;; navigation_dbg/StateStamped[] _ref_trajectory
     (write-long (length _ref_trajectory) s)
     (dolist (elem _ref_trajectory)
       (send elem :serialize s)
       )
     ;; navigation_dbg/PhaseStamped[] _pred_trajectory
     (write-long (length _pred_trajectory) s)
     (dolist (elem _pred_trajectory)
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
   ;; navigation_dbg/StateStamped[] _ref_trajectory
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _ref_trajectory (let (r) (dotimes (i n) (push (instance navigation_dbg::StateStamped :init) r)) r))
     (dolist (elem- _ref_trajectory)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;; navigation_dbg/PhaseStamped[] _pred_trajectory
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _pred_trajectory (let (r) (dotimes (i n) (push (instance navigation_dbg::PhaseStamped :init) r)) r))
     (dolist (elem- _pred_trajectory)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(setf (get navigation_dbg::MpcTrajectory :md5sum-) "aedaa9f8f3fb471d005d58e3f79bcc4b")
(setf (get navigation_dbg::MpcTrajectory :datatype-) "navigation_dbg/MpcTrajectory")
(setf (get navigation_dbg::MpcTrajectory :definition-)
      "# MpcTrajectory.msg

uint64 stamp                      # 时间戳(ms)
uint64 solve_time                 # 求解耗时(ms)
StateStamped[] ref_trajectory     # 参考轨迹
PhaseStamped[] pred_trajectory    # 预测轨迹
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
================================================================================
MSG: navigation_dbg/PhaseStamped
# PhaseStamped.msg

Phase phase
float64 t
================================================================================
MSG: navigation_dbg/Phase
# Phase.msg

State state
Control control
================================================================================
MSG: navigation_dbg/Control
# Control.msg

float64 ax
float64 ay
float64 alpha
")



(provide :navigation_dbg/MpcTrajectory "aedaa9f8f3fb471d005d58e3f79bcc4b")


