;; Auto-generated. Do not edit!


(when (boundp 'navigation::ErrorInfo)
  (if (not (find-package "NAVIGATION"))
    (make-package "NAVIGATION"))
  (shadow 'ErrorInfo (find-package "NAVIGATION")))
(unless (find-package "NAVIGATION::ERRORINFO")
  (make-package "NAVIGATION::ERRORINFO"))

(in-package "ROS")
;;//! \htmlinclude ErrorInfo.msg.html


(defclass navigation::ErrorInfo
  :super ros::object
  :slots (_code _msg ))

(defmethod navigation::ErrorInfo
  (:init
   (&key
    ((:code __code) 0)
    ((:msg __msg) "")
    )
   (send-super :init)
   (setq _code (round __code))
   (setq _msg (string __msg))
   self)
  (:code
   (&optional __code)
   (if __code (setq _code __code)) _code)
  (:msg
   (&optional __msg)
   (if __msg (setq _msg __msg)) _msg)
  (:serialization-length
   ()
   (+
    ;; int32 _code
    4
    ;; string _msg
    4 (length _msg)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _code
       (write-long _code s)
     ;; string _msg
       (write-long (length _msg) s) (princ _msg s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _code
     (setq _code (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; string _msg
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _msg (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get navigation::ErrorInfo :md5sum-) "2adfed08732c711bc176dc28c35590ff")
(setf (get navigation::ErrorInfo :datatype-) "navigation/ErrorInfo")
(setf (get navigation::ErrorInfo :definition-)
      "# ErrorInfo.msg

int32 code    # 故障码
string msg    # 故障描述
")



(provide :navigation/ErrorInfo "2adfed08732c711bc176dc28c35590ff")


