;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::FilesLists)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'FilesLists (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::FILESLISTS")
  (make-package "UPPERLIMB::FILESLISTS"))
(unless (find-package "UPPERLIMB::FILESLISTSREQUEST")
  (make-package "UPPERLIMB::FILESLISTSREQUEST"))
(unless (find-package "UPPERLIMB::FILESLISTSRESPONSE")
  (make-package "UPPERLIMB::FILESLISTSRESPONSE"))

(in-package "ROS")





(defclass upperlimb::FilesListsRequest
  :super ros::object
  :slots ())

(defmethod upperlimb::FilesListsRequest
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

(defclass upperlimb::FilesListsResponse
  :super ros::object
  :slots (_success _message _files ))

(defmethod upperlimb::FilesListsResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:files __files) (let (r) (dotimes (i 0) (push "" r)) r))
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _files __files)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:files
   (&optional __files)
   (if __files (setq _files __files)) _files)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; string[] _files
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _files)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; string[] _files
     (write-long (length _files) s)
     (dolist (elem _files)
       (write-long (length elem) s) (princ elem s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string[] _files
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _files (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _files i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;;
   self)
  )

(defclass upperlimb::FilesLists
  :super ros::object
  :slots ())

(setf (get upperlimb::FilesLists :md5sum-) "7239bbb06702c2149bb47439dbd32802")
(setf (get upperlimb::FilesLists :datatype-) "upperlimb/FilesLists")
(setf (get upperlimb::FilesLists :request) upperlimb::FilesListsRequest)
(setf (get upperlimb::FilesLists :response) upperlimb::FilesListsResponse)

(defmethod upperlimb::FilesListsRequest
  (:response () (instance upperlimb::FilesListsResponse :init)))

(setf (get upperlimb::FilesListsRequest :md5sum-) "7239bbb06702c2149bb47439dbd32802")
(setf (get upperlimb::FilesListsRequest :datatype-) "upperlimb/FilesListsRequest")
(setf (get upperlimb::FilesListsRequest :definition-)
      "---
bool success
string message
string[] files        # 返回符合要求的文件名称
")

(setf (get upperlimb::FilesListsResponse :md5sum-) "7239bbb06702c2149bb47439dbd32802")
(setf (get upperlimb::FilesListsResponse :datatype-) "upperlimb/FilesListsResponse")
(setf (get upperlimb::FilesListsResponse :definition-)
      "---
bool success
string message
string[] files        # 返回符合要求的文件名称
")



(provide :upperlimb/FilesLists "7239bbb06702c2149bb47439dbd32802")


