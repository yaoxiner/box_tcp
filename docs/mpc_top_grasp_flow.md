# 60×25×140 mm 盒顶抓：MPC 首版

此入口参照 [MPC 侧抓流程](mpc_side_grasp_flow.md)。操作员在流程外开启 MPC；脚本不会切换 MPC 模式。头部使用 `/wa/wa_hardware_interface/neck_movej` 到 `[0, 0.34]`，再采集 RGB-D，经 SAM2、FoundationPose、质量检查和头部 TF 得到盒位姿。只接受 **中面朝下、夹持厚度 25 mm、模型姿态高度至少 40 mm** 的 `box_060x025x140` 顶抓运动。低于 40 mm 时视觉继续输出 6D 位姿，当前顶抓动作跳过，后续另写抓取策略。其他顶抓姿态没有经当前脚本标定的运动和手势。

顶抓 TCP −Z 当前额外按 `boxes.yaml` 的试验值朝机器人基座 +X 倾斜 40°，可通过 `TOP_AWAY_TILT_DEG` 临时改动。该角度尚未真机验证；它也会改变 TCP +Y 与盒子两大面夹持轴的夹角，因此应先用 SDK 高位观察命令核对灵巧手实体姿态，再尝试 MPC 预抓或接触。

预抓、靠近、抬起三段均调用 `/wa/points_seq_tracking_with_joints`，每次发送左右臂各一个目标；非抓取手保持记录的初始 TCP。23 维关节 `states` 每次从 `/DualArmMobile/currenState` 读取并按 MPC 原顺序传递。相机/视觉得到的 `zj_humanoid/BASE` 目标转到 MPC `base` 时，保留 XY、四元数，Z 加 0.35 m。三段到位均检查所选手及待机手的 MPC TCP；服务返回成功但未实际到位会停止。初始双臂和 23 维关节必须接近 [`mpc_initial_wa2.json`](../grasp/config/mpc_initial_wa2.json) 的记录。

有一份已保存、通过顶抓视觉校验的运行目录时，可离线只读计算 MPC 目标：

若要先检查当前盒子的朝向而不运动，运行 `bash scripts/inspect_top_orientation_once.sh box_060x025x140`；该命令会重新拍摄并保存标有 TCP −Z、TCP +X/+Y 和两接触面夹持轴的图像。它不调用 MPC 模式切换、头部、手臂或手指运动服务。

```bash
bash scripts/run_top_grasp_mpc_once.sh --preview-existing outputs/运行目录
```

机器人 MPC 恢复且操作员已在流程外开启后，首次建议只到预抓点：

```bash
bash scripts/run_top_grasp_mpc_once.sh --execute-pregrasp
```

该命令会调整头部、拍摄、生成计划，分别调用初始手势和第二步手势，然后只执行预抓。确认接触点、掌心姿态及运行空间后，完整试验命令为：

```bash
bash scripts/run_top_grasp_mpc_once.sh --execute --allow-unverified-top
```

完整顺序是初始手势、第二步手势、预抓、沿基座 Z 下降约 0.12 m 到当前试验点、接触手势、基座 Z 抬高 0.20 m。手势使用独立的 `/zj_humanoid/hand/joint_switch/{arm}` 服务；不向 SDK 上半身发送 MoveJ 目标。顶抓依据夹持轴两端的前后关系自动选左右手，近似摆平默认右手；左手目标额外加入侧抓试验的 XYZ 各 +0.01 m 参考修正，其中 XY 随盒角旋转。左手顶抓掌心朝向与接触点仍待真机验证；`--allow-unverified-top` 用于明确发起此类试验。顶抓的试验参数与 [SDK 顶抓](top_grasp_trial.md) 共用 `boxes.yaml`；可临时设置 `TOP_ARM`、`TOP_TIE_ARM`、`TOP_PRE_CLEARANCE_M`、`TOP_CONTACT_CLEARANCE_M`。运动时间可用 `MPC_PREGRASP_SECONDS`、`MPC_GRASP_SECONDS`、`MPC_LIFT_SECONDS` 设置（单段 2–30 秒）。

结果写在 `outputs/top_mpc_.../`：`mpc_top_plan.json`、`top_grasp_plan.json`、视觉图像与位姿、每段 `mpc_*_result.json` 和日志。MPC 服务失败、TCP 未到位、视觉结果过旧、初始姿态不符或 CAD 高度低于门槛时会停止后续阶段。当前尚未真机验证 MPC 顶抓运动；接触点、掌心角度及手势仅供逐步调试。
