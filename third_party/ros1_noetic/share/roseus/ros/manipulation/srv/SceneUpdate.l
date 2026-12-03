;; Auto-generated. Do not edit!


(when (boundp 'manipulation::SceneUpdate)
  (if (not (find-package "MANIPULATION"))
    (make-package "MANIPULATION"))
  (shadow 'SceneUpdate (find-package "MANIPULATION")))
(unless (find-package "MANIPULATION::SCENEUPDATE")
  (make-package "MANIPULATION::SCENEUPDATE"))
(unless (find-package "MANIPULATION::SCENEUPDATEREQUEST")
  (make-package "MANIPULATION::SCENEUPDATEREQUEST"))
(unless (find-package "MANIPULATION::SCENEUPDATERESPONSE")
  (make-package "MANIPULATION::SCENEUPDATERESPONSE"))

(in-package "ROS")





(defclass manipulation::SceneUpdateRequest
  :super ros::object
  :slots (_obstacle_names ))

(defmethod manipulation::SceneUpdateRequest
  (:init
   (&key
    ((:obstacle_names __obstacle_names) (let (r) (dotimes (i 0) (push "" r)) r))
    )
   (send-super :init)
   (setq _obstacle_names __obstacle_names)
   self)
  (:obstacle_names
   (&optional __obstacle_names)
   (if __obstacle_names (setq _obstacle_names __obstacle_names)) _obstacle_names)
  (:serialization-length
   ()
   (+
    ;; string[] _obstacle_names
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _obstacle_names)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string[] _obstacle_names
     (write-long (length _obstacle_names) s)
     (dolist (elem _obstacle_names)
       (write-long (length elem) s) (princ elem s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string[] _obstacle_names
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _obstacle_names (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _obstacle_names i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;;
   self)
  )

(defclass manipulation::SceneUpdateResponse
  :super ros::object
  :slots (_success _message ))

(defmethod manipulation::SceneUpdateResponse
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

(defclass manipulation::SceneUpdate
  :super ros::object
  :slots ())

(setf (get manipulation::SceneUpdate :md5sum-) "03aeff3ca4be6a5b5cefae0d182dedd9")
(setf (get manipulation::SceneUpdate :datatype-) "manipulation/SceneUpdate")
(setf (get manipulation::SceneUpdate :request) manipulation::SceneUpdateRequest)
(setf (get manipulation::SceneUpdate :response) manipulation::SceneUpdateResponse)

(defmethod manipulation::SceneUpdateRequest
  (:response () (instance manipulation::SceneUpdateResponse :init)))

(setf (get manipulation::SceneUpdateRequest :md5sum-) "03aeff3ca4be6a5b5cefae0d182dedd9")
(setf (get manipulation::SceneUpdateRequest :datatype-) "manipulation/SceneUpdateRequest")
(setf (get manipulation::SceneUpdateRequest :definition-)
      "# Request
string[] obstacle_names  # 加载的模型名称
---
# Response
bool success  # 是否成功
string message  # 反馈信息
")

(setf (get manipulation::SceneUpdateResponse :md5sum-) "03aeff3ca4be6a5b5cefae0d182dedd9")
(setf (get manipulation::SceneUpdateResponse :datatype-) "manipulation/SceneUpdateResponse")
(setf (get manipulation::SceneUpdateResponse :definition-)
      "# Request
string[] obstacle_names  # 加载的模型名称
---
# Response
bool success  # 是否成功
string message  # 反馈信息
")



(provide :manipulation/SceneUpdate "03aeff3ca4be6a5b5cefae0d182dedd9")


