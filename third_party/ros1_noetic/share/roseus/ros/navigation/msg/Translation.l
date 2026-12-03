;; Auto-generated. Do not edit!


(when (boundp 'navigation::Translation)
  (if (not (find-package "NAVIGATION"))
    (make-package "NAVIGATION"))
  (shadow 'Translation (find-package "NAVIGATION")))
(unless (find-package "NAVIGATION::TRANSLATION")
  (make-package "NAVIGATION::TRANSLATION"))

(in-package "ROS")
;;//! \htmlinclude Translation.msg.html


(defclass navigation::Translation
  :super ros::object
  :slots (_enable _heading ))

(defmethod navigation::Translation
  (:init
   (&key
    ((:enable __enable) nil)
    ((:heading __heading) 0.0)
    )
   (send-super :init)
   (setq _enable __enable)
   (setq _heading (float __heading))
   self)
  (:enable
   (&optional (__enable :null))
   (if (not (eq __enable :null)) (setq _enable __enable)) _enable)
  (:heading
   (&optional __heading)
   (if __heading (setq _heading __heading)) _heading)
  (:serialization-length
   ()
   (+
    ;; bool _enable
    1
    ;; float64 _heading
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _enable
       (if _enable (write-byte -1 s) (write-byte 0 s))
     ;; float64 _heading
       (sys::poke _heading (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _enable
     (setq _enable (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; float64 _heading
     (setq _heading (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get navigation::Translation :md5sum-) "5f228a350198822f2ab821517ce3bbb4")
(setf (get navigation::Translation :datatype-) "navigation/Translation")
(setf (get navigation::Translation :definition-)
      "#Translation.msg

bool enable       # 是否启用
float64 heading   # 平移航向
")



(provide :navigation/Translation "5f228a350198822f2ab821517ce3bbb4")


