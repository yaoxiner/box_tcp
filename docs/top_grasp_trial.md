# SDK 顶抓首版

首版沿用 SAM2 → FoundationPose → 位姿质量检查 → 头部 TF → 双臂 `movej_by_pose/whole_body`（`arm_type=11`）的侧抓结构。视觉只接受 CAD 判为 `top` 的画面。顶抓按**夹持轴两端**选手：机器人基座 `+X` 指向远处、`+Y` 指向左侧；右端比左端靠近机器人时选左手，左端比右端靠近机器人时选右手。两端的基座 X 深度差或 Y 横向差不超过夹持厚度的 20% 时视作近似摆平，默认右手；当前 25 mm 厚度对应 5 mm，可用 `TOP_TIE_ARM=left` 修改平局偏好。选择与盒中心在画面左边还是右边无关；`top_grasp_plan.json` 保存两端坐标、X/Y 差、选手原因。另一只手使用记录的安全待机 TCP，运动前先检查两臂当前 TCP 是否仍在起始位置。

几何门槛：**任何顶抓姿态的 CAD 竖直高度必须 ≥40 mm**；低于 40 mm 时视觉仍输出 6D 位姿，但当前顶抓规划和运动入口跳过，留给后续独立抓取策略。小面朝下的 140 mm 侧抓/顶抓分界不变。现有盒型尺寸见 [`box_sizes.yaml`](../config/box_sizes.yaml)，完整规则见[抓取准入规则](graspability_rules.md)。

目前有 25 mm 手势样本的可运动组合是 **60×25×140 mm 盒、中面朝下、顶抓两个大面**。其夹持厚度为 25 mm。试验值保存在 [`boxes.yaml`](../grasp/config/boxes.yaml) 的 `top_grasp_tuning`：名义预抓点沿顶面法向上方 0.15 m，高位观察点在名义预抓点的基座 Z 再加 0.10 m；**2026-12-02 已到位的预抓点从高位观察点取基座 X −0.05 m、Z −0.05 m**，记录于 `outputs/top_pregrasp_start_box_060x025x140_20261202_143419_893848365`。首次抓取试验点从预抓点取基座 Z −0.10 m，已到位；下一点在此基础上再降 0.02 m，累计相对预抓点 **Z −0.12 m**，X、Y、TCP 朝向不变。这个点尚未验证为实际接触位置。抬起试验目标从该点沿基座 Z 加 0.20 m。

上述基座 XYZ 差值只描述这次参考姿态。新计划沿当前夹持面的三个模型轴，分别加入对应 CAD 尺寸的半长，再加已调好的 TCP 手部余量；盒子尺寸或朝向变化时，基座 XYZ 差值随之变化。侧抓和顶抓都按三个半尺寸计算。公式和适用范围见[动态抓取几何](dynamic_grasp_geometry.md)。

左手顶抓目标在同一几何目标上再加侧抓试验得到的 TCP 修正：参考盒角下基座 `X/Y/Z` 各 `+0.01 m`。与侧抓一致，X/Y 修正跟着盒子水平角旋转，Z 保持 `+0.01 m`；实际每帧的数值记录为 `left_tcp_correction_base_m`。右手不加此项。该左手顶抓位置和朝向尚待真机验证。

顶抓规划会将夹持轴与右手示教参考方向对齐。长方体的相对两面没有天然正负方向，FoundationPose 偶尔把水平轴翻转 180°；此时几何轮廓仍能通过检查，但原本在盒子靠机器人一侧的 TCP 偏移会被放到另一侧。规划现对这组等价轴做统一，并在 `top_grasp_plan.json` 记录 `pinch_axis_flipped_for_reference`。

视觉默认在图像 `x=380–1100、y=350–700` 搜索盒子，单独在 `x=500–850、y=450–700` 拟合桌面；侧抓 SAM2 入口使用相同默认区域。深度点提示没有得到合格掩码时，SAM2 会再用深度组件的紧外接框提示；深度只留下碎片时，顶抓还会按 CAD 投影尺寸扩大提示框，寻找完整盒面。如果 SAM2 把盒子下方的桌面一起分进掩码，且初次 FoundationPose 的深度误差仍小，程序会用 CAD 投影的紧框再次提示 SAM2，并对新掩码重新估计位姿；新结果仍须通过原有覆盖率、深度误差和轮廓 IoU 门槛。候选按前排优先，但非盒物体的完整 CAD 轮廓 IoU 低于 0.75 时直接淘汰并继续尝试后排候选。桌面平面拟合只确定支撑高度，不表示候选一定落在实体桌面范围内，因此不能代替 CAD 轮廓检查。临时调整可设 `BOX_FOREGROUND_ROI` 和 `BOX_SUPPORT_ROI`，无需修改脚本。

