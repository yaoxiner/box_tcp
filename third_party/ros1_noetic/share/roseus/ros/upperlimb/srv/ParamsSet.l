;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::ParamsSet)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'ParamsSet (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::PARAMSSET")
  (make-package "UPPERLIMB::PARAMSSET"))
(unless (find-package "UPPERLIMB::PARAMSSETREQUEST")
  (make-package "UPPERLIMB::PARAMSSETREQUEST"))
(unless (find-package "UPPERLIMB::PARAMSSETRESPONSE")
  (make-package "UPPERLIMB::PARAMSSETRESPONSE"))

(in-package "ROS")





(defclass upperlimb::ParamsSetRequest
  :super ros::object
  :slots (_params _arm_type ))

(defmethod upperlimb::ParamsSetRequest
  (:init
   (&key
    ((:params __params) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:arm_type __arm_type) 0)
    )
   (send-super :init)
   (setq _params __params)
   (setq _arm_type (round __arm_type))
   self)
  (:params
   (&optional __params)
   (if __params (setq _params __params)) _params)
  (:arm_type
   (&optional __arm_type)
   (if __arm_type (setq _arm_type __arm_type)) _arm_type)
  (:serialization-length
   ()
   (+
    ;; float64[] _params
    (* 8    (length _params)) 4
    ;; int8 _arm_type
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64[] _params
     (write-long (length _params) s)
     (dotimes (i (length _params))
       (sys::poke (elt _params i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; int8 _arm_type
       (write-byte _arm_type s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64[] _params
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _params (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _params i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;; int8 _arm_type
     (setq _arm_type (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _arm_type 127) (setq _arm_type (- _arm_type 256)))
   ;;
   self)
  )

(defclass upperlimb::ParamsSetResponse
  :super ros::object
  :slots (_success _message ))

(defmethod upperlimb::ParamsSetResponse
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

(defclass upperlimb::ParamsSet
  :super ros::object
  :slots ())

(setf (get upperlimb::ParamsSet :md5sum-) "89b7ccf9f7e208a3da1dd7d486efe1c6")
(setf (get upperlimb::ParamsSet :datatype-) "upperlimb/ParamsSet")
(setf (get upperlimb::ParamsSet :request) upperlimb::ParamsSetRequest)
(setf (get upperlimb::ParamsSet :response) upperlimb::ParamsSetResponse)

(defmethod upperlimb::ParamsSetRequest
  (:response () (instance upperlimb::ParamsSetResponse :init)))

(setf (get upperlimb::ParamsSetRequest :md5sum-) "89b7ccf9f7e208a3da1dd7d486efe1c6")
(setf (get upperlimb::ParamsSetRequest :datatype-) "upperlimb/ParamsSetRequest")
(setf (get upperlimb::ParamsSetRequest :definition-)
      "float64[] params                       # 参数
int8 arm_type                          # 机器人身体部位。 可以通过8421码进行叠加。参考 ArmTypeEnum.msg
---
bool success
string message

")

(setf (get upperlimb::ParamsSetResponse :md5sum-) "89b7ccf9f7e208a3da1dd7d486efe1c6")
(setf (get upperlimb::ParamsSetResponse :datatype-) "upperlimb/ParamsSetResponse")
(setf (get upperlimb::ParamsSetResponse :definition-)
      "float64[] params                       # 参数
int8 arm_type                          # 机器人身体部位。 可以通过8421码进行叠加。参考 ArmTypeEnum.msg
---
bool success
string message

")



(provide :upperlimb/ParamsSet "89b7ccf9f7e208a3da1dd7d486efe1c6")


