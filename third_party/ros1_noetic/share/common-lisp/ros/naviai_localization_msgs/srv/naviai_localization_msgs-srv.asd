
(cl:in-package :asdf)

(defsystem "naviai_localization_msgs-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "Lio" :depends-on ("_package_Lio"))
    (:file "_package_Lio" :depends-on ("_package"))
    (:file "Location" :depends-on ("_package_Location"))
    (:file "_package_Location" :depends-on ("_package"))
    (:file "Mapping" :depends-on ("_package_Mapping"))
    (:file "_package_Mapping" :depends-on ("_package"))
    (:file "MappingEnd" :depends-on ("_package_MappingEnd"))
    (:file "_package_MappingEnd" :depends-on ("_package"))
    (:file "MappingStart" :depends-on ("_package_MappingStart"))
    (:file "_package_MappingStart" :depends-on ("_package"))
    (:file "Post_processing" :depends-on ("_package_Post_processing"))
    (:file "_package_Post_processing" :depends-on ("_package"))
  ))