;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::Common)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'Common (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::COMMON")
  (make-package "UPPERLIMB::COMMON"))
(unless (find-package "UPPERLIMB::COMMONREQUEST")
  (make-package "UPPERLIMB::COMMONREQUEST"))
(unless (find-package "UPPERLIMB::COMMONRESPONSE")
  (make-package "UPPERLIMB::COMMONRESPONSE"))

(in-package "ROS")





(defclass upperlimb::CommonRequest
  :super ros::object
  :slots (_request ))

(defmethod upperlimb::CommonRequest
  (:init
   (&key
    ((:request __request) "")
    )
   (send-super :init)
   (setq _request (string __request))
   self)
  (:request
   (&optional __request)
   (if __request (setq _request __request)) _request)
  (:serialization-length
   ()
   (+
    ;; string _request
    4 (length _request)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _request
       (write-long (length _request) s) (princ _request s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _request
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _request (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass upperlimb::CommonResponse
  :super ros::object
  :slots (_response ))

(defmethod upperlimb::CommonResponse
  (:init
   (&key
    ((:response __response) "")
    )
   (send-super :init)
   (setq _response (string __response))
   self)
  (:response
   (&optional __response)
   (if __response (setq _response __response)) _response)
  (:serialization-length
   ()
   (+
    ;; string _response
    4 (length _response)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _response
       (write-long (length _response) s) (princ _response s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _response
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _response (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass upperlimb::Common
  :super ros::object
  :slots ())

(setf (get upperlimb::Common :md5sum-) "33ea4e5aeb30f5913da681ca459d55f3")
(setf (get upperlimb::Common :datatype-) "upperlimb/Common")
(setf (get upperlimb::Common :request) upperlimb::CommonRequest)
(setf (get upperlimb::Common :response) upperlimb::CommonResponse)

(defmethod upperlimb::CommonRequest
  (:response () (instance upperlimb::CommonResponse :init)))

(setf (get upperlimb::CommonRequest :md5sum-) "33ea4e5aeb30f5913da681ca459d55f3")
(setf (get upperlimb::CommonRequest :datatype-) "upperlimb/CommonRequest")
(setf (get upperlimb::CommonRequest :definition-)
      "string request          # 
---
string response
")

(setf (get upperlimb::CommonResponse :md5sum-) "33ea4e5aeb30f5913da681ca459d55f3")
(setf (get upperlimb::CommonResponse :datatype-) "upperlimb/CommonResponse")
(setf (get upperlimb::CommonResponse :definition-)
      "string request          # 
---
string response
")



(provide :upperlimb/Common "33ea4e5aeb30f5913da681ca459d55f3")


