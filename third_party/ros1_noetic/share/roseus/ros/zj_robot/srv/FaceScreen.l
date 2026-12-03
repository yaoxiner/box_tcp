;; Auto-generated. Do not edit!


(when (boundp 'zj_robot::FaceScreen)
  (if (not (find-package "ZJ_ROBOT"))
    (make-package "ZJ_ROBOT"))
  (shadow 'FaceScreen (find-package "ZJ_ROBOT")))
(unless (find-package "ZJ_ROBOT::FACESCREEN")
  (make-package "ZJ_ROBOT::FACESCREEN"))
(unless (find-package "ZJ_ROBOT::FACESCREENREQUEST")
  (make-package "ZJ_ROBOT::FACESCREENREQUEST"))
(unless (find-package "ZJ_ROBOT::FACESCREENRESPONSE")
  (make-package "ZJ_ROBOT::FACESCREENRESPONSE"))

(in-package "ROS")





(defclass zj_robot::FaceScreenRequest
  :super ros::object
  :slots (_text _force_stop ))

(defmethod zj_robot::FaceScreenRequest
  (:init
   (&key
    ((:text __text) "")
    ((:force_stop __force_stop) nil)
    )
   (send-super :init)
   (setq _text (string __text))
   (setq _force_stop __force_stop)
   self)
  (:text
   (&optional __text)
   (if __text (setq _text __text)) _text)
  (:force_stop
   (&optional (__force_stop :null))
   (if (not (eq __force_stop :null)) (setq _force_stop __force_stop)) _force_stop)
  (:serialization-length
   ()
   (+
    ;; string _text
    4 (length _text)
    ;; bool _force_stop
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _text
       (write-long (length _text) s) (princ _text s)
     ;; bool _force_stop
       (if _force_stop (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _text
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _text (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; bool _force_stop
     (setq _force_stop (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass zj_robot::FaceScreenResponse
  :super ros::object
  :slots (_success _message _status_code ))

(defmethod zj_robot::FaceScreenResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:status_code __status_code) 0)
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _status_code (round __status_code))
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:status_code
   (&optional __status_code)
   (if __status_code (setq _status_code __status_code)) _status_code)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; int32 _status_code
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; int32 _status_code
       (write-long _status_code s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; int32 _status_code
     (setq _status_code (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass zj_robot::FaceScreen
  :super ros::object
  :slots ())

(setf (get zj_robot::FaceScreen :md5sum-) "18bec516dae4b5de9ae6929c0e22b2e2")
(setf (get zj_robot::FaceScreen :datatype-) "zj_robot/FaceScreen")
(setf (get zj_robot::FaceScreen :request) zj_robot::FaceScreenRequest)
(setf (get zj_robot::FaceScreen :response) zj_robot::FaceScreenResponse)

(defmethod zj_robot::FaceScreenRequest
  (:response () (instance zj_robot::FaceScreenResponse :init)))

(setf (get zj_robot::FaceScreenRequest :md5sum-) "18bec516dae4b5de9ae6929c0e22b2e2")
(setf (get zj_robot::FaceScreenRequest :datatype-) "zj_robot/FaceScreenRequest")
(setf (get zj_robot::FaceScreenRequest :definition-)
      "# text_display.srv
string text           # 要展示的内容，可以为空
bool force_stop       # 是否强制终止当前显示
---
bool success          # 是否成功
string message        # 返回提示或异常信息
int32 status_code     #状态码（0 = 成功，1 = 无活跃显示，2 = 显示冲突，3 = 初始化失败）

")

(setf (get zj_robot::FaceScreenResponse :md5sum-) "18bec516dae4b5de9ae6929c0e22b2e2")
(setf (get zj_robot::FaceScreenResponse :datatype-) "zj_robot/FaceScreenResponse")
(setf (get zj_robot::FaceScreenResponse :definition-)
      "# text_display.srv
string text           # 要展示的内容，可以为空
bool force_stop       # 是否强制终止当前显示
---
bool success          # 是否成功
string message        # 返回提示或异常信息
int32 status_code     #状态码（0 = 成功，1 = 无活跃显示，2 = 显示冲突，3 = 初始化失败）

")



(provide :zj_robot/FaceScreen "18bec516dae4b5de9ae6929c0e22b2e2")


