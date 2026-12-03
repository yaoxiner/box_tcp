
(cl:in-package :asdf)

(defsystem "naviai_localization_msgs-msg"
  :depends-on (:roslisp-msg-protocol :roslisp-utils :std_msgs-msg
)
  :components ((:file "_package")
    (:file "Feedback" :depends-on ("_package_Feedback"))
    (:file "_package_Feedback" :depends-on ("_package"))
    (:file "MappingFeedback" :depends-on ("_package_MappingFeedback"))
    (:file "_package_MappingFeedback" :depends-on ("_package"))
    (:file "MappingResult" :depends-on ("_package_MappingResult"))
    (:file "_package_MappingResult" :depends-on ("_package"))
  ))