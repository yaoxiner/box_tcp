;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::CartesianPlanningParamsGet)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'CartesianPlanningParamsGet (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::CARTESIANPLANNINGPARAMSGET")
  (make-package "UPPERLIMB::CARTESIANPLANNINGPARAMSGET"))
(unless (find-package "UPPERLIMB::CARTESIANPLANNINGPARAMSGETREQUEST")
  (make-package "UPPERLIMB::CARTESIANPLANNINGPARAMSGETREQUEST"))
(unless (find-package "UPPERLIMB::CARTESIANPLANNINGPARAMSGETRESPONSE")
  (make-package "UPPERLIMB::CARTESIANPLANNINGPARAMSGETRESPONSE"))

(in-package "ROS")





(defclass upperlimb::CartesianPlanningParamsGetRequest
  :super ros::object
  :slots (_arm_type ))

(defmethod upperlimb::CartesianPlanningParamsGetRequest
  (:init
   (&key
    ((:arm_type __arm_type) 0)
    )
   (send-super :init)
   (setq _arm_type (round __arm_type))
   self)
  (:arm_type
   (&optional __arm_type)
   (if __arm_type (setq _arm_type __arm_type)) _arm_type)
  (:serialization-length
   ()
   (+
    ;; int8 _arm_type
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int8 _arm_type
       (write-byte _arm_type s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int8 _arm_type
     (setq _arm_type (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _arm_type 127) (setq _arm_type (- _arm_type 256)))
   ;;
   self)
  )

(defclass upperlimb::CartesianPlanningParamsGetResponse
  :super ros::object
  :slots (_joint_mask _success _message ))

(defmethod upperlimb::CartesianPlanningParamsGetResponse
  (:init
   (&key
    ((:joint_mask __joint_mask) (let (r) (dotimes (i 0) (push nil r)) r))
    ((:success __success) nil)
    ((:message __message) "")
    )
   (send-super :init)
   (setq _joint_mask __joint_mask)
   (setq _success __success)
   (setq _message (string __message))
   self)
  (:joint_mask
   (&optional __joint_mask)
   (if __joint_mask (setq _joint_mask __joint_mask)) _joint_mask)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:serialization-length
   ()
   (+
    ;; bool[] _joint_mask
    (* 1    (length _joint_mask)) 4
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool[] _joint_mask
     (write-long (length _joint_mask) s)
     (dotimes (i (length _joint_mask))
       (if (elt _joint_mask i) (write-byte -1 s) (write-byte 0 s))
       )
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool[] _joint_mask
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _joint_mask (make-list n))
     (dotimes (i n)
     (setf (elt _joint_mask i) (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
     ))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass upperlimb::CartesianPlanningParamsGet
  :super ros::object
  :slots ())

(setf (get upperlimb::CartesianPlanningParamsGet :md5sum-) "a0357983804cbe3fe0393097c9c041e2")
(setf (get upperlimb::CartesianPlanningParamsGet :datatype-) "upperlimb/CartesianPlanningParamsGet")
(setf (get upperlimb::CartesianPlanningParamsGet :request) upperlimb::CartesianPlanningParamsGetRequest)
(setf (get upperlimb::CartesianPlanningParamsGet :response) upperlimb::CartesianPlanningParamsGetResponse)

(defmethod upperlimb::CartesianPlanningParamsGetRequest
  (:response () (instance upperlimb::CartesianPlanningParamsGetResponse :init)))

(setf (get upperlimb::CartesianPlanningParamsGetRequest :md5sum-) "a0357983804cbe3fe0393097c9c041e2")
(setf (get upperlimb::CartesianPlanningParamsGetRequest :datatype-) "upperlimb/CartesianPlanningParamsGetRequest")
(setf (get upperlimb::CartesianPlanningParamsGetRequest :definition-)
      "int8 arm_type                          # 机器人身体部位。 可以通过8421码进行叠加。参考 ArmTypeEnum.msg
---
bool[] joint_mask                      # 指定部位参与笛卡尔空间规划的机器人身体部位关节开关数组. true为参与, false为不参与, 数组长度需要与arm_type对应的关节数量一致
bool success
string message

")

(setf (get upperlimb::CartesianPlanningParamsGetResponse :md5sum-) "a0357983804cbe3fe0393097c9c041e2")
(setf (get upperlimb::CartesianPlanningParamsGetResponse :datatype-) "upperlimb/CartesianPlanningParamsGetResponse")
(setf (get upperlimb::CartesianPlanningParamsGetResponse :definition-)
      "int8 arm_type                          # 机器人身体部位。 可以通过8421码进行叠加。参考 ArmTypeEnum.msg
---
bool[] joint_mask                      # 指定部位参与笛卡尔空间规划的机器人身体部位关节开关数组. true为参与, false为不参与, 数组长度需要与arm_type对应的关节数量一致
bool success
string message

")



(provide :upperlimb/CartesianPlanningParamsGet "a0357983804cbe3fe0393097c9c041e2")


