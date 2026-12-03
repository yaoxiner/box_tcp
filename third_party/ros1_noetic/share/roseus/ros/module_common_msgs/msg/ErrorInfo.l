;; Auto-generated. Do not edit!


(when (boundp 'module_common_msgs::ErrorInfo)
  (if (not (find-package "MODULE_COMMON_MSGS"))
    (make-package "MODULE_COMMON_MSGS"))
  (shadow 'ErrorInfo (find-package "MODULE_COMMON_MSGS")))
(unless (find-package "MODULE_COMMON_MSGS::ERRORINFO")
  (make-package "MODULE_COMMON_MSGS::ERRORINFO"))

(in-package "ROS")
;;//! \htmlinclude ErrorInfo.msg.html


(defclass module_common_msgs::ErrorInfo
  :super ros::object
  :slots (_code _message ))

(defmethod module_common_msgs::ErrorInfo
  (:init
   (&key
    ((:code __code) 0)
    ((:message __message) "")
    )
   (send-super :init)
   (setq _code (round __code))
   (setq _message (string __message))
   self)
  (:code
   (&optional __code)
   (if __code (setq _code __code)) _code)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:serialization-length
   ()
   (+
    ;; int32 _code
    4
    ;; string _message
    4 (length _message)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _code
       (write-long _code s)
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _code
     (setq _code (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get module_common_msgs::ErrorInfo :md5sum-) "fd26ad6567b9d883df99cfd2cd02a4e8")
(setf (get module_common_msgs::ErrorInfo :datatype-) "module_common_msgs/ErrorInfo")
(setf (get module_common_msgs::ErrorInfo :definition-)
      "int32 code          # 算法错误码
string message      # 错误码详细信息
")



(provide :module_common_msgs/ErrorInfo "fd26ad6567b9d883df99cfd2cd02a4e8")


