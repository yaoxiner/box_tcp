;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::MotionInfo)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'MotionInfo (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::MOTIONINFO")
  (make-package "UPPERLIMB::MOTIONINFO"))

(in-package "ROS")
;;//! \htmlinclude MotionInfo.msg.html


(defclass upperlimb::MotionInfo
  :super ros::object
  :slots (_filename _alias _arm_type _joints _number ))

(defmethod upperlimb::MotionInfo
  (:init
   (&key
    ((:filename __filename) "")
    ((:alias __alias) "")
    ((:arm_type __arm_type) 0)
    ((:joints __joints) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:number __number) 0)
    )
   (send-super :init)
   (setq _filename (string __filename))
   (setq _alias (string __alias))
   (setq _arm_type (round __arm_type))
   (setq _joints __joints)
   (setq _number (round __number))
   self)
  (:filename
   (&optional __filename)
   (if __filename (setq _filename __filename)) _filename)
  (:alias
   (&optional __alias)
   (if __alias (setq _alias __alias)) _alias)
  (:arm_type
   (&optional __arm_type)
   (if __arm_type (setq _arm_type __arm_type)) _arm_type)
  (:joints
   (&optional __joints)
   (if __joints (setq _joints __joints)) _joints)
  (:number
   (&optional __number)
   (if __number (setq _number __number)) _number)
  (:serialization-length
   ()
   (+
    ;; string _filename
    4 (length _filename)
    ;; string _alias
    4 (length _alias)
    ;; int8 _arm_type
    1
    ;; float64[] _joints
    (* 8    (length _joints)) 4
    ;; int64 _number
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _filename
       (write-long (length _filename) s) (princ _filename s)
     ;; string _alias
       (write-long (length _alias) s) (princ _alias s)
     ;; int8 _arm_type
       (write-byte _arm_type s)
     ;; float64[] _joints
     (write-long (length _joints) s)
     (dotimes (i (length _joints))
       (sys::poke (elt _joints i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; int64 _number
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _number (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _number) (= (length (_number . bv)) 2)) ;; bignum
              (write-long (ash (elt (_number . bv) 0) 0) s)
              (write-long (ash (elt (_number . bv) 1) -1) s))
             ((and (class _number) (= (length (_number . bv)) 1)) ;; big1
              (write-long (elt (_number . bv) 0) s)
              (write-long (if (>= _number 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _number s)(write-long (if (>= _number 0) 0 #xffffffff) s)))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _filename
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _filename (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _alias
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _alias (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; int8 _arm_type
     (setq _arm_type (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _arm_type 127) (setq _arm_type (- _arm_type 256)))
   ;; float64[] _joints
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _joints (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _joints i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;; int64 _number
#+(or :alpha :irix6 :x86_64)
      (setf _number (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _number (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;;
   self)
  )

(setf (get upperlimb::MotionInfo :md5sum-) "0c53e9c96b89aba5e2b4343d97bf2e84")
(setf (get upperlimb::MotionInfo :datatype-) "upperlimb/MotionInfo")
(setf (get upperlimb::MotionInfo :definition-)
      "string filename         # 动作文件名称
string alias            # 别名
int8 arm_type           # 关节类型
float64[] joints        # 第一个点数据
int64 number            # 点位数量             
")



(provide :upperlimb/MotionInfo "0c53e9c96b89aba5e2b4343d97bf2e84")


