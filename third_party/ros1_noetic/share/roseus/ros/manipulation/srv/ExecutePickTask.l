;; Auto-generated. Do not edit!


(when (boundp 'manipulation::ExecutePickTask)
  (if (not (find-package "MANIPULATION"))
    (make-package "MANIPULATION"))
  (shadow 'ExecutePickTask (find-package "MANIPULATION")))
(unless (find-package "MANIPULATION::EXECUTEPICKTASK")
  (make-package "MANIPULATION::EXECUTEPICKTASK"))
(unless (find-package "MANIPULATION::EXECUTEPICKTASKREQUEST")
  (make-package "MANIPULATION::EXECUTEPICKTASKREQUEST"))
(unless (find-package "MANIPULATION::EXECUTEPICKTASKRESPONSE")
  (make-package "MANIPULATION::EXECUTEPICKTASKRESPONSE"))

(in-package "ROS")





(defclass manipulation::ExecutePickTaskRequest
  :super ros::object
  :slots (_target_label ))

(defmethod manipulation::ExecutePickTaskRequest
  (:init
   (&key
    ((:target_label __target_label) "")
    )
   (send-super :init)
   (setq _target_label (string __target_label))
   self)
  (:target_label
   (&optional __target_label)
   (if __target_label (setq _target_label __target_label)) _target_label)
  (:serialization-length
   ()
   (+
    ;; string _target_label
    4 (length _target_label)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _target_label
       (write-long (length _target_label) s) (princ _target_label s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _target_label
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _target_label (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass manipulation::ExecutePickTaskResponse
  :super ros::object
  :slots (_success _message ))

(defmethod manipulation::ExecutePickTaskResponse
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

(defclass manipulation::ExecutePickTask
  :super ros::object
  :slots ())

(setf (get manipulation::ExecutePickTask :md5sum-) "a973b639fc3ea74aa0db77cfad4a3f61")
(setf (get manipulation::ExecutePickTask :datatype-) "manipulation/ExecutePickTask")
(setf (get manipulation::ExecutePickTask :request) manipulation::ExecutePickTaskRequest)
(setf (get manipulation::ExecutePickTask :response) manipulation::ExecutePickTaskResponse)

(defmethod manipulation::ExecutePickTaskRequest
  (:response () (instance manipulation::ExecutePickTaskResponse :init)))

(setf (get manipulation::ExecutePickTaskRequest :md5sum-) "a973b639fc3ea74aa0db77cfad4a3f61")
(setf (get manipulation::ExecutePickTaskRequest :datatype-) "manipulation/ExecutePickTaskRequest")
(setf (get manipulation::ExecutePickTaskRequest :definition-)
      "# Request
string target_label  # 要抓取的目标物体的标签，例如 \"chip_can_ori\"
---
# Response
bool success  # 是否成功
string message  # 反馈信息
")

(setf (get manipulation::ExecutePickTaskResponse :md5sum-) "a973b639fc3ea74aa0db77cfad4a3f61")
(setf (get manipulation::ExecutePickTaskResponse :datatype-) "manipulation/ExecutePickTaskResponse")
(setf (get manipulation::ExecutePickTaskResponse :definition-)
      "# Request
string target_label  # 要抓取的目标物体的标签，例如 \"chip_can_ori\"
---
# Response
bool success  # 是否成功
string message  # 反馈信息
")



(provide :manipulation/ExecutePickTask "a973b639fc3ea74aa0db77cfad4a3f61")


