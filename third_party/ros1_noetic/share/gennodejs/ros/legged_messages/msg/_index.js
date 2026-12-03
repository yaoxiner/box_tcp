
"use strict";

let contact_info = require('./contact_info.js');
let wbc_command = require('./wbc_command.js');
let joint_info = require('./joint_info.js');
let end_effector_info = require('./end_effector_info.js');
let motor_info = require('./motor_info.js');
let base_info = require('./base_info.js');

module.exports = {
  contact_info: contact_info,
  wbc_command: wbc_command,
  joint_info: joint_info,
  end_effector_info: end_effector_info,
  motor_info: motor_info,
  base_info: base_info,
};
