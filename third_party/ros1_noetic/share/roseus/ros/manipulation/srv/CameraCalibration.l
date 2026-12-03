;; Auto-generated. Do not edit!


(when (boundp 'manipulation::CameraCalibration)
  (if (not (find-package "MANIPULATION"))
    (make-package "MANIPULATION"))
  (shadow 'CameraCalibration (find-package "MANIPULATION")))
(unless (find-package "MANIPULATION::CAMERACALIBRATION")
  (make-package "MANIPULATION::CAMERACALIBRATION"))
(unless (find-package "MANIPULATION::CAMERACALIBRATIONREQUEST")
  (make-package "MANIPULATION::CAMERACALIBRATIONREQUEST"))
(unless (find-package "MANIPULATION::CAMERACALIBRATIONRESPONSE")
  (make-package "MANIPULATION::CAMERACALIBRATIONRESPONSE"))

(in-package "ROS")





(defclass manipulation::CameraCalibrationRequest
  :super ros::object
  :slots (_camera_name _purpose _mode ))

(defmethod manipulation::CameraCalibrationRequest
  (:init
   (&key
    ((:camera_name __camera_name) "")
    ((:purpose __purpose) "")
    ((:mode __mode) "")
    )
   (send-super :init)
   (setq _camera_name (string __camera_name))
   (setq _purpose (string __purpose))
   (setq _mode (string __mode))
   self)
  (:camera_name
   (&optional __camera_name)
   (if __camera_name (setq _camera_name __camera_name)) _camera_name)
  (:purpose
   (&optional __purpose)
   (if __purpose (setq _purpose __purpose)) _purpose)
  (:mode
   (&optional __mode)
   (if __mode (setq _mode __mode)) _mode)
  (:serialization-length
   ()
   (+
    ;; string _camera_name
    4 (length _camera_name)
    ;; string _purpose
    4 (length _purpose)
    ;; string _mode
    4 (length _mode)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _camera_name
       (write-long (length _camera_name) s) (princ _camera_name s)
     ;; string _purpose
       (write-long (length _purpose) s) (princ _purpose s)
     ;; string _mode
       (write-long (length _mode) s) (princ _mode s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _camera_name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _camera_name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _purpose
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _purpose (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _mode
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _mode (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass manipulation::CameraCalibrationResponse
  :super ros::object
  :slots (_success _message ))

(defmethod manipulation::CameraCalibrationResponse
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

(defclass manipulation::CameraCalibration
  :super ros::object
  :slots ())

(setf (get manipulation::CameraCalibration :md5sum-) "108e5ebd7aec89bca57ffd16ddca0011")
(setf (get manipulation::CameraCalibration :datatype-) "manipulation/CameraCalibration")
(setf (get manipulation::CameraCalibration :request) manipulation::CameraCalibrationRequest)
(setf (get manipulation::CameraCalibration :response) manipulation::CameraCalibrationResponse)

(defmethod manipulation::CameraCalibrationRequest
  (:response () (instance manipulation::CameraCalibrationResponse :init)))

(setf (get manipulation::CameraCalibrationRequest :md5sum-) "108e5ebd7aec89bca57ffd16ddca0011")
(setf (get manipulation::CameraCalibrationRequest :datatype-) "manipulation/CameraCalibrationRequest")
(setf (get manipulation::CameraCalibrationRequest :definition-)
      "# Request
string camera_name  # 相机名称，可选值：[\"sacrum_to_hand\", \"left_in_hand\", \"right_in_hand\"]
string purpose  # 目的，可选值：[\"extrinsic\", \"intrinsic\"]
string mode  # 模式，可选值：[\"from_folder\", \"run_trajectory\"]
---
# Response
bool success  # 是否成功
string message  # 反馈信息
")

(setf (get manipulation::CameraCalibrationResponse :md5sum-) "108e5ebd7aec89bca57ffd16ddca0011")
(setf (get manipulation::CameraCalibrationResponse :datatype-) "manipulation/CameraCalibrationResponse")
(setf (get manipulation::CameraCalibrationResponse :definition-)
      "# Request
string camera_name  # 相机名称，可选值：[\"sacrum_to_hand\", \"left_in_hand\", \"right_in_hand\"]
string purpose  # 目的，可选值：[\"extrinsic\", \"intrinsic\"]
string mode  # 模式，可选值：[\"from_folder\", \"run_trajectory\"]
---
# Response
bool success  # 是否成功
string message  # 反馈信息
")



(provide :manipulation/CameraCalibration "108e5ebd7aec89bca57ffd16ddca0011")


