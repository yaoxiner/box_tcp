;; Auto-generated. Do not edit!


(when (boundp 'map_server_msgs::SetMap)
  (if (not (find-package "MAP_SERVER_MSGS"))
    (make-package "MAP_SERVER_MSGS"))
  (shadow 'SetMap (find-package "MAP_SERVER_MSGS")))
(unless (find-package "MAP_SERVER_MSGS::SETMAP")
  (make-package "MAP_SERVER_MSGS::SETMAP"))
(unless (find-package "MAP_SERVER_MSGS::SETMAPREQUEST")
  (make-package "MAP_SERVER_MSGS::SETMAPREQUEST"))
(unless (find-package "MAP_SERVER_MSGS::SETMAPRESPONSE")
  (make-package "MAP_SERVER_MSGS::SETMAPRESPONSE"))

(in-package "ROS")





(defclass map_server_msgs::SetMapRequest
  :super ros::object
  :slots (_map_name ))

(defmethod map_server_msgs::SetMapRequest
  (:init
   (&key
    ((:map_name __map_name) "")
    )
   (send-super :init)
   (setq _map_name (string __map_name))
   self)
  (:map_name
   (&optional __map_name)
   (if __map_name (setq _map_name __map_name)) _map_name)
  (:serialization-length
   ()
   (+
    ;; string _map_name
    4 (length _map_name)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _map_name
       (write-long (length _map_name) s) (princ _map_name s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _map_name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _map_name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass map_server_msgs::SetMapResponse
  :super ros::object
  :slots (_code _message ))

(defmethod map_server_msgs::SetMapResponse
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

(defclass map_server_msgs::SetMap
  :super ros::object
  :slots ())

(setf (get map_server_msgs::SetMap :md5sum-) "ebb6932b02e67e092dc869d526821c2a")
(setf (get map_server_msgs::SetMap :datatype-) "map_server_msgs/SetMap")
(setf (get map_server_msgs::SetMap :request) map_server_msgs::SetMapRequest)
(setf (get map_server_msgs::SetMap :response) map_server_msgs::SetMapResponse)

(defmethod map_server_msgs::SetMapRequest
  (:response () (instance map_server_msgs::SetMapResponse :init)))

(setf (get map_server_msgs::SetMapRequest :md5sum-) "ebb6932b02e67e092dc869d526821c2a")
(setf (get map_server_msgs::SetMapRequest :datatype-) "map_server_msgs/SetMapRequest")
(setf (get map_server_msgs::SetMapRequest :definition-)
      "string map_name
---
int32 code
string message
")

(setf (get map_server_msgs::SetMapResponse :md5sum-) "ebb6932b02e67e092dc869d526821c2a")
(setf (get map_server_msgs::SetMapResponse :datatype-) "map_server_msgs/SetMapResponse")
(setf (get map_server_msgs::SetMapResponse :definition-)
      "string map_name
---
int32 code
string message
")



(provide :map_server_msgs/SetMap "ebb6932b02e67e092dc869d526821c2a")


