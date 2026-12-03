# 60×25×140 mm 盒侧抓：MPC 全流程试验

操作员先在流程外按[调用指令](调用指令.md)手动开启 MPC，确认 `true` 成功后再启动此脚本。脚本通过 MPC 的 `/wa/wa_hardware_interface/neck_movej` 将颈部调到 `[0, 0.34]`，等待 3.5 秒再开始 RGB-D 拍摄。随后完成 SAM2 分割、FoundationPose 位姿与质量检查，按现有规则选左臂或右臂，再分别执行初始手势和第二步手势、预抓、靠近、接触手势、抬高 0.2 m。预抓、靠近和抬高均只调用 `/wa/points_seq_tracking_with_joints`；脚本不切换 MPC 模式，也没有上半身 SDK 运动请求。手指仍使用独立的 `/zj_humanoid/hand/joint_switch/{arm}` 服务。

连接机器人后，从拍摄开始运行：

```bash
bash scripts/run_side_grasp_mpc_once.sh --execute
```

可用已保存的视觉结果只计算目标，不连接机器人：

```bash
bash scripts/run_side_grasp_mpc_once.sh --preview-existing outputs/side_auto_box_060x025x140_20261201_111813_495803034
```

头部结果保存为本次目录的 `mpc_neck_start.json`；计划写入 `mpc_side_plan.json`。三个阶段各写入 `mpc_pregrasp_result.json`、`mpc_grasp_result.json`、`mpc_lift_result.json` 与对应日志。遇到视觉位姿无效、待机臂偏离记录的起始位姿、服务失败或末端未到位，流程停止，后续手势和运动不会执行。

MPC 服务每次收到左右臂各一个目标位姿，`time_points=[6.0]`、`joint_num=23`、`states=当前 /DualArmMobile/currenState 的 23 维值`、`weight=1.0`、`max_period=2.0`、`type=quintic`。关节向量按 WA2 MPC 顺序原样传递，不按 SDK MoveJ 顺序重排；它是当前姿态的关节提示，任务空间目标仍由双臂末端位姿指定。需要调慢时可设置 `MPC_PREGRASP_SECONDS`、`MPC_GRASP_SECONDS`、`MPC_LIFT_SECONDS`。

视觉计划使用现有 `zj_humanoid/BASE` 坐标。目标发送给 MPC 前按 WA2 文档保持 XY 和四元数、Z 加 0.35 m。当前末端和到位反馈只读 `/DualArmMobile/currentEEPose/FrameL`、`FrameR`；当前关节只读 `/DualArmMobile/currenState`。本次记录的双臂初始 TCP 和 23 维关节状态见 [`mpc_initial_wa2.json`](../grasp/config/mpc_initial_wa2.json)。预抓前，两臂末端和关节都须接近这份初始姿态，避免机器人已改变姿态时直接沿用旧待机目标。

当前运动和手势仍是 25 mm 厚度盒的试验参数，左、右侧抓为初步调试结果。已连接机器人只读采集 MPC 状态并验证抓取镜像可访问话题与服务类型；尚未发送 MPC 轨迹，实际运动、到位检查及手指服务与 MPC 同时使用的效果仍需操作员试验。
