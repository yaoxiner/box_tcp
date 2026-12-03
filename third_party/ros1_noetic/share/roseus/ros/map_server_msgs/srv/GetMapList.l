;; Auto-generated. Do not edit!


(when (boundp 'map_server_msgs::GetMapList)
  (if (not (find-package "MAP_SERVER_MSGS"))
    (make-package "MAP_SERVER_MSGS"))
  (shadow 'GetMapList (find-package "MAP_SERVER_MSGS")))
(unless (find-package "MAP_SERVER_MSGS::GETMAPLIST")
  (make-package "MAP_SERVER_MSGS::GETMAPLIST"))
(unless (find-package "MAP_SERVER_MSGS::GETMAPLISTREQUEST")
  (make-package "MAP_SERVER_MSGS::GETMAPLISTREQUEST"))
(unless (find-package "MAP_SERVER_MSGS::GETMAPLISTRESPONSE")
  (make-package "MAP_SERVER_MSGS::GETMAPLISTRESPONSE"))

(in-package "ROS")





(defclass map_server_msgs::GetMapListRequest
  :super ros::object
  :slots ())

(defmethod map_server_msgs::GetMapListRequest
  (:init
   (&key
    )
   (send-super :init)
   self)
  (:serialization-length
   ()
   (+
    0
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;;
   self)
  )

(defclass map_server_msgs::GetMapListResponse
  :super ros::object
  :slots (_code _message _map_name_list ))

(defmethod map_server_msgs::GetMapListResponse
  (:init
   (&key
    ((:code __code) 0)
    ((:message __message) "")
    ((:map_name_list __map_name_list) (let (r) (dotimes (i 0) (push "" r)) r))
    )
   (send-super :init)
   (setq _code (round __code))
   (setq _message (string __message))
   (setq _map_name_list __map_name_list)
   self)
  (:code
   (&optional __code)
   (if __code (setq _code __code)) _code)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:map_name_list
   (&optional __map_name_list)
   (if __map_name_list (setq _map_name_list __map_name_list)) _map_name_list)
  (:serialization-length
   ()
   (+
    ;; int32 _code
    4
    ;; string _message
    4 (length _message)
    ;; string[] _map_name_list
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _map_name_list)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _code
       (write-long _code s)
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; string[] _map_name_list
     (write-long (length _map_name_list) s)
     (dolist (elem _map_name_list)
       (write-long (length elem) s) (princ elem s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _code
     (setq _code (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string[] _map_name_list
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _map_name_list (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _map_name_list i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;;
   self)
  )

(defclass map_server_msgs::GetMapList
  :super ros::object
  :slots ())

(setf (get map_server_msgs::GetMapList :md5sum-) "b9c8f7e1a908409faf82588df4b36703")
(setf (get map_server_msgs::GetMapList :datatype-) "map_server_msgs/GetMapList")
(setf (get map_server_msgs::GetMapList :request) map_server_msgs::GetMapListRequest)
(setf (get map_server_msgs::GetMapList :response) map_server_msgs::GetMapListResponse)

(defmethod map_server_msgs::GetMapListRequest
  (:response () (instance map_server_msgs::GetMapListResponse :init)))

(setf (get map_server_msgs::GetMapListRequest :md5sum-) "b9c8f7e1a908409faf82588df4b36703")
(setf (get map_server_msgs::GetMapListRequest :datatype-) "map_server_msgs/GetMapListRequest")
(setf (get map_server_msgs::GetMapListRequest :definition-)
      "
---
int32 code
string message
string[] map_name_list
")

(setf (get map_server_msgs::GetMapListResponse :md5sum-) "b9c8f7e1a908409faf82588df4b36703")
(setf (get map_server_msgs::GetMapListResponse :datatype-) "map_server_msgs/GetMapListResponse")
(setf (get map_server_msgs::GetMapListResponse :definition-)
      "
---
int32 code
string message
string[] map_name_list
")



(provide :map_server_msgs/GetMapList "b9c8f7e1a908409faf82588df4b36703")


