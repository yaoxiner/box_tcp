;; Auto-generated. Do not edit!


(when (boundp 'naviai_localization_msgs::MappingEnd)
  (if (not (find-package "NAVIAI_LOCALIZATION_MSGS"))
    (make-package "NAVIAI_LOCALIZATION_MSGS"))
  (shadow 'MappingEnd (find-package "NAVIAI_LOCALIZATION_MSGS")))
(unless (find-package "NAVIAI_LOCALIZATION_MSGS::MAPPINGEND")
  (make-package "NAVIAI_LOCALIZATION_MSGS::MAPPINGEND"))
(unless (find-package "NAVIAI_LOCALIZATION_MSGS::MAPPINGENDREQUEST")
  (make-package "NAVIAI_LOCALIZATION_MSGS::MAPPINGENDREQUEST"))
(unless (find-package "NAVIAI_LOCALIZATION_MSGS::MAPPINGENDRESPONSE")
  (make-package "NAVIAI_LOCALIZATION_MSGS::MAPPINGENDRESPONSE"))

(in-package "ROS")





(defclass naviai_localization_msgs::MappingEndRequest
  :super ros::object
  :slots (_method ))

(defmethod naviai_localization_msgs::MappingEndRequest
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

(defclass naviai_localization_msgs::MappingEndResponse
  :super ros::object
  :slots (_success _message ))

(defmethod naviai_localization_msgs::MappingEndResponse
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

(defclass naviai_localization_msgs::MappingEnd
  :super ros::object
  :slots ())

(setf (get naviai_localization_msgs::MappingEnd :md5sum-) "fa5c84d5a65a5a4021f12794a0fc5951")
(setf (get naviai_localization_msgs::MappingEnd :datatype-) "naviai_localization_msgs/MappingEnd")
(setf (get naviai_localization_msgs::MappingEnd :request) naviai_localization_msgs::MappingEndRequest)
(setf (get naviai_localization_msgs::MappingEnd :response) naviai_localization_msgs::MappingEndResponse)

(defmethod naviai_localization_msgs::MappingEndRequest
  (:response () (instance naviai_localization_msgs::MappingEndResponse :init)))

(setf (get naviai_localization_msgs::MappingEndRequest :md5sum-) "fa5c84d5a65a5a4021f12794a0fc5951")
(setf (get naviai_localization_msgs::MappingEndRequest :datatype-) "naviai_localization_msgs/MappingEndRequest")
(setf (get naviai_localization_msgs::MappingEndRequest :definition-)
      "int32 method
---
bool success
string message
")

(setf (get naviai_localization_msgs::MappingEndResponse :md5sum-) "fa5c84d5a65a5a4021f12794a0fc5951")
(setf (get naviai_localization_msgs::MappingEndResponse :datatype-) "naviai_localization_msgs/MappingEndResponse")
(setf (get naviai_localization_msgs::MappingEndResponse :definition-)
      "int32 method
---
bool success
string message
")



(provide :naviai_localization_msgs/MappingEnd "fa5c84d5a65a5a4021f12794a0fc5951")


