;; Auto-generated. Do not edit!


(when (boundp 'zj_robot::WifiList)
  (if (not (find-package "ZJ_ROBOT"))
    (make-package "ZJ_ROBOT"))
  (shadow 'WifiList (find-package "ZJ_ROBOT")))
(unless (find-package "ZJ_ROBOT::WIFILIST")
  (make-package "ZJ_ROBOT::WIFILIST"))
(unless (find-package "ZJ_ROBOT::WIFILISTREQUEST")
  (make-package "ZJ_ROBOT::WIFILISTREQUEST"))
(unless (find-package "ZJ_ROBOT::WIFILISTRESPONSE")
  (make-package "ZJ_ROBOT::WIFILISTRESPONSE"))

(in-package "ROS")





(defclass zj_robot::WifiListRequest
  :super ros::object
  :slots ())

(defmethod zj_robot::WifiListRequest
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

(defclass zj_robot::WifiListResponse
  :super ros::object
  :slots (_success _message _wifi_count _wifi_names ))

(defmethod zj_robot::WifiListResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:wifi_count __wifi_count) 0)
    ((:wifi_names __wifi_names) (let (r) (dotimes (i 0) (push "" r)) r))
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _wifi_count (round __wifi_count))
   (setq _wifi_names __wifi_names)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:wifi_count
   (&optional __wifi_count)
   (if __wifi_count (setq _wifi_count __wifi_count)) _wifi_count)
  (:wifi_names
   (&optional __wifi_names)
   (if __wifi_names (setq _wifi_names __wifi_names)) _wifi_names)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; int32 _wifi_count
    4
    ;; string[] _wifi_names
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _wifi_names)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; int32 _wifi_count
       (write-long _wifi_count s)
     ;; string[] _wifi_names
     (write-long (length _wifi_names) s)
     (dolist (elem _wifi_names)
       (write-long (length elem) s) (princ elem s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; int32 _wifi_count
     (setq _wifi_count (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; string[] _wifi_names
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _wifi_names (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _wifi_names i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;;
   self)
  )

(defclass zj_robot::WifiList
  :super ros::object
  :slots ())

(setf (get zj_robot::WifiList :md5sum-) "da16fc92e3ccd28d27095195043ba65e")
(setf (get zj_robot::WifiList :datatype-) "zj_robot/WifiList")
(setf (get zj_robot::WifiList :request) zj_robot::WifiListRequest)
(setf (get zj_robot::WifiList :response) zj_robot::WifiListResponse)

(defmethod zj_robot::WifiListRequest
  (:response () (instance zj_robot::WifiListResponse :init)))

(setf (get zj_robot::WifiListRequest :md5sum-) "da16fc92e3ccd28d27095195043ba65e")
(setf (get zj_robot::WifiListRequest :datatype-) "zj_robot/WifiListRequest")
(setf (get zj_robot::WifiListRequest :definition-)
      "# 请求部分（无参数）
---
# 响应部分
bool success             # 操作是否成功
string message           # 状态描述（成功/错误信息）
int32 wifi_count         # WiFi热点数量
string[] wifi_names      # WiFi信息数组，格式：\"BSSID|SSID\"（例如：\"14:D8:64:73:95:0C|teleoperation_1\"）
")

(setf (get zj_robot::WifiListResponse :md5sum-) "da16fc92e3ccd28d27095195043ba65e")
(setf (get zj_robot::WifiListResponse :datatype-) "zj_robot/WifiListResponse")
(setf (get zj_robot::WifiListResponse :definition-)
      "# 请求部分（无参数）
---
# 响应部分
bool success             # 操作是否成功
string message           # 状态描述（成功/错误信息）
int32 wifi_count         # WiFi热点数量
string[] wifi_names      # WiFi信息数组，格式：\"BSSID|SSID\"（例如：\"14:D8:64:73:95:0C|teleoperation_1\"）
")



(provide :zj_robot/WifiList "da16fc92e3ccd28d27095195043ba65e")


