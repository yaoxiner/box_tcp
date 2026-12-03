;; Auto-generated. Do not edit!


(when (boundp 'naviai_localization_msgs::MappingResult)
  (if (not (find-package "NAVIAI_LOCALIZATION_MSGS"))
    (make-package "NAVIAI_LOCALIZATION_MSGS"))
  (shadow 'MappingResult (find-package "NAVIAI_LOCALIZATION_MSGS")))
(unless (find-package "NAVIAI_LOCALIZATION_MSGS::MAPPINGRESULT")
  (make-package "NAVIAI_LOCALIZATION_MSGS::MAPPINGRESULT"))

(in-package "ROS")
;;//! \htmlinclude MappingResult.msg.html


(defclass naviai_localization_msgs::MappingResult
  :super ros::object
  :slots (_map_name _success _message ))

(defmethod naviai_localization_msgs::MappingResult
  (:init
   (&key
    ((:map_name __map_name) "")
    ((:success __success) nil)
    ((:message __message) "")
    )
   (send-super :init)
   (setq _map_name (string __map_name))
   (setq _success __success)
   (setq _message (string __message))
   self)
  (:map_name
   (&optional __map_name)
   (if __map_name (setq _map_name __map_name)) _map_name)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:serialization-length
   ()
   (+
    ;; string _map_name
    4 (length _map_name)
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _map_name
       (write-long (length _map_name) s) (princ _map_name s)
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _map_name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _map_name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get naviai_localization_msgs::MappingResult :md5sum-) "fe4d13539e5bc9d2457fcebcb7d45812")
(setf (get naviai_localization_msgs::MappingResult :datatype-) "naviai_localization_msgs/MappingResult")
(setf (get naviai_localization_msgs::MappingResult :definition-)
      "string map_name  # 地图名称
bool success    # 结果
string message  # 返回消息
")



(provide :naviai_localization_msgs/MappingResult "fe4d13539e5bc9d2457fcebcb7d45812")


