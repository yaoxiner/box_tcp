
(cl:in-package :asdf)

(defsystem "hand-msg"
  :depends-on (:roslisp-msg-protocol :roslisp-utils :std_msgs-msg
)
  :components ((:file "_package")
    (:file "PressureSensor" :depends-on ("_package_PressureSensor"))
    (:file "_package_PressureSensor" :depends-on ("_package"))
  ))