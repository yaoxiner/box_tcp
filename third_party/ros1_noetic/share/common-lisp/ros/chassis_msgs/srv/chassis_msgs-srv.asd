
(cl:in-package :asdf)

(defsystem "chassis_msgs-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "ChargeControl" :depends-on ("_package_ChargeControl"))
    (:file "_package_ChargeControl" :depends-on ("_package"))
    (:file "Connect" :depends-on ("_package_Connect"))
    (:file "_package_Connect" :depends-on ("_package"))
    (:file "SpeedControl" :depends-on ("_package_SpeedControl"))
    (:file "_package_SpeedControl" :depends-on ("_package"))
    (:file "SteerControl" :depends-on ("_package_SteerControl"))
    (:file "_package_SteerControl" :depends-on ("_package"))
  ))