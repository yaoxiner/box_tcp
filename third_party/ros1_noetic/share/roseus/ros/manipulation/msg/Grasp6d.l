;; Auto-generated. Do not edit!


(when (boundp 'manipulation::Grasp6d)
  (if (not (find-package "MANIPULATION"))
    (make-package "MANIPULATION"))
  (shadow 'Grasp6d (find-package "MANIPULATION")))
(unless (find-package "MANIPULATION::GRASP6D")
  (make-package "MANIPULATION::GRASP6D"))

(in-package "ROS")
;;//! \htmlinclude Grasp6d.msg.html


(defclass manipulation::Grasp6d
  :super ros::object
  :slots (_label _score _width _depth _rotation_matrix _translation ))

(defmethod manipulation::Grasp6d
  (:init
   (&key
    ((:label __label) "")
    ((:score __score) 0.0)
    ((:width __width) 0.0)
    ((:depth __depth) 0.0)
    ((:rotation_matrix __rotation_matrix) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:translation __translation) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _label (string __label))
   (setq _score (float __score))
   (setq _width (float __width))
   (setq _depth (float __depth))
   (setq _rotation_matrix __rotation_matrix)
   (setq _translation __translation)
   self)
  (:label
   (&optional __label)
   (if __label (setq _label __label)) _label)
  (:score
   (&optional __score)
   (if __score (setq _score __score)) _score)
  (:width
   (&optional __width)
   (if __width (setq _width __width)) _width)
  (:depth
   (&optional __depth)
   (if __depth (setq _depth __depth)) _depth)
  (:rotation_matrix
   (&optional __rotation_matrix)
   (if __rotation_matrix (setq _rotation_matrix __rotation_matrix)) _rotation_matrix)
  (:translation
   (&optional __translation)
   (if __translation (setq _translation __translation)) _translation)
  (:serialization-length
   ()
   (+
    ;; string _label
    4 (length _label)
    ;; float32 _score
    4
    ;; float32 _width
    4
    ;; float32 _depth
    4
    ;; float32[] _rotation_matrix
    (* 4    (length _rotation_matrix)) 4
    ;; float32[] _translation
    (* 4    (length _translation)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _label
       (write-long (length _label) s) (princ _label s)
     ;; float32 _score
       (sys::poke _score (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _width
       (sys::poke _width (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _depth
       (sys::poke _depth (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32[] _rotation_matrix
     (write-long (length _rotation_matrix) s)
     (dotimes (i (length _rotation_matrix))
       (sys::poke (elt _rotation_matrix i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _translation
     (write-long (length _translation) s)
     (dotimes (i (length _translation))
       (sys::poke (elt _translation i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _label
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _label (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float32 _score
     (setq _score (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _width
     (setq _width (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _depth
     (setq _depth (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32[] _rotation_matrix
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _rotation_matrix (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _rotation_matrix i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _translation
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _translation (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _translation i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;;
   self)
  )

(setf (get manipulation::Grasp6d :md5sum-) "7038afeaeba071056ae84bbadb58605d")
(setf (get manipulation::Grasp6d :datatype-) "manipulation/Grasp6d")
(setf (get manipulation::Grasp6d :definition-)
      "# ros message for one 6d grasp planning result

string label    # 物品名称
float32 score   # 评分
float32 width   # 抓取宽度
float32 depth   # 抓取深度
float32[] rotation_matrix  # 预测抓取在相机坐标系下的旋转矩阵，按行排列 [T_00, T_01, T_02, T_10, T_11, ...]，长度=9x1
float32[] translation  # 预测抓取在相机坐标系下的平移，按行排列 [T_x, T_y, T_z]，长度=3x1
")



(provide :manipulation/Grasp6d "7038afeaeba071056ae84bbadb58605d")


