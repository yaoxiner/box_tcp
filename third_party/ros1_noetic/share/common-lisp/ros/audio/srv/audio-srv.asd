
(cl:in-package :asdf)

(defsystem "audio-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "GetDeviceList" :depends-on ("_package_GetDeviceList"))
    (:file "_package_GetDeviceList" :depends-on ("_package"))
    (:file "GetVolume" :depends-on ("_package_GetVolume"))
    (:file "_package_GetVolume" :depends-on ("_package"))
    (:file "SetDevice" :depends-on ("_package_SetDevice"))
    (:file "_package_SetDevice" :depends-on ("_package"))
    (:file "SetVolume" :depends-on ("_package_SetVolume"))
    (:file "_package_SetVolume" :depends-on ("_package"))
    (:file "SpeakerStop" :depends-on ("_package_SpeakerStop"))
    (:file "_package_SpeakerStop" :depends-on ("_package"))
  ))