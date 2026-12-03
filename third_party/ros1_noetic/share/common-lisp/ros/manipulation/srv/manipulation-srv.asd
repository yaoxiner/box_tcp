
(cl:in-package :asdf)

(defsystem "manipulation-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils :geometry_msgs-msg
               :manipulation-msg
               :sensor_msgs-msg
               :trajectory_msgs-msg
)
  :components ((:file "_package")
    (:file "CameraCalibration" :depends-on ("_package_CameraCalibration"))
    (:file "_package_CameraCalibration" :depends-on ("_package"))
    (:file "ExecutePickTask" :depends-on ("_package_ExecutePickTask"))
    (:file "_package_ExecutePickTask" :depends-on ("_package"))
    (:file "GetScenePose" :depends-on ("_package_GetScenePose"))
    (:file "_package_GetScenePose" :depends-on ("_package"))
    (:file "GraspTeach" :depends-on ("_package_GraspTeach"))
    (:file "_package_GraspTeach" :depends-on ("_package"))
    (:file "InstSeg" :depends-on ("_package_InstSeg"))
    (:file "_package_InstSeg" :depends-on ("_package"))
    (:file "JointSpaceTrajPlan" :depends-on ("_package_JointSpaceTrajPlan"))
    (:file "_package_JointSpaceTrajPlan" :depends-on ("_package"))
    (:file "PoseEst" :depends-on ("_package_PoseEst"))
    (:file "_package_PoseEst" :depends-on ("_package"))
    (:file "PoseSpaceTrajPlan" :depends-on ("_package_PoseSpaceTrajPlan"))
    (:file "_package_PoseSpaceTrajPlan" :depends-on ("_package"))
    (:file "SceneUpdate" :depends-on ("_package_SceneUpdate"))
    (:file "_package_SceneUpdate" :depends-on ("_package"))
  ))