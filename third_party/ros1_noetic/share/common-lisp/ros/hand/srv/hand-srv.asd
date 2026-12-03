
(cl:in-package :asdf)

(defsystem "hand-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "Gesture" :depends-on ("_package_Gesture"))
    (:file "_package_Gesture" :depends-on ("_package"))
    (:file "HandJoint" :depends-on ("_package_HandJoint"))
    (:file "_package_HandJoint" :depends-on ("_package"))
  ))