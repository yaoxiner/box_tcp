;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::MotionsLoadedList)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'MotionsLoadedList (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::MOTIONSLOADEDLIST")
  (make-package "UPPERLIMB::MOTIONSLOADEDLIST"))
(unless (find-package "UPPERLIMB::MOTIONSLOADEDLISTREQUEST")
  (make-package "UPPERLIMB::MOTIONSLOADEDLISTREQUEST"))
(unless (find-package "UPPERLIMB::MOTIONSLOADEDLISTRESPONSE")
  (make-package "UPPERLIMB::MOTIONSLOADEDLISTRESPONSE"))

(in-package "ROS")





(defclass upperlimb::MotionsLoadedListRequest
  :super ros::object
  :slots ())

(defmethod upperlimb::MotionsLoadedListRequest
  (:init
   (&key
    )
   (send-super :init)
   self)
  (:serialization-length
   ()
   (+
    0
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;;
   self)
  )

(defclass upperlimb::MotionsLoadedListResponse
  :super ros::object
  :slots (_success _message _motions ))

(defmethod upperlimb::MotionsLoadedListResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:motions __motions) ())
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _motions __motions)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:motions
   (&rest __motions)
   (if (keywordp (car __motions))
       (send* _motions __motions)
     (progn
       (if __motions (setq _motions (car __motions)))
       _motions)))
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; upperlimb/MotionInfo[] _motions
    (apply #'+ (send-all _motions :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; upperlimb/MotionInfo[] _motions
     (write-long (length _motions) s)
     (dolist (elem _motions)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; upperlimb/MotionInfo[] _motions
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _motions (let (r) (dotimes (i n) (push (instance upperlimb::MotionInfo :init) r)) r))
     (dolist (elem- _motions)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(defclass upperlimb::MotionsLoadedList
  :super ros::object
  :slots ())

(setf (get upperlimb::MotionsLoadedList :md5sum-) "dc5887e535941e328b3e9be7a07aaa6a")
(setf (get upperlimb::MotionsLoadedList :datatype-) "upperlimb/MotionsLoadedList")
(setf (get upperlimb::MotionsLoadedList :request) upperlimb::MotionsLoadedListRequest)
(setf (get upperlimb::MotionsLoadedList :response) upperlimb::MotionsLoadedListResponse)

(defmethod upperlimb::MotionsLoadedListRequest
  (:response () (instance upperlimb::MotionsLoadedListResponse :init)))

(setf (get upperlimb::MotionsLoadedListRequest :md5sum-) "dc5887e535941e328b3e9be7a07aaa6a")
(setf (get upperlimb::MotionsLoadedListRequest :datatype-) "upperlimb/MotionsLoadedListRequest")
(setf (get upperlimb::MotionsLoadedListRequest :definition-)
      "---
bool success
string message
upperlimb/MotionInfo[] motions        # 返回当前已经加载的所有动作信息

================================================================================
MSG: upperlimb/MotionInfo
string filename         # 动作文件名称
string alias            # 别名
int8 arm_type           # 关节类型
float64[] joints        # 第一个点数据
")

(setf (get upperlimb::MotionsLoadedListResponse :md5sum-) "dc5887e535941e328b3e9be7a07aaa6a")
(setf (get upperlimb::MotionsLoadedListResponse :datatype-) "upperlimb/MotionsLoadedListResponse")
(setf (get upperlimb::MotionsLoadedListResponse :definition-)
      "---
bool success
string message
upperlimb/MotionInfo[] motions        # 返回当前已经加载的所有动作信息

================================================================================
MSG: upperlimb/MotionInfo
string filename         # 动作文件名称
string alias            # 别名
int8 arm_type           # 关节类型
float64[] joints        # 第一个点数据
")



(provide :upperlimb/MotionsLoadedList "dc5887e535941e328b3e9be7a07aaa6a")


