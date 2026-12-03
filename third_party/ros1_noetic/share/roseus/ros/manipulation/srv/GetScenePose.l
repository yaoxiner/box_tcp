;; Auto-generated. Do not edit!


(when (boundp 'manipulation::GetScenePose)
  (if (not (find-package "MANIPULATION"))
    (make-package "MANIPULATION"))
  (shadow 'GetScenePose (find-package "MANIPULATION")))
(unless (find-package "MANIPULATION::GETSCENEPOSE")
  (make-package "MANIPULATION::GETSCENEPOSE"))
(unless (find-package "MANIPULATION::GETSCENEPOSEREQUEST")
  (make-package "MANIPULATION::GETSCENEPOSEREQUEST"))
(unless (find-package "MANIPULATION::GETSCENEPOSERESPONSE")
  (make-package "MANIPULATION::GETSCENEPOSERESPONSE"))

(in-package "ROS")



(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))


(defclass manipulation::GetScenePoseRequest
  :super ros::object
  :slots (_scene_id ))

(defmethod manipulation::GetScenePoseRequest
  (:init
   (&key
    ((:scene_id __scene_id) 0)
    )
   (send-super :init)
   (setq _scene_id (round __scene_id))
   self)
  (:scene_id
   (&optional __scene_id)
   (if __scene_id (setq _scene_id __scene_id)) _scene_id)
  (:serialization-length
   ()
   (+
    ;; int16 _scene_id
    2
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int16 _scene_id
       (write-word _scene_id s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int16 _scene_id
     (setq _scene_id (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;;
   self)
  )

(defclass manipulation::GetScenePoseResponse
  :super ros::object
  :slots (_success _message _which_scene _scene_poses ))

(defmethod manipulation::GetScenePoseResponse
  (:init
   (&key
    ((:success __success) (let (r) (dotimes (i 0) (push nil r)) r))
    ((:message __message) "")
    ((:which_scene __which_scene) "")
    ((:scene_poses __scene_poses) ())
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _which_scene (string __which_scene))
   (setq _scene_poses __scene_poses)
   self)
  (:success
   (&optional __success)
   (if __success (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:which_scene
   (&optional __which_scene)
   (if __which_scene (setq _which_scene __which_scene)) _which_scene)
  (:scene_poses
   (&rest __scene_poses)
   (if (keywordp (car __scene_poses))
       (send* _scene_poses __scene_poses)
     (progn
       (if __scene_poses (setq _scene_poses (car __scene_poses)))
       _scene_poses)))
  (:serialization-length
   ()
   (+
    ;; bool[] _success
    (* 1    (length _success)) 4
    ;; string _message
    4 (length _message)
    ;; string _which_scene
    4 (length _which_scene)
    ;; geometry_msgs/Pose[] _scene_poses
    (apply #'+ (send-all _scene_poses :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool[] _success
     (write-long (length _success) s)
     (dotimes (i (length _success))
       (if (elt _success i) (write-byte -1 s) (write-byte 0 s))
       )
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; string _which_scene
       (write-long (length _which_scene) s) (princ _which_scene s)
     ;; geometry_msgs/Pose[] _scene_poses
     (write-long (length _scene_poses) s)
     (dolist (elem _scene_poses)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool[] _success
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _success (make-list n))
     (dotimes (i n)
     (setf (elt _success i) (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
     ))
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _which_scene
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _which_scene (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; geometry_msgs/Pose[] _scene_poses
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _scene_poses (let (r) (dotimes (i n) (push (instance geometry_msgs::Pose :init) r)) r))
     (dolist (elem- _scene_poses)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(defclass manipulation::GetScenePose
  :super ros::object
  :slots ())

(setf (get manipulation::GetScenePose :md5sum-) "aee211f28cd13321c7ad1ed9423cc369")
(setf (get manipulation::GetScenePose :datatype-) "manipulation/GetScenePose")
(setf (get manipulation::GetScenePose :request) manipulation::GetScenePoseRequest)
(setf (get manipulation::GetScenePose :response) manipulation::GetScenePoseResponse)

(defmethod manipulation::GetScenePoseRequest
  (:response () (instance manipulation::GetScenePoseResponse :init)))

(setf (get manipulation::GetScenePoseRequest :md5sum-) "aee211f28cd13321c7ad1ed9423cc369")
(setf (get manipulation::GetScenePoseRequest :datatype-) "manipulation/GetScenePoseRequest")
(setf (get manipulation::GetScenePoseRequest :definition-)
      "# Request
int16 scene_id  # 场景ID
---
# Response
bool[] success  # 是否成功
string message  # 反馈信息
string which_scene  # 场景名称
geometry_msgs/Pose[] scene_poses  # 场景位姿


================================================================================
MSG: geometry_msgs/Pose
# A representation of pose in free space, composed of position and orientation. 
Point position
Quaternion orientation

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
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

(setf (get manipulation::GetScenePoseResponse :md5sum-) "aee211f28cd13321c7ad1ed9423cc369")
(setf (get manipulation::GetScenePoseResponse :datatype-) "manipulation/GetScenePoseResponse")
(setf (get manipulation::GetScenePoseResponse :definition-)
      "# Request
int16 scene_id  # 场景ID
---
# Response
bool[] success  # 是否成功
string message  # 反馈信息
string which_scene  # 场景名称
geometry_msgs/Pose[] scene_poses  # 场景位姿


================================================================================
MSG: geometry_msgs/Pose
# A representation of pose in free space, composed of position and orientation. 
Point position
Quaternion orientation

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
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



(provide :manipulation/GetScenePose "aee211f28cd13321c7ad1ed9423cc369")


