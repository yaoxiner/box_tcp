;; Auto-generated. Do not edit!


(when (boundp 'naviai_localization_msgs::Post_processing)
  (if (not (find-package "NAVIAI_LOCALIZATION_MSGS"))
    (make-package "NAVIAI_LOCALIZATION_MSGS"))
  (shadow 'Post_processing (find-package "NAVIAI_LOCALIZATION_MSGS")))
(unless (find-package "NAVIAI_LOCALIZATION_MSGS::POST_PROCESSING")
  (make-package "NAVIAI_LOCALIZATION_MSGS::POST_PROCESSING"))
(unless (find-package "NAVIAI_LOCALIZATION_MSGS::POST_PROCESSINGREQUEST")
  (make-package "NAVIAI_LOCALIZATION_MSGS::POST_PROCESSINGREQUEST"))
(unless (find-package "NAVIAI_LOCALIZATION_MSGS::POST_PROCESSINGRESPONSE")
  (make-package "NAVIAI_LOCALIZATION_MSGS::POST_PROCESSINGRESPONSE"))

(in-package "ROS")





(defclass naviai_localization_msgs::Post_processingRequest
  :super ros::object
  :slots (_method ))

(defmethod naviai_localization_msgs::Post_processingRequest
  (:init
   (&key
    ((:method __method) 0)
    )
   (send-super :init)
   (setq _method (round __method))
   self)
  (:method
   (&optional __method)
   (if __method (setq _method __method)) _method)
  (:serialization-length
   ()
   (+
    ;; int32 _method
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _method
       (write-long _method s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _method
     (setq _method (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass naviai_localization_msgs::Post_processingResponse
  :super ros::object
  :slots (_success _message ))

(defmethod naviai_localization_msgs::Post_processingResponse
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

(defclass naviai_localization_msgs::Post_processing
  :super ros::object
  :slots ())

(setf (get naviai_localization_msgs::Post_processing :md5sum-) "fa5c84d5a65a5a4021f12794a0fc5951")
(setf (get naviai_localization_msgs::Post_processing :datatype-) "naviai_localization_msgs/Post_processing")
(setf (get naviai_localization_msgs::Post_processing :request) naviai_localization_msgs::Post_processingRequest)
(setf (get naviai_localization_msgs::Post_processing :response) naviai_localization_msgs::Post_processingResponse)

(defmethod naviai_localization_msgs::Post_processingRequest
  (:response () (instance naviai_localization_msgs::Post_processingResponse :init)))

(setf (get naviai_localization_msgs::Post_processingRequest :md5sum-) "fa5c84d5a65a5a4021f12794a0fc5951")
(setf (get naviai_localization_msgs::Post_processingRequest :datatype-) "naviai_localization_msgs/Post_processingRequest")
(setf (get naviai_localization_msgs::Post_processingRequest :definition-)
      "int32 method
---
bool success
string message
")

(setf (get naviai_localization_msgs::Post_processingResponse :md5sum-) "fa5c84d5a65a5a4021f12794a0fc5951")
(setf (get naviai_localization_msgs::Post_processingResponse :datatype-) "naviai_localization_msgs/Post_processingResponse")
(setf (get naviai_localization_msgs::Post_processingResponse :definition-)
      "int32 method
---
bool success
string message
")



(provide :naviai_localization_msgs/Post_processing "fa5c84d5a65a5a4021f12794a0fc5951")


