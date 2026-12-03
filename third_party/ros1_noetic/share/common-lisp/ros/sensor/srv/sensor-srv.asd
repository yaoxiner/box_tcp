
(cl:in-package :asdf)

(defsystem "sensor-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils :geometry_msgs-msg
)
  :components ((:file "_package")
    (:file "CameraInfo" :depends-on ("_package_CameraInfo"))
    (:file "_package_CameraInfo" :depends-on ("_package"))
  ))