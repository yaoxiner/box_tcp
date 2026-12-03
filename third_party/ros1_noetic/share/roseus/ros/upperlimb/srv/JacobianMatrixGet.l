;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::JacobianMatrixGet)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'JacobianMatrixGet (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::JACOBIANMATRIXGET")
  (make-package "UPPERLIMB::JACOBIANMATRIXGET"))
(unless (find-package "UPPERLIMB::JACOBIANMATRIXGETREQUEST")
  (make-package "UPPERLIMB::JACOBIANMATRIXGETREQUEST"))
(unless (find-package "UPPERLIMB::JACOBIANMATRIXGETRESPONSE")
  (make-package "UPPERLIMB::JACOBIANMATRIXGETRESPONSE"))

(in-package "ROS")



(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass upperlimb::JacobianMatrixGetRequest
  :super ros::object
  :slots (_arm_type ))

(defmethod upperlimb::JacobianMatrixGetRequest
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

(defclass upperlimb::JacobianMatrixGetResponse
  :super ros::object
  :slots (_success _message _jacobian_matrix ))

(defmethod upperlimb::JacobianMatrixGetResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:jacobian_matrix __jacobian_matrix) (let (r) (dotimes (i 2) (push (instance std_msgs::Float64MultiArray :init) r)) r))
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _jacobian_matrix __jacobian_matrix)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:jacobian_matrix
   (&rest __jacobian_matrix)
   (if (keywordp (car __jacobian_matrix))
       (send* _jacobian_matrix __jacobian_matrix)
     (progn
       (if __jacobian_matrix (setq _jacobian_matrix (car __jacobian_matrix)))
       _jacobian_matrix)))
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; std_msgs/Float64MultiArray[2] _jacobian_matrix
    (apply #'+ (send-all _jacobian_matrix :serialization-length))
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; std_msgs/Float64MultiArray[2] _jacobian_matrix
     (dolist (elem _jacobian_matrix)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; std_msgs/Float64MultiArray[2] _jacobian_matrix
   (dotimes (i 2)
     (send (elt _jacobian_matrix i) :deserialize buf ptr-) (incf ptr- (send (elt _jacobian_matrix i) :serialization-length))
     )
   ;;
   self)
  )

(defclass upperlimb::JacobianMatrixGet
  :super ros::object
  :slots ())

(setf (get upperlimb::JacobianMatrixGet :md5sum-) "151936197d1e69c9ac38b858781597a6")
(setf (get upperlimb::JacobianMatrixGet :datatype-) "upperlimb/JacobianMatrixGet")
(setf (get upperlimb::JacobianMatrixGet :request) upperlimb::JacobianMatrixGetRequest)
(setf (get upperlimb::JacobianMatrixGet :response) upperlimb::JacobianMatrixGetResponse)

(defmethod upperlimb::JacobianMatrixGetRequest
  (:response () (instance upperlimb::JacobianMatrixGetResponse :init)))

(setf (get upperlimb::JacobianMatrixGetRequest :md5sum-) "151936197d1e69c9ac38b858781597a6")
(setf (get upperlimb::JacobianMatrixGetRequest :datatype-) "upperlimb/JacobianMatrixGetRequest")
(setf (get upperlimb::JacobianMatrixGetRequest :definition-)
      "int8 arm_type                               # 需要获取雅可比矩阵的机器人身体部位。参考 ArmTypeEnum.msg，通常为左臂或右臂
---
bool success
string message
std_msgs/Float64MultiArray[2] jacobian_matrix  # 指定身体部位对应的雅可比矩阵数据,0对应左臂, 1对应右臂


================================================================================
MSG: std_msgs/Float64MultiArray
# Please look at the MultiArrayLayout message definition for
# documentation on all multiarrays.

MultiArrayLayout  layout        # specification of data layout
float64[]         data          # array of data


================================================================================
MSG: std_msgs/MultiArrayLayout
# The multiarray declares a generic multi-dimensional array of a
# particular data type.  Dimensions are ordered from outer most
# to inner most.

MultiArrayDimension[] dim # Array of dimension properties
uint32 data_offset        # padding elements at front of data

# Accessors should ALWAYS be written in terms of dimension stride
# and specified outer-most dimension first.
# 
# multiarray(i,j,k) = data[data_offset + dim_stride[1]*i + dim_stride[2]*j + k]
#
# A standard, 3-channel 640x480 image with interleaved color channels
# would be specified as:
#
# dim[0].label  = \"height\"
# dim[0].size   = 480
# dim[0].stride = 3*640*480 = 921600  (note dim[0] stride is just size of image)
# dim[1].label  = \"width\"
# dim[1].size   = 640
# dim[1].stride = 3*640 = 1920
# dim[2].label  = \"channel\"
# dim[2].size   = 3
# dim[2].stride = 3
#
# multiarray(i,j,k) refers to the ith row, jth column, and kth channel.

================================================================================
MSG: std_msgs/MultiArrayDimension
string label   # label of given dimension
uint32 size    # size of given dimension (in type units)
")

(setf (get upperlimb::JacobianMatrixGetResponse :md5sum-) "151936197d1e69c9ac38b858781597a6")
(setf (get upperlimb::JacobianMatrixGetResponse :datatype-) "upperlimb/JacobianMatrixGetResponse")
(setf (get upperlimb::JacobianMatrixGetResponse :definition-)
      "int8 arm_type                               # 需要获取雅可比矩阵的机器人身体部位。参考 ArmTypeEnum.msg，通常为左臂或右臂
---
bool success
string message
std_msgs/Float64MultiArray[2] jacobian_matrix  # 指定身体部位对应的雅可比矩阵数据,0对应左臂, 1对应右臂


================================================================================
MSG: std_msgs/Float64MultiArray
# Please look at the MultiArrayLayout message definition for
# documentation on all multiarrays.

MultiArrayLayout  layout        # specification of data layout
float64[]         data          # array of data


================================================================================
MSG: std_msgs/MultiArrayLayout
# The multiarray declares a generic multi-dimensional array of a
# particular data type.  Dimensions are ordered from outer most
# to inner most.

MultiArrayDimension[] dim # Array of dimension properties
uint32 data_offset        # padding elements at front of data

# Accessors should ALWAYS be written in terms of dimension stride
# and specified outer-most dimension first.
# 
# multiarray(i,j,k) = data[data_offset + dim_stride[1]*i + dim_stride[2]*j + k]
#
# A standard, 3-channel 640x480 image with interleaved color channels
# would be specified as:
#
# dim[0].label  = \"height\"
# dim[0].size   = 480
# dim[0].stride = 3*640*480 = 921600  (note dim[0] stride is just size of image)
# dim[1].label  = \"width\"
# dim[1].size   = 640
# dim[1].stride = 3*640 = 1920
# dim[2].label  = \"channel\"
# dim[2].size   = 3
# dim[2].stride = 3
#
# multiarray(i,j,k) refers to the ith row, jth column, and kth channel.

================================================================================
MSG: std_msgs/MultiArrayDimension
string label   # label of given dimension
uint32 size    # size of given dimension (in type units)
")



(provide :upperlimb/JacobianMatrixGet "151936197d1e69c9ac38b858781597a6")


