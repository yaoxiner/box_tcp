;; Auto-generated. Do not edit!


(when (boundp 'hand::Gesture)
  (if (not (find-package "HAND"))
    (make-package "HAND"))
  (shadow 'Gesture (find-package "HAND")))
(unless (find-package "HAND::GESTURE")
  (make-package "HAND::GESTURE"))
(unless (find-package "HAND::GESTUREREQUEST")
  (make-package "HAND::GESTUREREQUEST"))
(unless (find-package "HAND::GESTURERESPONSE")
  (make-package "HAND::GESTURERESPONSE"))

(in-package "ROS")





(defclass hand::GestureRequest
  :super ros::object
  :slots (_gesture_name ))

(defmethod hand::GestureRequest
  (:init
   (&key
    ((:gesture_name __gesture_name) (let (r) (dotimes (i 0) (push "" r)) r))
    )
   (send-super :init)
   (setq _gesture_name __gesture_name)
   self)
  (:gesture_name
   (&optional __gesture_name)
   (if __gesture_name (setq _gesture_name __gesture_name)) _gesture_name)
  (:serialization-length
   ()
   (+
    ;; string[] _gesture_name
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _gesture_name)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string[] _gesture_name
     (write-long (length _gesture_name) s)
     (dolist (elem _gesture_name)
       (write-long (length elem) s) (princ elem s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string[] _gesture_name
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _gesture_name (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _gesture_name i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;;
   self)
  )

(defclass hand::GestureResponse
  :super ros::object
  :slots (_success _message ))

(defmethod hand::GestureResponse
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

(defclass hand::Gesture
  :super ros::object
  :slots ())

(setf (get hand::Gesture :md5sum-) "8203578f9e7cd9a8c1f57204f3066ce1")
(setf (get hand::Gesture :datatype-) "hand/Gesture")
(setf (get hand::Gesture :request) hand::GestureRequest)
(setf (get hand::Gesture :response) hand::GestureResponse)

(defmethod hand::GestureRequest
  (:response () (instance hand::GestureResponse :init)))

(setf (get hand::GestureRequest :md5sum-) "8203578f9e7cd9a8c1f57204f3066ce1")
(setf (get hand::GestureRequest :datatype-) "hand/GestureRequest")
(setf (get hand::GestureRequest :definition-)
      "string[] gesture_name                   # 手势名称,大小写不敏感(当控制一只手时,索引0生效,当控制两只手时,索引0为左手,索引1为右手)
---
bool success                            # 执行结果,该结果只反映命令的调用结果,并不能代表动作是否执行到位   
string message                          # 提示信息







# -----------------------------------------------------------------
# gesture_name

# RESET
# ROCK
# ONE
# TWO
# THREE
# FOUR
# FIVE
# YEAH
# POINTING_UP
# THUMPS_UP
# ILOVEYOU
# BIU
# FUCK

# Tips
# 可能会存在当前手的状态如果直接控制手势运动的话,会出现无法运动到指定手势的情况
# 该数据只用来进行单次控制运动,无法通过设置手势数组状态进行连续的控制

# -----------------------------------------------------------------

")

(setf (get hand::GestureResponse :md5sum-) "8203578f9e7cd9a8c1f57204f3066ce1")
(setf (get hand::GestureResponse :datatype-) "hand/GestureResponse")
(setf (get hand::GestureResponse :definition-)
      "string[] gesture_name                   # 手势名称,大小写不敏感(当控制一只手时,索引0生效,当控制两只手时,索引0为左手,索引1为右手)
---
bool success                            # 执行结果,该结果只反映命令的调用结果,并不能代表动作是否执行到位   
string message                          # 提示信息







# -----------------------------------------------------------------
# gesture_name

# RESET
# ROCK
# ONE
# TWO
# THREE
# FOUR
# FIVE
# YEAH
# POINTING_UP
# THUMPS_UP
# ILOVEYOU
# BIU
# FUCK

# Tips
# 可能会存在当前手的状态如果直接控制手势运动的话,会出现无法运动到指定手势的情况
# 该数据只用来进行单次控制运动,无法通过设置手势数组状态进行连续的控制

# -----------------------------------------------------------------

")



(provide :hand/Gesture "8203578f9e7cd9a8c1f57204f3066ce1")


