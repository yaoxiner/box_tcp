;; Auto-generated. Do not edit!


(when (boundp 'hand::HandJoint)
  (if (not (find-package "HAND"))
    (make-package "HAND"))
  (shadow 'HandJoint (find-package "HAND")))
(unless (find-package "HAND::HANDJOINT")
  (make-package "HAND::HANDJOINT"))
(unless (find-package "HAND::HANDJOINTREQUEST")
  (make-package "HAND::HANDJOINTREQUEST"))
(unless (find-package "HAND::HANDJOINTRESPONSE")
  (make-package "HAND::HANDJOINTRESPONSE"))

(in-package "ROS")





(defclass hand::HandJointRequest
  :super ros::object
  :slots (_q ))

(defmethod hand::HandJointRequest
  (:init
   (&key
    ((:q __q) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _q __q)
   self)
  (:q
   (&optional __q)
   (if __q (setq _q __q)) _q)
  (:serialization-length
   ()
   (+
    ;; float32[] _q
    (* 4    (length _q)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float32[] _q
     (write-long (length _q) s)
     (dotimes (i (length _q))
       (sys::poke (elt _q i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float32[] _q
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _q (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _q i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;;
   self)
  )

(defclass hand::HandJointResponse
  :super ros::object
  :slots (_success _message ))

(defmethod hand::HandJointResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass hand::HandJoint
  :super ros::object
  :slots ())

(setf (get hand::HandJoint :md5sum-) "d6116c7998e307d9561f60a2bb5e512b")
(setf (get hand::HandJoint :datatype-) "hand/HandJoint")
(setf (get hand::HandJoint :request) hand::HandJointRequest)
(setf (get hand::HandJoint :response) hand::HandJointResponse)

(defmethod hand::HandJointRequest
  (:response () (instance hand::HandJointResponse :init)))

(setf (get hand::HandJointRequest :md5sum-) "d6116c7998e307d9561f60a2bb5e512b")
(setf (get hand::HandJointRequest :datatype-) "hand/HandJointRequest")
(setf (get hand::HandJointRequest :definition-)
      "float32[] q    # 关节数组;     [拇指弯曲,拇指摆动,食指弯曲,中指弯曲,无名指弯曲,小指弯曲] 单位:弧度 当使用双手
---
bool success   # indicate successful run of triggered service
string message # informational













# -----------------------------------------------------------------
# 手掌关节角度限位,如果发送超过关节角度限位的数据会被限制到限位内,并进行提示
# -----------------------------------------------------------------

")

(setf (get hand::HandJointResponse :md5sum-) "d6116c7998e307d9561f60a2bb5e512b")
(setf (get hand::HandJointResponse :datatype-) "hand/HandJointResponse")
(setf (get hand::HandJointResponse :definition-)
      "float32[] q    # 关节数组;     [拇指弯曲,拇指摆动,食指弯曲,中指弯曲,无名指弯曲,小指弯曲] 单位:弧度 当使用双手
---
bool success   # indicate successful run of triggered service
string message # informational













# -----------------------------------------------------------------
# 手掌关节角度限位,如果发送超过关节角度限位的数据会被限制到限位内,并进行提示
# -----------------------------------------------------------------

")



(provide :hand/HandJoint "d6116c7998e307d9561f60a2bb5e512b")


