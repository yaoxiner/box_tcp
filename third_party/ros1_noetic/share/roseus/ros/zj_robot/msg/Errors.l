;; Auto-generated. Do not edit!


(when (boundp 'zj_robot::Errors)
  (if (not (find-package "ZJ_ROBOT"))
    (make-package "ZJ_ROBOT"))
  (shadow 'Errors (find-package "ZJ_ROBOT")))
(unless (find-package "ZJ_ROBOT::ERRORS")
  (make-package "ZJ_ROBOT::ERRORS"))

(in-package "ROS")
;;//! \htmlinclude Errors.msg.html


(defclass zj_robot::Errors
  :super ros::object
  :slots (_over_temp _over_cpu _over_mem _over_disk ))

(defmethod zj_robot::Errors
  (:init
   (&key
    ((:over_temp __over_temp) nil)
    ((:over_cpu __over_cpu) nil)
    ((:over_mem __over_mem) nil)
    ((:over_disk __over_disk) nil)
    )
   (send-super :init)
   (setq _over_temp __over_temp)
   (setq _over_cpu __over_cpu)
   (setq _over_mem __over_mem)
   (setq _over_disk __over_disk)
   self)
  (:over_temp
   (&optional (__over_temp :null))
   (if (not (eq __over_temp :null)) (setq _over_temp __over_temp)) _over_temp)
  (:over_cpu
   (&optional (__over_cpu :null))
   (if (not (eq __over_cpu :null)) (setq _over_cpu __over_cpu)) _over_cpu)
  (:over_mem
   (&optional (__over_mem :null))
   (if (not (eq __over_mem :null)) (setq _over_mem __over_mem)) _over_mem)
  (:over_disk
   (&optional (__over_disk :null))
   (if (not (eq __over_disk :null)) (setq _over_disk __over_disk)) _over_disk)
  (:serialization-length
   ()
   (+
    ;; bool _over_temp
    1
    ;; bool _over_cpu
    1
    ;; bool _over_mem
    1
    ;; bool _over_disk
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _over_temp
       (if _over_temp (write-byte -1 s) (write-byte 0 s))
     ;; bool _over_cpu
       (if _over_cpu (write-byte -1 s) (write-byte 0 s))
     ;; bool _over_mem
       (if _over_mem (write-byte -1 s) (write-byte 0 s))
     ;; bool _over_disk
       (if _over_disk (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _over_temp
     (setq _over_temp (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _over_cpu
     (setq _over_cpu (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _over_mem
     (setq _over_mem (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _over_disk
     (setq _over_disk (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(setf (get zj_robot::Errors :md5sum-) "d419079b819d74930dcf9ff03c0e6513")
(setf (get zj_robot::Errors :datatype-) "zj_robot/Errors")
(setf (get zj_robot::Errors :definition-)
      "bool over_temp
bool over_cpu
bool over_mem
bool over_disk
")



(provide :zj_robot/Errors "d419079b819d74930dcf9ff03c0e6513")


