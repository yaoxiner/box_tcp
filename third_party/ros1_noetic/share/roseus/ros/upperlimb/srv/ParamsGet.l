;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::ParamsGet)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'ParamsGet (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::PARAMSGET")
  (make-package "UPPERLIMB::PARAMSGET"))
(unless (find-package "UPPERLIMB::PARAMSGETREQUEST")
  (make-package "UPPERLIMB::PARAMSGETREQUEST"))
(unless (find-package "UPPERLIMB::PARAMSGETRESPONSE")
  (make-package "UPPERLIMB::PARAMSGETRESPONSE"))

(in-package "ROS")





(defclass upperlimb::ParamsGetRequest
  :super ros::object
  :slots (_arm_type ))

(defmethod upperlimb::ParamsGetRequest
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

(defclass upperlimb::ParamsGetResponse
  :super ros::object
  :slots (_success _message _params ))

(defmethod upperlimb::ParamsGetResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:params __params) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _params __params)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:params
   (&optional __params)
   (if __params (setq _params __params)) _params)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; float64[] _params
    (* 8    (length _params)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; float64[] _params
     (write-long (length _params) s)
     (dotimes (i (length _params))
       (sys::poke (elt _params i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float64[] _params
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _params (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _params i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;;
   self)
  )

(defclass upperlimb::ParamsGet
  :super ros::object
  :slots ())

(setf (get upperlimb::ParamsGet :md5sum-) "a6685faaa0f00ad11697ceefb3d983c5")
(setf (get upperlimb::ParamsGet :datatype-) "upperlimb/ParamsGet")
(setf (get upperlimb::ParamsGet :request) upperlimb::ParamsGetRequest)
(setf (get upperlimb::ParamsGet :response) upperlimb::ParamsGetResponse)

(defmethod upperlimb::ParamsGetRequest
  (:response () (instance upperlimb::ParamsGetResponse :init)))

(setf (get upperlimb::ParamsGetRequest :md5sum-) "a6685faaa0f00ad11697ceefb3d983c5")
(setf (get upperlimb::ParamsGetRequest :datatype-) "upperlimb/ParamsGetRequest")
(setf (get upperlimb::ParamsGetRequest :definition-)
      "int8 arm_type                          # 机器人身体部位。 可以通过8421码进行叠加。参考 ArmTypeEnum.msg
---
bool success
string message
float64[] params                       # 参数
")

(setf (get upperlimb::ParamsGetResponse :md5sum-) "a6685faaa0f00ad11697ceefb3d983c5")
(setf (get upperlimb::ParamsGetResponse :datatype-) "upperlimb/ParamsGetResponse")
(setf (get upperlimb::ParamsGetResponse :definition-)
      "int8 arm_type                          # 机器人身体部位。 可以通过8421码进行叠加。参考 ArmTypeEnum.msg
---
bool success
string message
float64[] params                       # 参数
")



(provide :upperlimb/ParamsGet "a6685faaa0f00ad11697ceefb3d983c5")


