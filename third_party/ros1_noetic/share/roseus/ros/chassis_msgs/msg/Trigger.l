;; Auto-generated. Do not edit!


(when (boundp 'chassis_msgs::Trigger)
  (if (not (find-package "CHASSIS_MSGS"))
    (make-package "CHASSIS_MSGS"))
  (shadow 'Trigger (find-package "CHASSIS_MSGS")))
(unless (find-package "CHASSIS_MSGS::TRIGGER")
  (make-package "CHASSIS_MSGS::TRIGGER"))

(in-package "ROS")
;;//! \htmlinclude Trigger.msg.html


(defclass chassis_msgs::Trigger
  :super ros::object
  :slots (_trigger _trigger_type ))

(defmethod chassis_msgs::Trigger
  (:init
   (&key
    ((:trigger __trigger) nil)
    ((:trigger_type __trigger_type) "")
    )
   (send-super :init)
   (setq _trigger __trigger)
   (setq _trigger_type (string __trigger_type))
   self)
  (:trigger
   (&optional (__trigger :null))
   (if (not (eq __trigger :null)) (setq _trigger __trigger)) _trigger)
  (:trigger_type
   (&optional __trigger_type)
   (if __trigger_type (setq _trigger_type __trigger_type)) _trigger_type)
  (:serialization-length
   ()
   (+
    ;; bool _trigger
    1
    ;; string _trigger_type
    4 (length _trigger_type)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _trigger
       (if _trigger (write-byte -1 s) (write-byte 0 s))
     ;; string _trigger_type
       (write-long (length _trigger_type) s) (princ _trigger_type s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _trigger
     (setq _trigger (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _trigger_type
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _trigger_type (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get chassis_msgs::Trigger :md5sum-) "3978771e85ee148b16785b4f84de06c4")
(setf (get chassis_msgs::Trigger :datatype-) "chassis_msgs/Trigger")
(setf (get chassis_msgs::Trigger :definition-)
      "# Trigger.msg：急停触发核心数据（被 TriggerStamped 嵌套）

bool trigger          # 车体急停触发状态（true=触发急停，false=正常）
string trigger_type   # 急停触发类型（如 \"manual\"=手动急停、\"fault\"=故障急停、\"remote\"=远程急停）
")



(provide :chassis_msgs/Trigger "3978771e85ee148b16785b4f84de06c4")


