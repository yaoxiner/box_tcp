;; Auto-generated. Do not edit!


(when (boundp 'navigation_dbg::Version)
  (if (not (find-package "NAVIGATION_DBG"))
    (make-package "NAVIGATION_DBG"))
  (shadow 'Version (find-package "NAVIGATION_DBG")))
(unless (find-package "NAVIGATION_DBG::VERSION")
  (make-package "NAVIGATION_DBG::VERSION"))

(in-package "ROS")
;;//! \htmlinclude Version.msg.html


(defclass navigation_dbg::Version
  :super ros::object
  :slots (_version _branch _commit _build_time ))

(defmethod navigation_dbg::Version
  (:init
   (&key
    ((:version __version) "")
    ((:branch __branch) "")
    ((:commit __commit) "")
    ((:build_time __build_time) "")
    )
   (send-super :init)
   (setq _version (string __version))
   (setq _branch (string __branch))
   (setq _commit (string __commit))
   (setq _build_time (string __build_time))
   self)
  (:version
   (&optional __version)
   (if __version (setq _version __version)) _version)
  (:branch
   (&optional __branch)
   (if __branch (setq _branch __branch)) _branch)
  (:commit
   (&optional __commit)
   (if __commit (setq _commit __commit)) _commit)
  (:build_time
   (&optional __build_time)
   (if __build_time (setq _build_time __build_time)) _build_time)
  (:serialization-length
   ()
   (+
    ;; string _version
    4 (length _version)
    ;; string _branch
    4 (length _branch)
    ;; string _commit
    4 (length _commit)
    ;; string _build_time
    4 (length _build_time)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _version
       (write-long (length _version) s) (princ _version s)
     ;; string _branch
       (write-long (length _branch) s) (princ _branch s)
     ;; string _commit
       (write-long (length _commit) s) (princ _commit s)
     ;; string _build_time
       (write-long (length _build_time) s) (princ _build_time s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _version
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _version (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _branch
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _branch (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _commit
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _commit (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _build_time
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _build_time (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get navigation_dbg::Version :md5sum-) "66fc96f563678bbc551a5f0d05163bbf")
(setf (get navigation_dbg::Version :datatype-) "navigation_dbg/Version")
(setf (get navigation_dbg::Version :definition-)
      "# Version.msg

string version
string branch
string commit
string build_time
")



(provide :navigation_dbg/Version "66fc96f563678bbc551a5f0d05163bbf")


