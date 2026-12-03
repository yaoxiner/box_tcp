;; Auto-generated. Do not edit!


(when (boundp 'zj_robot::FaceShow)
  (if (not (find-package "ZJ_ROBOT"))
    (make-package "ZJ_ROBOT"))
  (shadow 'FaceShow (find-package "ZJ_ROBOT")))
(unless (find-package "ZJ_ROBOT::FACESHOW")
  (make-package "ZJ_ROBOT::FACESHOW"))
(unless (find-package "ZJ_ROBOT::FACESHOWREQUEST")
  (make-package "ZJ_ROBOT::FACESHOWREQUEST"))
(unless (find-package "ZJ_ROBOT::FACESHOWRESPONSE")
  (make-package "ZJ_ROBOT::FACESHOWRESPONSE"))

(in-package "ROS")





(defclass zj_robot::FaceShowRequest
  :super ros::object
  :slots (_media_path _loop _duration ))

(defmethod zj_robot::FaceShowRequest
  (:init
   (&key
    ((:media_path __media_path) "")
    ((:loop __loop) nil)
    ((:duration __duration) 0.0)
    )
   (send-super :init)
   (setq _media_path (string __media_path))
   (setq _loop __loop)
   (setq _duration (float __duration))
   self)
  (:media_path
   (&optional __media_path)
   (if __media_path (setq _media_path __media_path)) _media_path)
  (:loop
   (&optional (__loop :null))
   (if (not (eq __loop :null)) (setq _loop __loop)) _loop)
  (:duration
   (&optional __duration)
   (if __duration (setq _duration __duration)) _duration)
  (:serialization-length
   ()
   (+
    ;; string _media_path
    4 (length _media_path)
    ;; bool _loop
    1
    ;; float32 _duration
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _media_path
       (write-long (length _media_path) s) (princ _media_path s)
     ;; bool _loop
       (if _loop (write-byte -1 s) (write-byte 0 s))
     ;; float32 _duration
       (sys::poke _duration (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _media_path
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _media_path (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; bool _loop
     (setq _loop (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; float32 _duration
     (setq _duration (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(defclass zj_robot::FaceShowResponse
  :super ros::object
  :slots (_success _message _status_code ))

(defmethod zj_robot::FaceShowResponse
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

(defclass zj_robot::FaceShow
  :super ros::object
  :slots ())

(setf (get zj_robot::FaceShow :md5sum-) "ab87f5494a52c6a3f5b8ba3e79e311ab")
(setf (get zj_robot::FaceShow :datatype-) "zj_robot/FaceShow")
(setf (get zj_robot::FaceShow :request) zj_robot::FaceShowRequest)
(setf (get zj_robot::FaceShow :response) zj_robot::FaceShowResponse)

(defmethod zj_robot::FaceShowRequest
  (:response () (instance zj_robot::FaceShowResponse :init)))

(setf (get zj_robot::FaceShowRequest :md5sum-) "ab87f5494a52c6a3f5b8ba3e79e311ab")
(setf (get zj_robot::FaceShowRequest :datatype-) "zj_robot/FaceShowRequest")
(setf (get zj_robot::FaceShowRequest :definition-)
      "# 请求部分：指定要播放的媒体信息
string media_path    # 媒体文件路径，可以是图片或视频
bool loop            # 是否循环播放，true为循环，false为播放一次
float32 duration       # 播放时长(秒)，0表示直到结束
---
# 响应部分：返回播放操作的结果
bool success         # 操作是否成功
string message       # 状态信息，如成功或错误原因
int32 status_code    # 状态码，0表示成功，非0表示错误类型

")

(setf (get zj_robot::FaceShowResponse :md5sum-) "ab87f5494a52c6a3f5b8ba3e79e311ab")
(setf (get zj_robot::FaceShowResponse :datatype-) "zj_robot/FaceShowResponse")
(setf (get zj_robot::FaceShowResponse :definition-)
      "# 请求部分：指定要播放的媒体信息
string media_path    # 媒体文件路径，可以是图片或视频
bool loop            # 是否循环播放，true为循环，false为播放一次
float32 duration       # 播放时长(秒)，0表示直到结束
---
# 响应部分：返回播放操作的结果
bool success         # 操作是否成功
string message       # 状态信息，如成功或错误原因
int32 status_code    # 状态码，0表示成功，非0表示错误类型

")



(provide :zj_robot/FaceShow "ab87f5494a52c6a3f5b8ba3e79e311ab")


