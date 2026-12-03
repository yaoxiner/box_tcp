;; Auto-generated. Do not edit!


(when (boundp 'naviai_localization_msgs::Location)
  (if (not (find-package "NAVIAI_LOCALIZATION_MSGS"))
    (make-package "NAVIAI_LOCALIZATION_MSGS"))
  (shadow 'Location (find-package "NAVIAI_LOCALIZATION_MSGS")))
(unless (find-package "NAVIAI_LOCALIZATION_MSGS::LOCATION")
  (make-package "NAVIAI_LOCALIZATION_MSGS::LOCATION"))
(unless (find-package "NAVIAI_LOCALIZATION_MSGS::LOCATIONREQUEST")
  (make-package "NAVIAI_LOCALIZATION_MSGS::LOCATIONREQUEST"))
(unless (find-package "NAVIAI_LOCALIZATION_MSGS::LOCATIONRESPONSE")
  (make-package "NAVIAI_LOCALIZATION_MSGS::LOCATIONRESPONSE"))

(in-package "ROS")





(defclass naviai_localization_msgs::LocationRequest
  :super ros::object
  :slots (_method _map_path _x_pos _y_pos _z_pos _x_ori _y_ori _z_ori _w_ori ))

(defmethod naviai_localization_msgs::LocationRequest
  (:init
   (&key
    ((:method __method) "")
    ((:map_path __map_path) "")
    ((:x_pos __x_pos) 0.0)
    ((:y_pos __y_pos) 0.0)
    ((:z_pos __z_pos) 0.0)
    ((:x_ori __x_ori) 0.0)
    ((:y_ori __y_ori) 0.0)
    ((:z_ori __z_ori) 0.0)
    ((:w_ori __w_ori) 0.0)
    )
   (send-super :init)
   (setq _method (string __method))
   (setq _map_path (string __map_path))
   (setq _x_pos (float __x_pos))
   (setq _y_pos (float __y_pos))
   (setq _z_pos (float __z_pos))
   (setq _x_ori (float __x_ori))
   (setq _y_ori (float __y_ori))
   (setq _z_ori (float __z_ori))
   (setq _w_ori (float __w_ori))
   self)
  (:method
   (&optional __method)
   (if __method (setq _method __method)) _method)
  (:map_path
   (&optional __map_path)
   (if __map_path (setq _map_path __map_path)) _map_path)
  (:x_pos
   (&optional __x_pos)
   (if __x_pos (setq _x_pos __x_pos)) _x_pos)
  (:y_pos
   (&optional __y_pos)
   (if __y_pos (setq _y_pos __y_pos)) _y_pos)
  (:z_pos
   (&optional __z_pos)
   (if __z_pos (setq _z_pos __z_pos)) _z_pos)
  (:x_ori
   (&optional __x_ori)
   (if __x_ori (setq _x_ori __x_ori)) _x_ori)
  (:y_ori
   (&optional __y_ori)
   (if __y_ori (setq _y_ori __y_ori)) _y_ori)
  (:z_ori
   (&optional __z_ori)
   (if __z_ori (setq _z_ori __z_ori)) _z_ori)
  (:w_ori
   (&optional __w_ori)
   (if __w_ori (setq _w_ori __w_ori)) _w_ori)
  (:serialization-length
   ()
   (+
    ;; string _method
    4 (length _method)
    ;; string _map_path
    4 (length _map_path)
    ;; float32 _x_pos
    4
    ;; float32 _y_pos
    4
    ;; float32 _z_pos
    4
    ;; float32 _x_ori
    4
    ;; float32 _y_ori
    4
    ;; float32 _z_ori
    4
    ;; float32 _w_ori
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _method
       (write-long (length _method) s) (princ _method s)
     ;; string _map_path
       (write-long (length _map_path) s) (princ _map_path s)
     ;; float32 _x_pos
       (sys::poke _x_pos (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _y_pos
       (sys::poke _y_pos (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _z_pos
       (sys::poke _z_pos (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _x_ori
       (sys::poke _x_ori (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _y_ori
       (sys::poke _y_ori (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _z_ori
       (sys::poke _z_ori (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _w_ori
       (sys::poke _w_ori (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _method
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _method (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _map_path
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _map_path (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float32 _x_pos
     (setq _x_pos (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _y_pos
     (setq _y_pos (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _z_pos
     (setq _z_pos (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _x_ori
     (setq _x_ori (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _y_ori
     (setq _y_ori (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _z_ori
     (setq _z_ori (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _w_ori
     (setq _w_ori (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(defclass naviai_localization_msgs::LocationResponse
  :super ros::object
  :slots (_success _message ))

(defmethod naviai_localization_msgs::LocationResponse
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

(defclass naviai_localization_msgs::Location
  :super ros::object
  :slots ())

(setf (get naviai_localization_msgs::Location :md5sum-) "62c8be89a3329828833d16e4190a65d6")
(setf (get naviai_localization_msgs::Location :datatype-) "naviai_localization_msgs/Location")
(setf (get naviai_localization_msgs::Location :request) naviai_localization_msgs::LocationRequest)
(setf (get naviai_localization_msgs::Location :response) naviai_localization_msgs::LocationResponse)

(defmethod naviai_localization_msgs::LocationRequest
  (:response () (instance naviai_localization_msgs::LocationResponse :init)))

(setf (get naviai_localization_msgs::LocationRequest :md5sum-) "62c8be89a3329828833d16e4190a65d6")
(setf (get naviai_localization_msgs::LocationRequest :datatype-) "naviai_localization_msgs/LocationRequest")
(setf (get naviai_localization_msgs::LocationRequest :definition-)
      "string method
string map_path
float32 x_pos
float32 y_pos
float32 z_pos
float32 x_ori
float32 y_ori
float32 z_ori
float32 w_ori

---
bool success
string message
")

(setf (get naviai_localization_msgs::LocationResponse :md5sum-) "62c8be89a3329828833d16e4190a65d6")
(setf (get naviai_localization_msgs::LocationResponse :datatype-) "naviai_localization_msgs/LocationResponse")
(setf (get naviai_localization_msgs::LocationResponse :definition-)
      "string method
string map_path
float32 x_pos
float32 y_pos
float32 z_pos
float32 x_ori
float32 y_ori
float32 z_ori
float32 w_ori

---
bool success
string message
")



(provide :naviai_localization_msgs/Location "62c8be89a3329828833d16e4190a65d6")


