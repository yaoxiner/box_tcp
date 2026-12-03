;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::ArmTypeEnum)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'ArmTypeEnum (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::ARMTYPEENUM")
  (make-package "UPPERLIMB::ARMTYPEENUM"))

(in-package "ROS")
;;//! \htmlinclude ArmTypeEnum.msg.html


(intern "*LEFT_ARM*" (find-package "UPPERLIMB::ARMTYPEENUM"))
(shadow '*LEFT_ARM* (find-package "UPPERLIMB::ARMTYPEENUM"))
(defconstant upperlimb::ArmTypeEnum::*LEFT_ARM* 1)
(intern "*RIGHT_ARM*" (find-package "UPPERLIMB::ARMTYPEENUM"))
(shadow '*RIGHT_ARM* (find-package "UPPERLIMB::ARMTYPEENUM"))
(defconstant upperlimb::ArmTypeEnum::*RIGHT_ARM* 2)
(intern "*NECK*" (find-package "UPPERLIMB::ARMTYPEENUM"))
(shadow '*NECK* (find-package "UPPERLIMB::ARMTYPEENUM"))
(defconstant upperlimb::ArmTypeEnum::*NECK* 4)
(intern "*WAIST*" (find-package "UPPERLIMB::ARMTYPEENUM"))
(shadow '*WAIST* (find-package "UPPERLIMB::ARMTYPEENUM"))
(defconstant upperlimb::ArmTypeEnum::*WAIST* 8)
(intern "*LIFT*" (find-package "UPPERLIMB::ARMTYPEENUM"))
(shadow '*LIFT* (find-package "UPPERLIMB::ARMTYPEENUM"))
(defconstant upperlimb::ArmTypeEnum::*LIFT* 16)

(defun upperlimb::ArmTypeEnum-to-symbol (const)
  (cond
        ((= const 1) 'upperlimb::ArmTypeEnum::*LEFT_ARM*)
        ((= const 2) 'upperlimb::ArmTypeEnum::*RIGHT_ARM*)
        ((= const 4) 'upperlimb::ArmTypeEnum::*NECK*)
        ((= const 8) 'upperlimb::ArmTypeEnum::*WAIST*)
        ((= const 16) 'upperlimb::ArmTypeEnum::*LIFT*)
        (t nil)))

(defclass upperlimb::ArmTypeEnum
  :super ros::object
  :slots ())

(defmethod upperlimb::ArmTypeEnum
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

(setf (get upperlimb::ArmTypeEnum :md5sum-) "169f1e48625e550472ce4dbff116864f")
(setf (get upperlimb::ArmTypeEnum :datatype-) "upperlimb/ArmTypeEnum")
(setf (get upperlimb::ArmTypeEnum :definition-)
      "byte LEFT_ARM  = 1          # 左臂ID
byte RIGHT_ARM = 2          # 右臂ID
byte NECK      = 4          # 颈部ID
byte WAIST     = 8          # 腰部ID
byte LIFT      = 16         # 升降ID


#* armtype可以进行叠加使用，如：
#* LEFT_ARM + RIGHT_ARM + WAIST
#* LEFT_ARM | RIGHT_ARM | WAIST

#* 当进行叠加使用的时候,对应的数据长度也响应调整
#* 不同ArmType对应的数据长度见下表
#* 当指定机型ArmType的数据长度为0时,说明该ID对该机型不可用

#* 当使用对应ArmType进行控制,即使只控制该ID中的个别关节,那么剩下的数据长度也需要补全长度,如:
#* 当只控制U1型号左臂的第一个关节时,实际传入的数据为7个,剩余的6个关节数据需要根据实际情况进行填充,
#* 不同的时间周期中,第一个关节数据变化,其他的6个关节数据保持不变


#* robot model - arm type joint data length
#* ------------------------------------------------
#* | ID | ArmType   | WA1 | U1 | I2 | WA2 |
#* ------------------------------------------------
#* | 1  | LEFT_ARM  |  7  | 7  | 7  |  8  |
#* | 2  | RIGHT_ARM |  7  | 7  | 7  |  8  |
#* | 4  | NECK      |  2  | 2  | 2  |  2  |
#* | 8  | WAIST     |  2  | 1  | 2  |  4  |
#* | 16 | LIFT      |  1  | 0  | 0  |  0  |
#* ------------------------------------------------
")



(provide :upperlimb/ArmTypeEnum "169f1e48625e550472ce4dbff116864f")


