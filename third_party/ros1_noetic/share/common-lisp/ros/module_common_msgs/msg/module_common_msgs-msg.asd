
(cl:in-package :asdf)

(defsystem "module_common_msgs-msg"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "ErrorInfo" :depends-on ("_package_ErrorInfo"))
    (:file "_package_ErrorInfo" :depends-on ("_package"))
    (:file "ModuleStatus" :depends-on ("_package_ModuleStatus"))
    (:file "_package_ModuleStatus" :depends-on ("_package"))
  ))