2026-12-02 的一次失败帧中，未经约束的桌面拟合选中了盒子附近的另一个宽平面，导致盒子不再属于深度前景，并报 `No candidate has enough valid changed depth`。现在视觉节点从同帧附近的机器人头部 TF 与相机外参计算基座竖直方向在相机中的法向，只接受与该方向相差不超过 15° 的支撑平面；TF 缺失或过旧时停止该帧。用失败时保存的 RGB-D 帧离线重放，轮廓 IoU 为 0.947、掩码覆盖率 0.973、深度误差约 2.5 mm。若机械臂持盒遮住桌面，或者相机已转向没有足够桌面的画面，仍会安全地拒绝该帧；应在机械臂回到观察位置、目标盒置于桌面后重新拍摄。

参考盒位姿中，右手 TCP −Z 相对盒顶法向约倾斜 **40°**，主要指向基座 +X。现在保存的是 TCP 相对夹持面坐标系的完整朝向；盒子旋转时朝向随面轴旋转。`TOP_AWAY_TILT_DEG` 只调整这个参考倾角与当前面横向轴的相对角，不再把基座 Y 当作所有盒姿态的固定旋转轴。侧抓仍从当前侧面法向和盒角计算朝向。右手只有这一个盒姿态的试验记录，左手镜像值仍未真机验证。

当前顶抓朝向和高位观察点仍属调试参数。机器人连接后，操作员手动关闭 MPC，再使用下列 SDK 只读检查与运动命令：

只看当前盒子的顶抓朝向与图像、完全不运动，可运行：

```bash
bash scripts/inspect_top_orientation_once.sh box_060x025x140
```

脚本保存 `top_orientation_overlay.png`、`top_orientation_crop.png` 和 `top_orientation_inspection.json`。图中洋红色箭头从高位 TCP 出发，表示实际 TCP −Z 进给方向；灰线连接高位 TCP 与盒顶中心，青色标出两接触面间的夹持轴，红、绿分别是 TCP +X、+Y；这些数学轴与灵巧手实体掌心的对应关系仍待真机观察。顶抓采集会从通过质量检查的帧中选 CAD 轮廓 IoU 最高且不低于 0.75 的一帧，避免手部遮挡造成的伪通过。

以后需要只用保存画面重绘时，运行 `bash scripts/inspect_top_orientation_once.sh box_060x025x140 --from-run outputs/运行目录`。

观察朝向时，可先只读计算高位观察目标；它来自旧名义预抓点的基座 Z +0.10 m，不调用手指或运动服务：

```bash
bash scripts/run_top_high_observation_once.sh
```

输出的运行目录含 `top_orientation_overlay.png`、`top_grasp_plan.json`，可先查看朝向与目标位姿。确认盒子和机器人没有移动、该帧仍在 120 秒有效期内时，由操作员单独执行：

```bash
bash scripts/run_top_high_observation_once.sh --execute-from-run outputs/刚才的运行目录
```

该阶段只调用 SDK 双臂 `movej_by_pose/whole_body`（`arm_type=11`），另一只手保持已记录的初始 TCP；发送前检查两臂当前 TCP 与初始位姿。也可由操作员运行 `bash scripts/run_top_high_observation_once.sh --execute`，重新拍摄并直接运动到高位观察点。它不会继续到预抓点或抓取点。

已从高位观察点到位且盒子未移动时，可复用同一帧继续调新预抓点。先只读检查：

```bash
bash scripts/run_top_pregrasp_from_observation.sh outputs/高位观察运行目录
```

确认目标后由操作员在末尾加 `--execute`。脚本要求保存的高位观察结果成功、当前抓取手 TCP 仍在该观察点附近、另一只手仍在记录的待机位姿；这一步不重新拍摄，不进入抓取点。运动前对选中手分别调用初始手势和第二步手势 `[-0.57, 1.2, 0.36, 0.34, 0.34, 0.29]`。

若手臂已经回到记录的起始位姿，不能再用“从高位观察点继续”的旧运行目录。此时运行 `bash scripts/run_top_pregrasp_from_start.sh` 重新拍摄并预览新预抓点，由操作员加 `--execute` 才从起始位姿直接到新预抓点；运动前分别调用初始和第二步手势。

