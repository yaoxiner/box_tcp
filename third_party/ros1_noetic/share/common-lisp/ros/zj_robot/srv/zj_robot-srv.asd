
(cl:in-package :asdf)

(defsystem "zj_robot-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "BasicInfo" :depends-on ("_package_BasicInfo"))
    (:file "_package_BasicInfo" :depends-on ("_package"))
    (:file "ConnectWifi" :depends-on ("_package_ConnectWifi"))
    (:file "_package_ConnectWifi" :depends-on ("_package"))
    (:file "FaceScreen" :depends-on ("_package_FaceScreen"))
    (:file "_package_FaceScreen" :depends-on ("_package"))
    (:file "FaceShow" :depends-on ("_package_FaceShow"))
    (:file "_package_FaceShow" :depends-on ("_package"))
    (:file "SetZero" :depends-on ("_package_SetZero"))
    (:file "_package_SetZero" :depends-on ("_package"))
    (:file "WifiList" :depends-on ("_package_WifiList"))
    (:file "_package_WifiList" :depends-on ("_package"))
  ))