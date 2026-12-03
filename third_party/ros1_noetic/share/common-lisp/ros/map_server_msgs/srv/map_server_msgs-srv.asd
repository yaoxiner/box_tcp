
(cl:in-package :asdf)

(defsystem "map_server_msgs-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils :map_server_msgs-msg
)
  :components ((:file "_package")
    (:file "GetCurMapInfo" :depends-on ("_package_GetCurMapInfo"))
    (:file "_package_GetCurMapInfo" :depends-on ("_package"))
    (:file "GetMapList" :depends-on ("_package_GetMapList"))
    (:file "_package_GetMapList" :depends-on ("_package"))
    (:file "SetMap" :depends-on ("_package_SetMap"))
    (:file "_package_SetMap" :depends-on ("_package"))
  ))