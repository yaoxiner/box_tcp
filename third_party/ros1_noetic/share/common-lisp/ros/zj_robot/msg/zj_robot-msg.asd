
(cl:in-package :asdf)

(defsystem "zj_robot-msg"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "Errors" :depends-on ("_package_Errors"))
    (:file "_package_Errors" :depends-on ("_package"))
    (:file "ModulesMonitor" :depends-on ("_package_ModulesMonitor"))
    (:file "_package_ModulesMonitor" :depends-on ("_package"))
    (:file "Resource" :depends-on ("_package_Resource"))
    (:file "_package_Resource" :depends-on ("_package"))
    (:file "RobotState" :depends-on ("_package_RobotState"))
    (:file "_package_RobotState" :depends-on ("_package"))
    (:file "WorkStatus" :depends-on ("_package_WorkStatus"))
    (:file "_package_WorkStatus" :depends-on ("_package"))
  ))