若已经到达本次预抓点、盒子和机器人基座未移动，可从保存的同一帧继续试调抓取位置。先预览：

```bash
bash scripts/run_top_grasp_from_pregrasp.sh outputs/top_pregrasp_start_box_060x025x140_20261202_143419_893848365
```

确认抓取试验点后，由操作员在末尾加 `--execute`。这会先分别调用初始和第二步手势，再用 SDK 双臂服务移动到预抓点的基座 Z −0.12 m，**不会自动闭合到接触手势或抬起**。运动前重新核对两臂当前 TCP、保存的预抓到位结果和当前配置；盒子位置若已改变，不要复用该保存帧。

若已到达首次 Z −0.10 m 试验点，则使用继续下降入口，它读取该点的到位结果，并核对当前 TCP：

```bash
bash scripts/run_top_grasp_adjustment.sh outputs/top_pregrasp_start_box_060x025x140_20261202_143419_893848365
```

预览显示下一目标后，由操作员加 `--execute`。该次仅下降基座 Z 0.02 m，不调用手指服务，不闭手，不抬起。

本次 2026-12-02 的 Z −0.12 m 试验点已到位。盒子夹持厚度仍为 25 mm，顶抓最终闭手沿用同一只手的侧抓 25 mm 样本；右手为 `[0.32, 1.2, 0.47, 0.50, 0.50, 0.46] rad`。手指服务单独调用，不附带机械臂运动。操作员观察当前点位合适后执行：

```bash
HAND_TRIAL_RUN_NAME=top_pregrasp_start_box_060x025x140_20261202_143419_893848365 \
  bash scripts/apply_25mm_hand.sh right contact --execute
```

本次闭手服务已返回成功。沿基座 Z 抬高 0.20 m、观察盒子是否掉落时，先只读预览，确认后由操作员执行第二条：

```bash
bash scripts/run_top_lift_from_grasp.sh outputs/top_pregrasp_start_box_060x025x140_20261202_143419_893848365
bash scripts/run_top_lift_from_grasp.sh outputs/top_pregrasp_start_box_060x025x140_20261202_143419_893848365 --execute
```

此入口要求最新抓取试验点已到位、25 mm 接触手势服务成功；运动前再核对抓取手当前 TCP 与最新到位点，以及另一只手的待机 TCP。目标约为基座 `(0.5952, -0.0693, 0.8641) m`，朝向不变，`arm_type=11`。

SDK 顶抓本身可先**只规划**：

```bash
bash scripts/run_top_grasp_once.sh box_060x025x140 --preview
```

查看本次运行目录的 `top_grasp_plan.json`、`orientation.json` 和 `source_frame.txt` 指向的 `pose_overlay.png`。首次运动建议只到预抓点：

```bash
bash scripts/run_top_grasp_once.sh box_060x025x140 --execute-pregrasp
```

此模式重新拍摄，分别调用初始手势和第二步手势，然后只发送一次双臂预抓请求，停止于预抓点。接触距离与掌心角度经现场调整后，可在明确接受当前试验参数的情况下运行完整序列：

```bash
bash scripts/run_top_grasp_once.sh box_060x025x140 --execute-all --allow-unverified-top
```

完整序列重新拍摄并校验后，按夹持轴自动选择左手或右手，先只读确认双臂 TCP 都在记录的起始位姿，再依次调用所选手的初始手势、第二步手势、双臂预抓、双臂抓取试验点、接触手势、基座 Z +0.20 m 抬起；任何一步失败即停止。另一只手保持记录的安全待机 TCP，双臂请求始终为 `arm_type=11`。左手顶抓目标含单独的 XYZ 修正，但其掌心朝向和接触点仍未真机验证；`--allow-unverified-top` 表示操作员要进行这类试验。可通过 `TOP_PRE_CLEARANCE_M`、`TOP_CONTACT_CLEARANCE_M`、`TOP_ARM`、`TOP_TIE_ARM` 临时试调；长期定值写回 `boxes.yaml`。保存画面已有 `orientation.json` 等产物时，可加 `--from-run outputs/运行目录` 只用该帧重算计划；从起始位姿运动仍要求新鲜图像。

85×37×62 mm 盒虽然 CAD 规则是顶抓，但目前没有 37/62 mm 对应手势；本版仅给它生成只读视觉计划，不发送抓取运动。其他朝下面和盒型的手势、TCP 位置与绕轴姿态仍需后续逐项标定。
