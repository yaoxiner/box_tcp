;; Auto-generated. Do not edit!


(when (boundp 'zj_robot::ModulesMonitor)
  (if (not (find-package "ZJ_ROBOT"))
    (make-package "ZJ_ROBOT"))
  (shadow 'ModulesMonitor (find-package "ZJ_ROBOT")))
(unless (find-package "ZJ_ROBOT::MODULESMONITOR")
  (make-package "ZJ_ROBOT::MODULESMONITOR"))

(in-package "ROS")
;;//! \htmlinclude ModulesMonitor.msg.html


(defclass zj_robot::ModulesMonitor
  :super ros::object
  :slots (_upper_limb_ok _dexterous_hand_ok _lower_limb_ok _cam_a_ok _cam_b_ok _cam_c_ok _cam_d_ok _realsense_up_ok _realsense_down_ok _localization_module_ok _navigation_module_ok _voice_module_ok ))

(defmethod zj_robot::ModulesMonitor
  (:init
   (&key
    ((:upper_limb_ok __upper_limb_ok) nil)
    ((:dexterous_hand_ok __dexterous_hand_ok) nil)
    ((:lower_limb_ok __lower_limb_ok) nil)
    ((:cam_a_ok __cam_a_ok) nil)
    ((:cam_b_ok __cam_b_ok) nil)
    ((:cam_c_ok __cam_c_ok) nil)
    ((:cam_d_ok __cam_d_ok) nil)
    ((:realsense_up_ok __realsense_up_ok) nil)
    ((:realsense_down_ok __realsense_down_ok) nil)
    ((:localization_module_ok __localization_module_ok) nil)
    ((:navigation_module_ok __navigation_module_ok) nil)
    ((:voice_module_ok __voice_module_ok) nil)
    )
   (send-super :init)
   (setq _upper_limb_ok __upper_limb_ok)
   (setq _dexterous_hand_ok __dexterous_hand_ok)
   (setq _lower_limb_ok __lower_limb_ok)
   (setq _cam_a_ok __cam_a_ok)
   (setq _cam_b_ok __cam_b_ok)
   (setq _cam_c_ok __cam_c_ok)
   (setq _cam_d_ok __cam_d_ok)
   (setq _realsense_up_ok __realsense_up_ok)
   (setq _realsense_down_ok __realsense_down_ok)
   (setq _localization_module_ok __localization_module_ok)
   (setq _navigation_module_ok __navigation_module_ok)
   (setq _voice_module_ok __voice_module_ok)
   self)
  (:upper_limb_ok
   (&optional (__upper_limb_ok :null))
   (if (not (eq __upper_limb_ok :null)) (setq _upper_limb_ok __upper_limb_ok)) _upper_limb_ok)
  (:dexterous_hand_ok
   (&optional (__dexterous_hand_ok :null))
   (if (not (eq __dexterous_hand_ok :null)) (setq _dexterous_hand_ok __dexterous_hand_ok)) _dexterous_hand_ok)
  (:lower_limb_ok
   (&optional (__lower_limb_ok :null))
   (if (not (eq __lower_limb_ok :null)) (setq _lower_limb_ok __lower_limb_ok)) _lower_limb_ok)
  (:cam_a_ok
   (&optional (__cam_a_ok :null))
   (if (not (eq __cam_a_ok :null)) (setq _cam_a_ok __cam_a_ok)) _cam_a_ok)
  (:cam_b_ok
   (&optional (__cam_b_ok :null))
   (if (not (eq __cam_b_ok :null)) (setq _cam_b_ok __cam_b_ok)) _cam_b_ok)
  (:cam_c_ok
   (&optional (__cam_c_ok :null))
   (if (not (eq __cam_c_ok :null)) (setq _cam_c_ok __cam_c_ok)) _cam_c_ok)
  (:cam_d_ok
   (&optional (__cam_d_ok :null))
   (if (not (eq __cam_d_ok :null)) (setq _cam_d_ok __cam_d_ok)) _cam_d_ok)
  (:realsense_up_ok
   (&optional (__realsense_up_ok :null))
   (if (not (eq __realsense_up_ok :null)) (setq _realsense_up_ok __realsense_up_ok)) _realsense_up_ok)
  (:realsense_down_ok
   (&optional (__realsense_down_ok :null))
   (if (not (eq __realsense_down_ok :null)) (setq _realsense_down_ok __realsense_down_ok)) _realsense_down_ok)
  (:localization_module_ok
   (&optional (__localization_module_ok :null))
   (if (not (eq __localization_module_ok :null)) (setq _localization_module_ok __localization_module_ok)) _localization_module_ok)
  (:navigation_module_ok
   (&optional (__navigation_module_ok :null))
   (if (not (eq __navigation_module_ok :null)) (setq _navigation_module_ok __navigation_module_ok)) _navigation_module_ok)
  (:voice_module_ok
   (&optional (__voice_module_ok :null))
   (if (not (eq __voice_module_ok :null)) (setq _voice_module_ok __voice_module_ok)) _voice_module_ok)
  (:serialization-length
   ()
   (+
    ;; bool _upper_limb_ok
    1
    ;; bool _dexterous_hand_ok
    1
    ;; bool _lower_limb_ok
    1
    ;; bool _cam_a_ok
    1
    ;; bool _cam_b_ok
    1
    ;; bool _cam_c_ok
    1
    ;; bool _cam_d_ok
    1
    ;; bool _realsense_up_ok
    1
    ;; bool _realsense_down_ok
    1
    ;; bool _localization_module_ok
    1
    ;; bool _navigation_module_ok
    1
    ;; bool _voice_module_ok
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _upper_limb_ok
       (if _upper_limb_ok (write-byte -1 s) (write-byte 0 s))
     ;; bool _dexterous_hand_ok
       (if _dexterous_hand_ok (write-byte -1 s) (write-byte 0 s))
     ;; bool _lower_limb_ok
       (if _lower_limb_ok (write-byte -1 s) (write-byte 0 s))
     ;; bool _cam_a_ok
       (if _cam_a_ok (write-byte -1 s) (write-byte 0 s))
     ;; bool _cam_b_ok
       (if _cam_b_ok (write-byte -1 s) (write-byte 0 s))
     ;; bool _cam_c_ok
       (if _cam_c_ok (write-byte -1 s) (write-byte 0 s))
     ;; bool _cam_d_ok
       (if _cam_d_ok (write-byte -1 s) (write-byte 0 s))
     ;; bool _realsense_up_ok
       (if _realsense_up_ok (write-byte -1 s) (write-byte 0 s))
     ;; bool _realsense_down_ok
       (if _realsense_down_ok (write-byte -1 s) (write-byte 0 s))
     ;; bool _localization_module_ok
       (if _localization_module_ok (write-byte -1 s) (write-byte 0 s))
     ;; bool _navigation_module_ok
       (if _navigation_module_ok (write-byte -1 s) (write-byte 0 s))
     ;; bool _voice_module_ok
       (if _voice_module_ok (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _upper_limb_ok
     (setq _upper_limb_ok (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _dexterous_hand_ok
     (setq _dexterous_hand_ok (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _lower_limb_ok
     (setq _lower_limb_ok (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _cam_a_ok
     (setq _cam_a_ok (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _cam_b_ok
     (setq _cam_b_ok (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _cam_c_ok
     (setq _cam_c_ok (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _cam_d_ok
     (setq _cam_d_ok (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _realsense_up_ok
     (setq _realsense_up_ok (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _realsense_down_ok
     (setq _realsense_down_ok (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _localization_module_ok
     (setq _localization_module_ok (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _navigation_module_ok
     (setq _navigation_module_ok (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _voice_module_ok
     (setq _voice_module_ok (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(setf (get zj_robot::ModulesMonitor :md5sum-) "730cf620ccd633c0c8111e1b2dcbd462")
(setf (get zj_robot::ModulesMonitor :datatype-) "zj_robot/ModulesMonitor")
(setf (get zj_robot::ModulesMonitor :definition-)
      "# 上肢模块状态
bool upper_limb_ok
# 灵巧手模块状态
bool dexterous_hand_ok
# 下肢模块状态
bool lower_limb_ok
# 四目相机（CAM_A - CAM_D）状态
bool cam_a_ok
bool cam_b_ok
bool cam_c_ok
bool cam_d_ok
# 深度相机（realsense_up、realsense_down）状态
bool realsense_up_ok
bool realsense_down_ok
# 定位模块状态
bool localization_module_ok
# 导航模块状态
bool navigation_module_ok
# 语音模块状态
bool voice_module_ok
")



(provide :zj_robot/ModulesMonitor "730cf620ccd633c0c8111e1b2dcbd462")


