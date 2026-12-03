;; Auto-generated. Do not edit!


(when (boundp 'sensor::CameraInfo)
  (if (not (find-package "SENSOR"))
    (make-package "SENSOR"))
  (shadow 'CameraInfo (find-package "SENSOR")))
(unless (find-package "SENSOR::CAMERAINFO")
  (make-package "SENSOR::CAMERAINFO"))
(unless (find-package "SENSOR::CAMERAINFOREQUEST")
  (make-package "SENSOR::CAMERAINFOREQUEST"))
(unless (find-package "SENSOR::CAMERAINFORESPONSE")
  (make-package "SENSOR::CAMERAINFORESPONSE"))

(in-package "ROS")



(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))


(defclass sensor::CameraInfoRequest
  :super ros::object
  :slots ())

(defmethod sensor::CameraInfoRequest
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

(defclass sensor::CameraInfoResponse
  :super ros::object
  :slots (_success _message _camera_name _height _width _distortion_model _D _K _T_cam_body ))

(defmethod sensor::CameraInfoResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:camera_name __camera_name) "")
    ((:height __height) 0)
    ((:width __width) 0)
    ((:distortion_model __distortion_model) "")
    ((:D __D) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:K __K) (make-array 9 :initial-element 0.0 :element-type :float))
    ((:T_cam_body __T_cam_body) (instance geometry_msgs::Transform :init))
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _camera_name (string __camera_name))
   (setq _height (round __height))
   (setq _width (round __width))
   (setq _distortion_model (string __distortion_model))
   (setq _D __D)
   (setq _K __K)
   (setq _T_cam_body __T_cam_body)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:camera_name
   (&optional __camera_name)
   (if __camera_name (setq _camera_name __camera_name)) _camera_name)
  (:height
   (&optional __height)
   (if __height (setq _height __height)) _height)
  (:width
   (&optional __width)
   (if __width (setq _width __width)) _width)
  (:distortion_model
   (&optional __distortion_model)
   (if __distortion_model (setq _distortion_model __distortion_model)) _distortion_model)
  (:D
   (&optional __D)
   (if __D (setq _D __D)) _D)
  (:K
   (&optional __K)
   (if __K (setq _K __K)) _K)
  (:T_cam_body
   (&rest __T_cam_body)
   (if (keywordp (car __T_cam_body))
       (send* _T_cam_body __T_cam_body)
     (progn
       (if __T_cam_body (setq _T_cam_body (car __T_cam_body)))
       _T_cam_body)))
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; string _camera_name
    4 (length _camera_name)
    ;; uint32 _height
    4
    ;; uint32 _width
    4
    ;; string _distortion_model
    4 (length _distortion_model)
    ;; float64[] _D
    (* 8    (length _D)) 4
    ;; float64[9] _K
    (* 8    9)
    ;; geometry_msgs/Transform _T_cam_body
    (send _T_cam_body :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; string _camera_name
       (write-long (length _camera_name) s) (princ _camera_name s)
     ;; uint32 _height
       (write-long _height s)
     ;; uint32 _width
       (write-long _width s)
     ;; string _distortion_model
       (write-long (length _distortion_model) s) (princ _distortion_model s)
     ;; float64[] _D
     (write-long (length _D) s)
     (dotimes (i (length _D))
       (sys::poke (elt _D i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[9] _K
     (dotimes (i 9)
       (sys::poke (elt _K i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; geometry_msgs/Transform _T_cam_body
       (send _T_cam_body :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _camera_name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _camera_name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; uint32 _height
     (setq _height (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _width
     (setq _width (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; string _distortion_model
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _distortion_model (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float64[] _D
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _D (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _D i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;; float64[9] _K
   (dotimes (i (length _K))
     (setf (elt _K i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; geometry_msgs/Transform _T_cam_body
     (send _T_cam_body :deserialize buf ptr-) (incf ptr- (send _T_cam_body :serialization-length))
   ;;
   self)
  )

(defclass sensor::CameraInfo
  :super ros::object
  :slots ())

(setf (get sensor::CameraInfo :md5sum-) "0f2a9246811145d0564149ffa158c040")
(setf (get sensor::CameraInfo :datatype-) "sensor/CameraInfo")
(setf (get sensor::CameraInfo :request) sensor::CameraInfoRequest)
(setf (get sensor::CameraInfo :response) sensor::CameraInfoResponse)

(defmethod sensor::CameraInfoRequest
  (:response () (instance sensor::CameraInfoResponse :init)))

(setf (get sensor::CameraInfoRequest :md5sum-) "0f2a9246811145d0564149ffa158c040")
(setf (get sensor::CameraInfoRequest :datatype-) "sensor/CameraInfoRequest")
(setf (get sensor::CameraInfoRequest :definition-)
      "# Request
---
# Response
bool success   # 是否成功
string message # 返回消息
string camera_name  # 相机名称/ID, [\"CAM_A\", \"CAM_B\", \"CAM_C\", \"CAM_D\"]
uint32 height  # 图像分辨率
uint32 width   # 图像分辨率
string distortion_model  # 失真模型, e.g., \"plumb_bob\", \"radtan\"
float64[] D  # 失真系数 D (k1, k2, p1, p2, k3, ...)
# [fx, 0,  cx]
# [0,  fy, cy]
# [0,  0,  1 ]
float64[9] K  # 内参矩阵 K (3x3), 以行主序展开为9个元素的数组
geometry_msgs/Transform T_cam_body  # 外参: 相机在机器人本体坐标系下的位姿 (T_cam_body: Transform from body frame to camera frame)

================================================================================
MSG: geometry_msgs/Transform
# This represents the transform between two coordinate frames in free space.

Vector3 translation
Quaternion rotation

================================================================================
MSG: geometry_msgs/Vector3
# This represents a vector in free space. 
# It is only meant to represent a direction. Therefore, it does not
# make sense to apply a translation to it (e.g., when applying a 
# generic rigid transformation to a Vector3, tf2 will only apply the
# rotation). If you want your data to be translatable too, use the
# geometry_msgs/Point message instead.

float64 x
float64 y
float64 z
================================================================================
MSG: geometry_msgs/Quaternion
# This represents an orientation in free space in quaternion form.

float64 x
float64 y
float64 z
float64 w
")

(setf (get sensor::CameraInfoResponse :md5sum-) "0f2a9246811145d0564149ffa158c040")
(setf (get sensor::CameraInfoResponse :datatype-) "sensor/CameraInfoResponse")
(setf (get sensor::CameraInfoResponse :definition-)
      "# Request
---
# Response
bool success   # 是否成功
string message # 返回消息
string camera_name  # 相机名称/ID, [\"CAM_A\", \"CAM_B\", \"CAM_C\", \"CAM_D\"]
uint32 height  # 图像分辨率
uint32 width   # 图像分辨率
string distortion_model  # 失真模型, e.g., \"plumb_bob\", \"radtan\"
float64[] D  # 失真系数 D (k1, k2, p1, p2, k3, ...)
# [fx, 0,  cx]
# [0,  fy, cy]
# [0,  0,  1 ]
float64[9] K  # 内参矩阵 K (3x3), 以行主序展开为9个元素的数组
geometry_msgs/Transform T_cam_body  # 外参: 相机在机器人本体坐标系下的位姿 (T_cam_body: Transform from body frame to camera frame)

================================================================================
MSG: geometry_msgs/Transform
# This represents the transform between two coordinate frames in free space.

Vector3 translation
Quaternion rotation

================================================================================
MSG: geometry_msgs/Vector3
# This represents a vector in free space. 
# It is only meant to represent a direction. Therefore, it does not
# make sense to apply a translation to it (e.g., when applying a 
# generic rigid transformation to a Vector3, tf2 will only apply the
# rotation). If you want your data to be translatable too, use the
# geometry_msgs/Point message instead.

float64 x
float64 y
float64 z
================================================================================
MSG: geometry_msgs/Quaternion
# This represents an orientation in free space in quaternion form.

float64 x
float64 y
float64 z
float64 w
")



(provide :sensor/CameraInfo "0f2a9246811145d0564149ffa158c040")


