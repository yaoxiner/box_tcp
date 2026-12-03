;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::MotionsManage)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'MotionsManage (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::MOTIONSMANAGE")
  (make-package "UPPERLIMB::MOTIONSMANAGE"))
(unless (find-package "UPPERLIMB::MOTIONSMANAGEREQUEST")
  (make-package "UPPERLIMB::MOTIONSMANAGEREQUEST"))
(unless (find-package "UPPERLIMB::MOTIONSMANAGERESPONSE")
  (make-package "UPPERLIMB::MOTIONSMANAGERESPONSE"))

(in-package "ROS")





(defclass upperlimb::MotionsManageRequest
  :super ros::object
  :slots (_filename _alias ))

(defmethod upperlimb::MotionsManageRequest
  (:init
   (&key
    ((:filename __filename) "")
    ((:alias __alias) "")
    )
   (send-super :init)
   (setq _filename (string __filename))
   (setq _alias (string __alias))
   self)
  (:filename
   (&optional __filename)
   (if __filename (setq _filename __filename)) _filename)
  (:alias
   (&optional __alias)
   (if __alias (setq _alias __alias)) _alias)
  (:serialization-length
   ()
   (+
    ;; string _filename
    4 (length _filename)
    ;; string _alias
    4 (length _alias)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _filename
       (write-long (length _filename) s) (princ _filename s)
     ;; string _alias
       (write-long (length _alias) s) (princ _alias s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _filename
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _filename (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _alias
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _alias (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass upperlimb::MotionsManageResponse
  :super ros::object
  :slots (_success _message _info ))

(defmethod upperlimb::MotionsManageResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:info __info) (instance upperlimb::MotionInfo :init))
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _info __info)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:info
   (&rest __info)
   (if (keywordp (car __info))
       (send* _info __info)
     (progn
       (if __info (setq _info (car __info)))
       _info)))
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; upperlimb/MotionInfo _info
    (send _info :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; upperlimb/MotionInfo _info
       (send _info :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; upperlimb/MotionInfo _info
     (send _info :deserialize buf ptr-) (incf ptr- (send _info :serialization-length))
   ;;
   self)
  )

(defclass upperlimb::MotionsManage
  :super ros::object
  :slots ())

(setf (get upperlimb::MotionsManage :md5sum-) "a24427f785f065c2e66be93208e1f832")
(setf (get upperlimb::MotionsManage :datatype-) "upperlimb/MotionsManage")
(setf (get upperlimb::MotionsManage :request) upperlimb::MotionsManageRequest)
(setf (get upperlimb::MotionsManage :response) upperlimb::MotionsManageResponse)

(defmethod upperlimb::MotionsManageRequest
  (:response () (instance upperlimb::MotionsManageResponse :init)))

(setf (get upperlimb::MotionsManageRequest :md5sum-) "a24427f785f065c2e66be93208e1f832")
(setf (get upperlimb::MotionsManageRequest :datatype-) "upperlimb/MotionsManageRequest")
(setf (get upperlimb::MotionsManageRequest :definition-)
      "string filename              # 动作文件名称 (只检索后缀为.h5的文件,且符合内置规范的h5文件)
string alias                 # 动作别名,如果为空,默认为动作文件名称
---
bool success
string message
upperlimb/MotionInfo info    # 如果成功加载,则为该动作的详细信息. (详细信息中会返回动作文件的第一个点数据,用户可利用该点数据自行运行到第一个点,然后再决定是否执行动作文件)



# 当进行load时,alias可以为空,为空默认为动作文件名称
# 当进行unload时,filename和alias可以只传一个,也可以都传,但是都传的话,需要确保两者是匹配的,否则会unload failed

================================================================================
MSG: upperlimb/MotionInfo
string filename         # 动作文件名称
string alias            # 别名
int8 arm_type           # 关节类型
float64[] joints        # 第一个点数据
")

(setf (get upperlimb::MotionsManageResponse :md5sum-) "a24427f785f065c2e66be93208e1f832")
(setf (get upperlimb::MotionsManageResponse :datatype-) "upperlimb/MotionsManageResponse")
(setf (get upperlimb::MotionsManageResponse :definition-)
      "string filename              # 动作文件名称 (只检索后缀为.h5的文件,且符合内置规范的h5文件)
string alias                 # 动作别名,如果为空,默认为动作文件名称
---
bool success
string message
upperlimb/MotionInfo info    # 如果成功加载,则为该动作的详细信息. (详细信息中会返回动作文件的第一个点数据,用户可利用该点数据自行运行到第一个点,然后再决定是否执行动作文件)



# 当进行load时,alias可以为空,为空默认为动作文件名称
# 当进行unload时,filename和alias可以只传一个,也可以都传,但是都传的话,需要确保两者是匹配的,否则会unload failed

================================================================================
MSG: upperlimb/MotionInfo
string filename         # 动作文件名称
string alias            # 别名
int8 arm_type           # 关节类型
float64[] joints        # 第一个点数据
")



(provide :upperlimb/MotionsManage "a24427f785f065c2e66be93208e1f832")


