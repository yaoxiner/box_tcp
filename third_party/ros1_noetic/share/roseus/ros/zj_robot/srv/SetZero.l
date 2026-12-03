;; Auto-generated. Do not edit!


(when (boundp 'zj_robot::SetZero)
  (if (not (find-package "ZJ_ROBOT"))
    (make-package "ZJ_ROBOT"))
  (shadow 'SetZero (find-package "ZJ_ROBOT")))
(unless (find-package "ZJ_ROBOT::SETZERO")
  (make-package "ZJ_ROBOT::SETZERO"))
(unless (find-package "ZJ_ROBOT::SETZEROREQUEST")
  (make-package "ZJ_ROBOT::SETZEROREQUEST"))
(unless (find-package "ZJ_ROBOT::SETZERORESPONSE")
  (make-package "ZJ_ROBOT::SETZERORESPONSE"))

(in-package "ROS")





(defclass zj_robot::SetZeroRequest
  :super ros::object
  :slots (_mode _joint_ids ))

(defmethod zj_robot::SetZeroRequest
  (:init
   (&key
    ((:mode __mode) 0)
    ((:joint_ids __joint_ids) "")
    )
   (send-super :init)
   (setq _mode (round __mode))
   (setq _joint_ids (string __joint_ids))
   self)
  (:mode
   (&optional __mode)
   (if __mode (setq _mode __mode)) _mode)
  (:joint_ids
   (&optional __joint_ids)
   (if __joint_ids (setq _joint_ids __joint_ids)) _joint_ids)
  (:serialization-length
   ()
   (+
    ;; int32 _mode
    4
    ;; string _joint_ids
    4 (length _joint_ids)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _mode
       (write-long _mode s)
     ;; string _joint_ids
       (write-long (length _joint_ids) s) (princ _joint_ids s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _mode
     (setq _mode (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; string _joint_ids
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _joint_ids (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass zj_robot::SetZeroResponse
  :super ros::object
  :slots (_success _message _failed_joints _success_joints ))

(defmethod zj_robot::SetZeroResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:failed_joints __failed_joints) (let (r) (dotimes (i 0) (push "" r)) r))
    ((:success_joints __success_joints) (let (r) (dotimes (i 0) (push "" r)) r))
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _failed_joints __failed_joints)
   (setq _success_joints __success_joints)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:failed_joints
   (&optional __failed_joints)
   (if __failed_joints (setq _failed_joints __failed_joints)) _failed_joints)
  (:success_joints
   (&optional __success_joints)
   (if __success_joints (setq _success_joints __success_joints)) _success_joints)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; string[] _failed_joints
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _failed_joints)) 4
    ;; string[] _success_joints
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _success_joints)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; string[] _failed_joints
     (write-long (length _failed_joints) s)
     (dolist (elem _failed_joints)
       (write-long (length elem) s) (princ elem s)
       )
     ;; string[] _success_joints
     (write-long (length _success_joints) s)
     (dolist (elem _success_joints)
       (write-long (length elem) s) (princ elem s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string[] _failed_joints
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _failed_joints (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _failed_joints i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;; string[] _success_joints
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _success_joints (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _success_joints i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;;
   self)
  )

(defclass zj_robot::SetZero
  :super ros::object
  :slots ())

(setf (get zj_robot::SetZero :md5sum-) "490a0d059662ba484cfc06e67cfb84e2")
(setf (get zj_robot::SetZero :datatype-) "zj_robot/SetZero")
(setf (get zj_robot::SetZero :request) zj_robot::SetZeroRequest)
(setf (get zj_robot::SetZero :response) zj_robot::SetZeroResponse)

(defmethod zj_robot::SetZeroRequest
  (:response () (instance zj_robot::SetZeroResponse :init)))

(setf (get zj_robot::SetZeroRequest :md5sum-) "490a0d059662ba484cfc06e67cfb84e2")
(setf (get zj_robot::SetZeroRequest :datatype-) "zj_robot/SetZeroRequest")
(setf (get zj_robot::SetZeroRequest :definition-)
      "int32 mode              # 0=进入标零模式, 1=执行标零, 2=退出标零模式, 3=查询关节映射
string joint_ids        # 逗号分隔的关节ID或名称，如 \"3,5,10\" 或 \"leftElbow,rightElbow\"
---
bool success
string message
string[] failed_joints  # 失败的关节列表
string[] success_joints # 成功的关节列表
")

(setf (get zj_robot::SetZeroResponse :md5sum-) "490a0d059662ba484cfc06e67cfb84e2")
(setf (get zj_robot::SetZeroResponse :datatype-) "zj_robot/SetZeroResponse")
(setf (get zj_robot::SetZeroResponse :definition-)
      "int32 mode              # 0=进入标零模式, 1=执行标零, 2=退出标零模式, 3=查询关节映射
string joint_ids        # 逗号分隔的关节ID或名称，如 \"3,5,10\" 或 \"leftElbow,rightElbow\"
---
bool success
string message
string[] failed_joints  # 失败的关节列表
string[] success_joints # 成功的关节列表
")



(provide :zj_robot/SetZero "490a0d059662ba484cfc06e67cfb84e2")


