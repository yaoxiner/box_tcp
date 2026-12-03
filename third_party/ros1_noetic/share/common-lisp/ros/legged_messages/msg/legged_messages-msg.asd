
(cl:in-package :asdf)

(defsystem "legged_messages-msg"
  :depends-on (:roslisp-msg-protocol :roslisp-utils :std_msgs-msg
)
  :components ((:file "_package")
    (:file "base_info" :depends-on ("_package_base_info"))
    (:file "_package_base_info" :depends-on ("_package"))
    (:file "contact_info" :depends-on ("_package_contact_info"))
    (:file "_package_contact_info" :depends-on ("_package"))
    (:file "end_effector_info" :depends-on ("_package_end_effector_info"))
    (:file "_package_end_effector_info" :depends-on ("_package"))
    (:file "joint_info" :depends-on ("_package_joint_info"))
    (:file "_package_joint_info" :depends-on ("_package"))
    (:file "motor_info" :depends-on ("_package_motor_info"))
    (:file "_package_motor_info" :depends-on ("_package"))
    (:file "wbc_command" :depends-on ("_package_wbc_command"))
    (:file "_package_wbc_command" :depends-on ("_package"))
  ))