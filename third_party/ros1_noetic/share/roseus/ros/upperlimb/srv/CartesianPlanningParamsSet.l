;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::CartesianPlanningParamsSet)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'CartesianPlanningParamsSet (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::CARTESIANPLANNINGPARAMSSET")
  (make-package "UPPERLIMB::CARTESIANPLANNINGPARAMSSET"))
(unless (find-package "UPPERLIMB::CARTESIANPLANNINGPARAMSSETREQUEST")
  (make-package "UPPERLIMB::CARTESIANPLANNINGPARAMSSETREQUEST"))
(unless (find-package "UPPERLIMB::CARTESIANPLANNINGPARAMSSETRESPONSE")
  (make-package "UPPERLIMB::CARTESIANPLANNINGPARAMSSETRESPONSE"))

(in-package "ROS")





(defclass upperlimb::CartesianPlanningParamsSetRequest
  :super ros::object
  :slots (_arm_type _joint_mask ))

(defmethod upperlimb::CartesianPlanningParamsSetRequest
  (:init
   (&key
    ((:arm_type __arm_type) 0)
    ((:joint_mask __joint_mask) (let (r) (dotimes (i 0) (push nil r)) r))
    )
   (send-super :init)
   (setq _arm_type (round __arm_type))
   (setq _joint_mask __joint_mask)
   self)
  (:arm_type
   (&optional __arm_type)
   (if __arm_type (setq _arm_type __arm_type)) _arm_type)
  (:joint_mask
   (&optional __joint_mask)
   (if __joint_mask (setq _joint_mask __joint_mask)) _joint_mask)
  (:serialization-length
   ()
   (+
    ;; int8 _arm_type
    1
    ;; bool[] _joint_mask
    (* 1    (length _joint_mask)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int8 _arm_type
       (write-byte _arm_type s)
     ;; bool[] _joint_mask
     (write-long (length _joint_mask) s)
     (dotimes (i (length _joint_mask))
       (if (elt _joint_mask i) (write-byte -1 s) (write-byte 0 s))
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int8 _arm_type
     (setq _arm_type (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _arm_type 127) (setq _arm_type (- _arm_type 256)))
   ;; bool[] _joint_mask
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _joint_mask (make-list n))
     (dotimes (i n)
     (setf (elt _joint_mask i) (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
     ))
   ;;
   self)
  )

(defclass upperlimb::CartesianPlanningParamsSetResponse
  :super ros::object
  :slots (_success _message ))

(defmethod upperlimb::CartesianPlanningParamsSetResponse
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

(defclass upperlimb::CartesianPlanningParamsSet
  :super ros::object
  :slots ())

(setf (get upperlimb::CartesianPlanningParamsSet :md5sum-) "640f59bb7076dc0c825f991462aa1694")
(setf (get upperlimb::CartesianPlanningParamsSet :datatype-) "upperlimb/CartesianPlanningParamsSet")
(setf (get upperlimb::CartesianPlanningParamsSet :request) upperlimb::CartesianPlanningParamsSetRequest)
(setf (get upperlimb::CartesianPlanningParamsSet :response) upperlimb::CartesianPlanningParamsSetResponse)

(defmethod upperlimb::CartesianPlanningParamsSetRequest
  (:response () (instance upperlimb::CartesianPlanningParamsSetResponse :init)))

(setf (get upperlimb::CartesianPlanningParamsSetRequest :md5sum-) "640f59bb7076dc0c825f991462aa1694")
(setf (get upperlimb::CartesianPlanningParamsSetRequest :datatype-) "upperlimb/CartesianPlanningParamsSetRequest")
(setf (get upperlimb::CartesianPlanningParamsSetRequest :definition-)
      "int8 arm_type                          # 机器人身体部位。 可以通过8421码进行叠加。参考 ArmTypeEnum.msg
bool[] joint_mask                      # 指定部位参与笛卡尔空间规划的机器人身体部位关节开关数组. true为参与, false为不参与, 数组长度需要与arm_type对应的关节数量一致
---
bool success
string message

")

(setf (get upperlimb::CartesianPlanningParamsSetResponse :md5sum-) "640f59bb7076dc0c825f991462aa1694")
(setf (get upperlimb::CartesianPlanningParamsSetResponse :datatype-) "upperlimb/CartesianPlanningParamsSetResponse")
(setf (get upperlimb::CartesianPlanningParamsSetResponse :definition-)
      "int8 arm_type                          # 机器人身体部位。 可以通过8421码进行叠加。参考 ArmTypeEnum.msg
bool[] joint_mask                      # 指定部位参与笛卡尔空间规划的机器人身体部位关节开关数组. true为参与, false为不参与, 数组长度需要与arm_type对应的关节数量一致
---
bool success
string message

")



(provide :upperlimb/CartesianPlanningParamsSet "640f59bb7076dc0c825f991462aa1694")


