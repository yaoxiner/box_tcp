
"use strict";

let PayLoadGet = require('./PayLoadGet.js')
let CartesianPlanningParamsSet = require('./CartesianPlanningParamsSet.js')
let MotionsManage = require('./MotionsManage.js')
let ArmType = require('./ArmType.js')
let Servo = require('./Servo.js')
let MoveJ = require('./MoveJ.js')
let CommonSrv = require('./CommonSrv.js')
let CartesianPlanningParamsGet = require('./CartesianPlanningParamsGet.js')
let SpeedL = require('./SpeedL.js')
let FK = require('./FK.js')
let MoveLByPath = require('./MoveLByPath.js')
let IsSingular = require('./IsSingular.js')
let PayLoadSet = require('./PayLoadSet.js')
let JacobianMatrixGet = require('./JacobianMatrixGet.js')
let FilesLists = require('./FilesLists.js')
let MoveJByPose = require('./MoveJByPose.js')
let ParamsSet = require('./ParamsSet.js')
let MoveJByPath = require('./MoveJByPath.js')
let IK = require('./IK.js')
let MotionsLoadedList = require('./MotionsLoadedList.js')
let ParamsGet = require('./ParamsGet.js')
let MoveL = require('./MoveL.js')
let Common = require('./Common.js')

module.exports = {
  PayLoadGet: PayLoadGet,
  CartesianPlanningParamsSet: CartesianPlanningParamsSet,
  MotionsManage: MotionsManage,
  ArmType: ArmType,
  Servo: Servo,
  MoveJ: MoveJ,
  CommonSrv: CommonSrv,
  CartesianPlanningParamsGet: CartesianPlanningParamsGet,
  SpeedL: SpeedL,
  FK: FK,
  MoveLByPath: MoveLByPath,
  IsSingular: IsSingular,
  PayLoadSet: PayLoadSet,
  JacobianMatrixGet: JacobianMatrixGet,
  FilesLists: FilesLists,
  MoveJByPose: MoveJByPose,
  ParamsSet: ParamsSet,
  MoveJByPath: MoveJByPath,
  IK: IK,
  MotionsLoadedList: MotionsLoadedList,
  ParamsGet: ParamsGet,
  MoveL: MoveL,
  Common: Common,
};
