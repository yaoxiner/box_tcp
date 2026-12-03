;; Auto-generated. Do not edit!


(when (boundp 'zj_robot::WorkStatus)
  (if (not (find-package "ZJ_ROBOT"))
    (make-package "ZJ_ROBOT"))
  (shadow 'WorkStatus (find-package "ZJ_ROBOT")))
(unless (find-package "ZJ_ROBOT::WORKSTATUS")
  (make-package "ZJ_ROBOT::WORKSTATUS"))

(in-package "ROS")
;;//! \htmlinclude WorkStatus.msg.html


(defclass zj_robot::WorkStatus
  :super ros::object
  :slots (_remain_work_time _work_time _walk_distance ))

(defmethod zj_robot::WorkStatus
  (:init
   (&key
    ((:remain_work_time __remain_work_time) 0)
    ((:work_time __work_time) 0)
    ((:walk_distance __walk_distance) 0.0)
    )
   (send-super :init)
   (setq _remain_work_time (round __remain_work_time))
   (setq _work_time (round __work_time))
   (setq _walk_distance (float __walk_distance))
   self)
  (:remain_work_time
   (&optional __remain_work_time)
   (if __remain_work_time (setq _remain_work_time __remain_work_time)) _remain_work_time)
  (:work_time
   (&optional __work_time)
   (if __work_time (setq _work_time __work_time)) _work_time)
  (:walk_distance
   (&optional __walk_distance)
   (if __walk_distance (setq _walk_distance __walk_distance)) _walk_distance)
  (:serialization-length
   ()
   (+
    ;; int32 _remain_work_time
    4
    ;; int32 _work_time
    4
    ;; float32 _walk_distance
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _remain_work_time
       (write-long _remain_work_time s)
     ;; int32 _work_time
       (write-long _work_time s)
     ;; float32 _walk_distance
       (sys::poke _walk_distance (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _remain_work_time
     (setq _remain_work_time (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _work_time
     (setq _work_time (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; float32 _walk_distance
     (setq _walk_distance (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get zj_robot::WorkStatus :md5sum-) "cce883b9e11beb4412157355113ec025")
(setf (get zj_robot::WorkStatus :datatype-) "zj_robot/WorkStatus")
(setf (get zj_robot::WorkStatus :definition-)
      "int32 remain_work_time  # 剩余工作时长，单位分钟
int32 work_time         # 运行时间，单位分钟
float32 walk_distance   # 行进里程
")



(provide :zj_robot/WorkStatus "cce883b9e11beb4412157355113ec025")


