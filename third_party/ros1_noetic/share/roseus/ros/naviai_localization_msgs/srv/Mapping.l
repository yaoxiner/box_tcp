;; Auto-generated. Do not edit!


(when (boundp 'naviai_localization_msgs::Mapping)
  (if (not (find-package "NAVIAI_LOCALIZATION_MSGS"))
    (make-package "NAVIAI_LOCALIZATION_MSGS"))
  (shadow 'Mapping (find-package "NAVIAI_LOCALIZATION_MSGS")))
(unless (find-package "NAVIAI_LOCALIZATION_MSGS::MAPPING")
  (make-package "NAVIAI_LOCALIZATION_MSGS::MAPPING"))
(unless (find-package "NAVIAI_LOCALIZATION_MSGS::MAPPINGREQUEST")
  (make-package "NAVIAI_LOCALIZATION_MSGS::MAPPINGREQUEST"))
(unless (find-package "NAVIAI_LOCALIZATION_MSGS::MAPPINGRESPONSE")
  (make-package "NAVIAI_LOCALIZATION_MSGS::MAPPINGRESPONSE"))

(in-package "ROS")





(defclass naviai_localization_msgs::MappingRequest
  :super ros::object
  :slots (_map_name _z_floor _z_ceil _resolution _scene ))

(defmethod naviai_localization_msgs::MappingRequest
  (:init
   (&key
    ((:map_name __map_name) "")
    ((:z_floor __z_floor) 0.0)
    ((:z_ceil __z_ceil) 0.0)
    ((:resolution __resolution) 0.0)
    ((:scene __scene) 0)
    )
   (send-super :init)
   (setq _map_name (string __map_name))
   (setq _z_floor (float __z_floor))
   (setq _z_ceil (float __z_ceil))
   (setq _resolution (float __resolution))
   (setq _scene (round __scene))
   self)
  (:map_name
   (&optional __map_name)
   (if __map_name (setq _map_name __map_name)) _map_name)
  (:z_floor
   (&optional __z_floor)
   (if __z_floor (setq _z_floor __z_floor)) _z_floor)
  (:z_ceil
   (&optional __z_ceil)
   (if __z_ceil (setq _z_ceil __z_ceil)) _z_ceil)
  (:resolution
   (&optional __resolution)
   (if __resolution (setq _resolution __resolution)) _resolution)
  (:scene
   (&optional __scene)
   (if __scene (setq _scene __scene)) _scene)
  (:serialization-length
   ()
   (+
    ;; string _map_name
    4 (length _map_name)
    ;; float32 _z_floor
    4
    ;; float32 _z_ceil
    4
    ;; float32 _resolution
    4
    ;; int32 _scene
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _map_name
       (write-long (length _map_name) s) (princ _map_name s)
     ;; float32 _z_floor
       (sys::poke _z_floor (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _z_ceil
       (sys::poke _z_ceil (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _resolution
       (sys::poke _resolution (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; int32 _scene
       (write-long _scene s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _map_name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _map_name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float32 _z_floor
     (setq _z_floor (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _z_ceil
     (setq _z_ceil (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _resolution
     (setq _resolution (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; int32 _scene
     (setq _scene (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass naviai_localization_msgs::MappingResponse
  :super ros::object
  :slots (_success _message ))

(defmethod naviai_localization_msgs::MappingResponse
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

(defclass naviai_localization_msgs::Mapping
  :super ros::object
  :slots ())

(setf (get naviai_localization_msgs::Mapping :md5sum-) "1fea0c19aa37d4ec2d1f54ec72430121")
(setf (get naviai_localization_msgs::Mapping :datatype-) "naviai_localization_msgs/Mapping")
(setf (get naviai_localization_msgs::Mapping :request) naviai_localization_msgs::MappingRequest)
(setf (get naviai_localization_msgs::Mapping :response) naviai_localization_msgs::MappingResponse)

(defmethod naviai_localization_msgs::MappingRequest
  (:response () (instance naviai_localization_msgs::MappingResponse :init)))

(setf (get naviai_localization_msgs::MappingRequest :md5sum-) "1fea0c19aa37d4ec2d1f54ec72430121")
(setf (get naviai_localization_msgs::MappingRequest :datatype-) "naviai_localization_msgs/MappingRequest")
(setf (get naviai_localization_msgs::MappingRequest :definition-)
      "string map_name
float32 z_floor
float32 z_ceil
float32 resolution
int32 scene
---
bool success
string message
")

(setf (get naviai_localization_msgs::MappingResponse :md5sum-) "1fea0c19aa37d4ec2d1f54ec72430121")
(setf (get naviai_localization_msgs::MappingResponse :datatype-) "naviai_localization_msgs/MappingResponse")
(setf (get naviai_localization_msgs::MappingResponse :definition-)
      "string map_name
float32 z_floor
float32 z_ceil
float32 resolution
int32 scene
---
bool success
string message
")



(provide :naviai_localization_msgs/Mapping "1fea0c19aa37d4ec2d1f54ec72430121")


