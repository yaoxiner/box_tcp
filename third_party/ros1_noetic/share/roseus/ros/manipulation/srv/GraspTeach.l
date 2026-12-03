;; Auto-generated. Do not edit!


(when (boundp 'manipulation::GraspTeach)
  (if (not (find-package "MANIPULATION"))
    (make-package "MANIPULATION"))
  (shadow 'GraspTeach (find-package "MANIPULATION")))
(unless (find-package "MANIPULATION::GRASPTEACH")
  (make-package "MANIPULATION::GRASPTEACH"))
(unless (find-package "MANIPULATION::GRASPTEACHREQUEST")
  (make-package "MANIPULATION::GRASPTEACHREQUEST"))
(unless (find-package "MANIPULATION::GRASPTEACHRESPONSE")
  (make-package "MANIPULATION::GRASPTEACHRESPONSE"))

(in-package "ROS")





(defclass manipulation::GraspTeachRequest
  :super ros::object
  :slots (_which_arm _object_label ))

(defmethod manipulation::GraspTeachRequest
  (:init
   (&key
    ((:which_arm __which_arm) "")
    ((:object_label __object_label) "")
    )
   (send-super :init)
   (setq _which_arm (string __which_arm))
   (setq _object_label (string __object_label))
   self)
  (:which_arm
   (&optional __which_arm)
   (if __which_arm (setq _which_arm __which_arm)) _which_arm)
  (:object_label
   (&optional __object_label)
   (if __object_label (setq _object_label __object_label)) _object_label)
  (:serialization-length
   ()
   (+
    ;; string _which_arm
    4 (length _which_arm)
    ;; string _object_label
    4 (length _object_label)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _which_arm
       (write-long (length _which_arm) s) (princ _which_arm s)
     ;; string _object_label
       (write-long (length _object_label) s) (princ _object_label s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _which_arm
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _which_arm (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _object_label
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _object_label (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass manipulation::GraspTeachResponse
  :super ros::object
  :slots (_success _message ))

(defmethod manipulation::GraspTeachResponse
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

(defclass manipulation::GraspTeach
  :super ros::object
  :slots ())

(setf (get manipulation::GraspTeach :md5sum-) "5e459e4de61a546721b49499591ed35f")
(setf (get manipulation::GraspTeach :datatype-) "manipulation/GraspTeach")
(setf (get manipulation::GraspTeach :request) manipulation::GraspTeachRequest)
(setf (get manipulation::GraspTeach :response) manipulation::GraspTeachResponse)

(defmethod manipulation::GraspTeachRequest
  (:response () (instance manipulation::GraspTeachResponse :init)))

(setf (get manipulation::GraspTeachRequest :md5sum-) "5e459e4de61a546721b49499591ed35f")
(setf (get manipulation::GraspTeachRequest :datatype-) "manipulation/GraspTeachRequest")
(setf (get manipulation::GraspTeachRequest :definition-)
      "# Request
string which_arm  # 手臂选择，可选值：[\"left\", \"right\"]
string object_label  # 物体名称
---
# Response
bool success  # 是否成功
string message  # 反馈信息
")

(setf (get manipulation::GraspTeachResponse :md5sum-) "5e459e4de61a546721b49499591ed35f")
(setf (get manipulation::GraspTeachResponse :datatype-) "manipulation/GraspTeachResponse")
(setf (get manipulation::GraspTeachResponse :definition-)
      "# Request
string which_arm  # 手臂选择，可选值：[\"left\", \"right\"]
string object_label  # 物体名称
---
# Response
bool success  # 是否成功
string message  # 反馈信息
")



(provide :manipulation/GraspTeach "5e459e4de61a546721b49499591ed35f")


