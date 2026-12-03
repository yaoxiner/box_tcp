;; Auto-generated. Do not edit!


(when (boundp 'chassis_msgs::MotorState)
  (if (not (find-package "CHASSIS_MSGS"))
    (make-package "CHASSIS_MSGS"))
  (shadow 'MotorState (find-package "CHASSIS_MSGS")))
(unless (find-package "CHASSIS_MSGS::MOTORSTATE")
  (make-package "CHASSIS_MSGS::MOTORSTATE"))

(in-package "ROS")
;;//! \htmlinclude MotorState.msg.html


(defclass chassis_msgs::MotorState
  :super ros::object
  :slots (_motor_id _speed _position _current _state _error_codes _connected ))

(defmethod chassis_msgs::MotorState
  (:init
   (&key
    ((:motor_id __motor_id) "")
    ((:speed __speed) 0)
    ((:position __position) 0)
    ((:current __current) 0.0)
    ((:state __state) "")
    ((:error_codes __error_codes) (let (r) (dotimes (i 0) (push "" r)) r))
    ((:connected __connected) nil)
    )
   (send-super :init)
   (setq _motor_id (string __motor_id))
   (setq _speed (round __speed))
   (setq _position (round __position))
   (setq _current (float __current))
   (setq _state (string __state))
   (setq _error_codes __error_codes)
   (setq _connected __connected)
   self)
  (:motor_id
   (&optional __motor_id)
   (if __motor_id (setq _motor_id __motor_id)) _motor_id)
  (:speed
   (&optional __speed)
   (if __speed (setq _speed __speed)) _speed)
  (:position
   (&optional __position)
   (if __position (setq _position __position)) _position)
  (:current
   (&optional __current)
   (if __current (setq _current __current)) _current)
  (:state
   (&optional __state)
   (if __state (setq _state __state)) _state)
  (:error_codes
   (&optional __error_codes)
   (if __error_codes (setq _error_codes __error_codes)) _error_codes)
  (:connected
   (&optional (__connected :null))
   (if (not (eq __connected :null)) (setq _connected __connected)) _connected)
  (:serialization-length
   ()
   (+
    ;; string _motor_id
    4 (length _motor_id)
    ;; int32 _speed
    4
    ;; int32 _position
    4
    ;; float64 _current
    8
    ;; string _state
    4 (length _state)
    ;; string[] _error_codes
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _error_codes)) 4
    ;; bool _connected
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _motor_id
       (write-long (length _motor_id) s) (princ _motor_id s)
     ;; int32 _speed
       (write-long _speed s)
     ;; int32 _position
       (write-long _position s)
     ;; float64 _current
       (sys::poke _current (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; string _state
       (write-long (length _state) s) (princ _state s)
     ;; string[] _error_codes
     (write-long (length _error_codes) s)
     (dolist (elem _error_codes)
       (write-long (length elem) s) (princ elem s)
       )
     ;; bool _connected
       (if _connected (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _motor_id
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _motor_id (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; int32 _speed
     (setq _speed (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _position
     (setq _position (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; float64 _current
     (setq _current (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; string _state
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _state (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string[] _error_codes
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _error_codes (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _error_codes i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;; bool _connected
     (setq _connected (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(setf (get chassis_msgs::MotorState :md5sum-) "91bb5616284b8a29e4bd6303752b666c")
(setf (get chassis_msgs::MotorState :datatype-) "chassis_msgs/MotorState")
(setf (get chassis_msgs::MotorState :definition-)
      "# MotorStatus.msg
string motor_id          # 电机ID（front_trans/rotate等）
int32 speed              # 电机转速（RPM）
int32 position           # 电机位置（编码器计数）
float64 current          # 电机电流（A）
string state             # 状态：OK/ERROR
string[] error_codes     # 错误代码列表（空表示无错误）
bool connected           # 是否连接
")



(provide :chassis_msgs/MotorState "91bb5616284b8a29e4bd6303752b666c")


