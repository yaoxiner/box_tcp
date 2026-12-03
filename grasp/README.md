# 独立抓取镜像

2026-12-01 操作员确认 `box_060x025x140` 的左右手侧抓初步调试完成；当前位置、朝向、手势、保存的试验及运动服务待更换备注见[阶段存档](records/2026-12-01_side_grasp_preliminary.md)。

视觉镜像只输出盒子位姿。抓取镜像以 `/home/hmit/naviai_control` 的 `naviai_wa2_1.4.0:amd64` 控制器镜像为基础，包含 ROS Noetic、`upperlimb/MoveJByPose` 服务类型和观察位姿客户端。Jetson 上可把构建参数换成 `naviai_wa2_1.4.0:arm64`。

## 盒型和关节记录

所有新模型统一写作 **长 × 宽 × 高**，CAD/OBJ 的本体轴对应 `X=长、Y=宽、Z=高`，尺寸用米写入 `dimensions_m`。大、中、小面按两个边长的**面积**排序，与“长宽高”的字段顺序不同。例如 `60 × 25 × 140 mm` 的大面为 `60×140`，中面为 `25×140`，小面为 `60×25`；相应竖放高度分别为 `25、60、140 mm`。是否侧抓、接触哪对面、夹持开度及最低可抓高度要按盒型和灵巧手实测规则设置；不能仅由字段顺序推断。

[`config/boxes.yaml`](config/boxes.yaml) 按盒型 ID 保存尺寸、三种朝下面、接近方式、接触面及夹持间距。每个朝下面和左右手均有独立的示教槽位：机械臂的 **8** 个关节观察/抓取位置，以及灵巧手的 **6** 个关节张开/预抓/接触位置。`tcp_orientation_offset_rpy_rad` 预留灵巧手侧过来的局部姿态修正，`tcp_to_box_center_m` 预留接触位置偏移，均待实测。关节顺序与角度范围取自 `naviai_control` 的 WA2 限位和 Hand API。未示教的值为 `null`，`verified_grasp` 为 `false`；观察位姿服务不会驱动手指。

`experiments/grasp/grasp_plan.py` 按每个盒子的三种面面积计算大、中、小面，不依赖固定轴号。所有盒型共用 `config/boxes.yaml` 的几何规则：小面朝下时，**模型竖直高度 ≥140 mm（含 140 mm）** 才侧抓两个大面；不足则从上方抓两个大面。中面朝下从上方抓大面，大面朝下从上方抓中面。实测高度已退出抓取模式判定；相机深度仍用于视觉候选、位姿计算和 CAD/深度残差检查。顶抓进给方向取 CAD 顶面外法向的反方向；灵巧手的 TCP 姿态偏移仍需单独标定，不能套用小面侧抓的 `−40°`。`box_060x025x140` 已登记尺寸和 OBJ，`hand_calibration_status: pending` 表示它的接触位置、手型和姿态偏移尚未示教，并不阻止几何规则判断。

当前侧抓预抓全流程使用 SAM2 主视觉入口：`SIDE_TIE_ARM=right bash scripts/run_side_pregrasp_sam2_once.sh box_060x025x140` 只生成预览；操作员在命令末尾加 `--execute` 时，脚本重新采集视觉和同步 TF，按 `arm_type=11` 同时给双臂目标，然后调用一次 `whole_body` 运动服务。选中右臂时，左臂目标是 `config/boxes.yaml` 中的待机 TCP；执行前会核对左臂当前 TCP 与记录值。新盒子的掌心与手指接触仍未标定，这一步只到预抓点。

2026-11-30 保存位姿的右手双阶段试验：`bash scripts/run_saved_side_grasp_sequence.sh` 由操作员触发，依次到预抓点和抓取试验点，不重新获取图像。两个点相对保存的盒子基座中心，X/Y 均为 `[-0.053192854, -0.123233257] m`；预抓 Z 为 `+0.15 m`，抓取试验 Z 为 `+0.000603184 m`。两次调用均用 `whole_body` 的 `arm_type=11`，左手取调用时当前 TCP 位姿作为保持目标；第一步服务失败或右手到位误差超过 10 mm 时停止第二步。手势由操作员另行分三步调用。保存位姿见 `outputs/side_sam2_box_060x025x140_20261130_140533/side_pregrasp_preview.json`。这组固定基座坐标只适用于盒子和机器人底座均未移动的试验，抓取接触尚未验证。

从拍摄开始的完整试验入口为 `bash scripts/run_side_grasp_full_once.sh box_060x025x140`。它先用 SAM2+FoundationPose 和同步 TF 计算本次盒子基座位姿，再依次执行初始手势、右手预抓、抓取试验点、拇指第二关节手势、最终接触手势、基座 `Z+0.2 m` 提起；三个手臂阶段复用同一次视觉结果。预抓相对盒子中心的 Z 为 `+0.15 m`，抓取试验点 Z 为 `+0.000603184 m`，提起时读取当前右手 TCP 并在其 Z 上加 `0.2 m`，保持当前 X/Y 和朝向。手臂调用均用 `arm_type=11`；第一步左手到记录的安全待机 TCP，后续左手保持当时的 TCP。三个手势分别为 `[-0.57,-0.01,0.36,0.34,0.34,0.29]`、`[-0.57,1.2,0.36,0.34,0.34,0.29]`、`[0.32,1.2,0.47,0.50,0.50,0.46]`；每个阶段通过独立的 `rosservice call /zj_humanoid/hand/joint_switch/right` 发送，无固定等待。提起前检查抓取点运动和最终手势服务均成功，并确认右手仍在抓取点 20 mm 内。左手 Y 反向修正 `-0.02 m` 已记录在配置中，左手侧抓还缺朝向与手势示教。

自动选左右手的单次拍摄完整入口为 `bash scripts/run_side_grasp_auto_once.sh --execute`。它先用 SAM2+FoundationPose 与同步 TF 选定手臂，再由同一次视觉数据准备相应 TCP 姿态和位置，依次调用所选手的三段手势、双臂预抓、抓取点和提起。左右端前后差小于 5 mm 时默认选右手；可在命令前设置 `SIDE_TIE_ARM=left`。视觉不满足小面朝下侧抓、无法选手或预抓目标校验失败时，在运动前退出。每次的角度、偏移与到位误差保存在独立运行目录的 `scan.json`、`side_pregrasp_preview.json` 和 `trial_geometry.json`。

右手以 `outputs/side_full_box_060x025x140_20261130_161858` 的盒子水平角 `−0.622619°` 为位置计算基准；左手基准直接取 `+0.622619°`，参考位置偏移取右手的 Y 镜像。左手还按用户平放试验反馈单独加 `X +0.01 m、Y +0.01 m、Z +0.01 m` 的暂定接触修正；XY 修正随盒角一起旋转，Z 保持竖直。基准角不要求实际摆放。此前左手用未调准的 `−20.457699°` 试验作参考，斜放时产生错误的换算偏移；旧记录保留供复盘。视觉预览显示参考角、本次角、角度差及旋转后的两个偏移；抓取点运动后写入 `trial_geometry.json`。左手 TCP 朝向仍用原有的右手镜像与 `+40°` 算法，右手位置算法不变。

厚度到手势的后续标定数据记录在 `robot.hand_grip_calibration_samples`，每条包括接触厚度、左右手、初始/拇指/接触三个 6 关节手势、来源和试验状态。左右手 25 mm 初始与拇指阶段保持原值；两手最终接触手势均按用户反馈改为 `[0.32,1.2,0.47,0.50,0.50,0.46] rad`，仍是待验证试验值。右手此前试抓使用的旧接触手势保存在配置的 `previous_contact_q_rad`。增加不同厚度的试验记录后，再验证插值关系和夹持效果，样本范围外暂不外推。

当前左右手对 `box_060x025x140` 小面朝下侧抓已有初步试验参数和操作员反馈；这仍不构成跨盒型、跨朝下面或跨厚度的标定规律。后续须分别收集多姿态和多厚度的成功接触记录。

2026-11-30 右手完整试验记录：`outputs/side_full_box_060x025x140_20261130_161858/` 中预抓、抓取点、三次手势服务与提起服务均返回成功；用户反馈“右手侧抓大概可以”。配置将其存为 `approximate_success_operator_reported`，不把服务成功等同于物体夹持传感器确认。随后 `outputs/side_full_box_060x025x140_20261130_162611/` 的视觉选中了左手，因没有左手 TCP 示教朝向而在运动前停止。

左手预抓试验入口：`bash scripts/run_left_side_pregrasp_once.sh` 只读预览，操作员加 `--execute` 才会重新拍摄并运动到预抓点。左手 TCP 姿态由上述成功右手试验姿态沿机器人 XZ 对称面镜像，再对齐本帧左侧盒面进给方向，并加基座 Z 轴 `+40°` 试验偏移。左手计算基准 `+0.622619°` 时，加入暂定修正后的预抓偏移为 `[-0.043192854,+0.133233257,+0.16] m`，抓取偏移为 `[-0.043192854,+0.133233257,+0.010603184] m`；其他角度按本帧盒角换算。右手保持记录的待机 TCP；执行前右手必须在该待机位置 3 cm、朝向 10° 内。若视觉选择右手，脚本拒绝左手试验。

左手完整试验入口为 `bash scripts/run_left_side_grasp_full_once.sh --execute`：重新拍摄并通过位姿校验后，依次调用左手初始手势、双臂预抓、左手抓取试验点、拇指阶段、接触阶段和左手当前 TCP 的基座 `Z+0.2 m` 提起。两个位置阶段的 X/Y 均使用本帧角度换算后的偏移，暂定抓取点 Z 偏移 `+0.010603184 m`。未选中的右手保持记录的待机 TCP，接触和提起时保持当时 TCP；所有机械臂请求用 `arm_type=11`。左手最终接触手势现为 `[0.32,1.2,0.47,0.50,0.50,0.46] rad`，手指接触和提起仍需现场验证。

左手现在默认从右手成功试验镜像位置偏移、加入左手专用修正，再按本帧盒角换算；`--flat-compare` 保留为兼容别名，不再要求水平角 `±5°` 内。左手 `−1.342120°` 的旧试抓保留为验证样本；当前左手相对镜像位置修正为 `X、Y、Z 各 +0.01 m`，并已保存当前修正下的左手完整试抓。左手 TCP 朝向继续用既有 `+40°` 算法，右手位置参数不变。

左手 2026-11-30 两次完整试验见 `outputs/left_full_box_060x025x140_20261130_164636/` 与 `outputs/left_full_box_060x025x140_20261130_165004/`。两次抓取点实际 TCP 与指令位置的误差分别约 `0.69 mm`、`0.40 mm`，因此用户看到的手相对盒子向远离机器人方向偏约 `1–2 cm` 不是控制器到位误差。随后 `outputs/left_full_box_060x025x140_20261130_170707/` 试过左手 `+50°`，用户反馈朝向错误，已恢复原来的 `+40°`。用户撤销了对左手 X 减 1 cm 的临时判断；当前左手位置恢复原试验值，待盒子水平摆放时重新观察。

历史侧抓偏移量测试使用 `bash scripts/run_visual_grasp_once.sh box_060x025x140`，只读当前相机、TF，输出独立目录中的 `scan.json`、`orientation.json`、`side_selection.json` 和位姿叠加图；不调用机械臂服务。这个历史入口的 `scan.json` 右手四元数只是按盒侧法向对齐 TCP `−Z` 的测试起点；当前侧抓试验应使用上述 SAM2 与抓取入口及阶段存档中的参数。

侧抓预抓点使用独立的 [预抓脚本](prepare_side_pregrasp.py) 和 `scripts/run_side_pregrasp_once.sh`。位置偏移统一记录于 `config/boxes.yaml` 的 `robot.side_pregrasp_test`：右手 `[-0.1,-0.2,+0.15] m`，左手 `[-0.1,+0.2,+0.15] m`，均为**机器人基座 XYZ**，与盒子中心相加。2026-11-27 已从左右 TCP 话题记录起始位姿：左手 `[0.331925,+0.351231,0.690398] m`，右手 `[0.331637,-0.351383,0.690408] m`，并保存原始四元数和时间戳。原始消息 `frame_id` 为空，坐标按控制器既有约定记为 `zj_humanoid/BASE`。侧抓请求统一使用 `arm_type=11`，`pose[0]` 左手、`pose[1]` 右手；未选中的手以记录的起始 TCP 为目标。执行前未选中的手必须位于记录位置 3 cm、朝向 10° 以内，否则拒绝；选中的手可继续逐步调位置。右手朝向从视觉轴对齐四元数出发，暂沿用旧盒子的 TCP 局部 Z 轴 `180°`、基座 Z 轴 `−40°` 的试验偏移；新盒子未验证。左手必须用 `--left-quat x y z w` 提供左手示教朝向。预览默认不调用服务；只有操作员运行以下第二条命令时才发送一次同步 whole_body MoveJByPose，且图像超过 60 秒会拒绝执行：

```bash
bash scripts/run_side_pregrasp_once.sh box_060x025x140
bash scripts/run_side_pregrasp_once.sh box_060x025x140 --execute
```

若已单独跑完视觉扫描，可在 60 秒内针对该扫描运行 `bash scripts/side_pregrasp.sh outputs/运行目录 --execute`。接下来调位置可加 `--offset-base DX DY DZ`，仍是相对盒子中心的基座系绝对偏移；调朝向可加 `--right-local-roll-deg 角度`、`--right-base-yaw-deg 角度`。所有动作都由操作员显式运行，脚本不调用 IK/FK。

当盒子左右两端到机器人的距离差不超过 5 mm，选手结果为平局。可用 `SIDE_TIE_ARM=right bash scripts/run_side_pregrasp_once.sh box_060x025x140` 在平局时明确选右手；若超过阈值，仍按更近的一端选择。

`boxes.box_085x037x062.faces.small.right.orientation_offset_trial` 保存过去的**侧抓相对旋转测试**：TCP 局部 Z 轴转 `180°`，再绕机器人基座 Z 轴转 `-40°`。用户当时评价“朝向差不多”。现行 140 mm 规则将该盒小面朝下判为顶抓，配置已把偏移标为 `archived_side_trial`；抓取脚本会拒绝把它用于当前目标。

把手和机械臂摆到示教姿态后，可用 `record_teach.py` 只读取 ROS `JointState` 并写入对应槽位，例如右手小面朝下的接触手型：

```bash
docker run --rm --network host --user "$(id -u):$(id -g)" \
  -v "$PWD/grasp/config:/opt/box_grasp/config" \
  box-grasp:amd64 python3 /opt/box_grasp/record_teach.py \
  --box-id box_085x037x062 --face small --arm right --stage hand6_contact_q_rad
```

同理可记录 `hand6_open_q_rad`、`hand6_pregrasp_q_rad`、`arm8_observation_q_rad`、`arm8_grasp_q_rad`。录入时会按配置中的 8 臂关节、6 手关节限位校验，不会调用运动服务。新增盒型时复制一个 `boxes.<id>` 节点并修改尺寸和三个朝下面的数据。

## 观察位姿测试

侧抓先运行 `side_selection.py`。它用盒子左右两端的基座 `X` 比较前后距离：左端近选左臂，右端近选右臂；差距不超过默认 5 mm 时输出 `near_tie`，由后续可达性和空间检查定手。它只输出选手和盒子几何接近候选，不调用机器人服务。

```bash
docker run --rm --user "$(id -u):$(id -g)" -v "$PWD/outputs:/work/outputs" \
  box-grasp:amd64 python3 /opt/box_grasp/side_selection.py \
  --orientation /work/outputs/live_observe_execute_2026_11_26_orientation.json \
  --output /work/outputs/live_observe_execute_2026_11_26_side_selection.json
```

```bash
docker build -f grasp/Dockerfile --build-arg CONTROL_IMAGE=naviai_wa2_1.4.0:amd64 -t box-grasp:amd64 .
```

默认只准备 JSON，不发送运动。以 `outputs/live_grasp_2026_11_26_orientation.json` 为例：

```bash
docker run --rm --network host --user "$(id -u):$(id -g)" \
  -v "$PWD/outputs:/work/outputs" -v "$PWD/input:/work/input:ro" \
  box-grasp:amd64 python3 /opt/box_grasp/observe_pose.py \
  --orientation /work/outputs/live_grasp_2026_11_26_orientation.json \
  --metadata /work/input/live_grasp_2026_11_26/metadata.json \
  --arm right --candidate-index 1 \
  --output /work/outputs/grasp_observation_request.json
```

观察位姿由视觉盒子中心加配置偏移计算；`--candidate-index` 明确指定盒子侧面候选，右臂必须选右侧，左臂必须选左侧。右侧候选的**外法向**几乎沿基座 `-Y`，右手从该侧抓的几何进给方向是其反向，几乎沿 `+Y`。程序输出的轴对齐四元数以此作为 TCP `-Z`，但绕这条轴的滚转角仍由旧顶抓示教外推，未标定灵巧手掌心、手指夹持轴及接触中心。脚本仅在显式传入 `--execute` 且图像与 TF 足够新鲜时调用运动服务；左手必须另给 `--left-quat x y z w`，不得复用右手示教。单臂请求始终把目标写入 `pose[0]`，`pose[1]` 放另一只手当前位姿；速度和加速度均为 `0.1 rad/s`、`0.1 rad/s²`，同步执行。服务的 `success` 只表示命令调用结果，脚本另外读取运动后 TCP 位置和朝向误差。

运动入口在新鲜度和视觉检查之后，会先调用 `IK/<arm>_arm` 做只读逆解；无解时不会调用 `MoveJByPose`。机器人当前 IK 请求实际使用 `geometry_msgs/Pose[2]`，与本机控制器旧版生成的单 Pose Python 类不同，因此抓取镜像单独生成了兼容服务类，不改动控制器镜像。

2026-11-26 观察测试：新帧位姿见 `outputs/live_observe_execute_2026_11_26_pose.json`，目标与第一次服务响应见 `outputs/live_observe_execute_2026_11_26_request.json`。目标为基座系约 `(0.442, -0.109, 0.642) m`。右臂 `MoveJByPose` 返回 `success=false`，读回 TCP 保持原位；随后右臂 IK 对该目标返回 0 解。左臂在同一位置分别用向左外侧试算朝向和右手试算朝向检查，也均返回 0 解；左臂当前真实位姿的 IK 则返回 1 解。结果见 `outputs/live_observe_execute_2026_11_26_ik*.json`。这些测试没有触发灵巧手动作；左手也未执行运动。

左臂曾找到一个有 IK 解的观察测试点 `(0.360, 0.100, 0.642) m`。历史预备请求与只读 IK 结果见 `outputs/left_observation_preview.json`、`outputs/left_observation_preview_ik.json`。该四元数由右手顶抓示教外推，不是左手侧抓示教，且未校验左侧法向的反方向；旧运动命令已撤下。侧抓运动现在必须显式提供 `--side-outward x y z`，并核对 TCP `-Z` 与其反方向相差不超过 20°。

右臂复查：用户将观察偏移改为相对盒子中心 `x−0.1 m、y−0.1 m、z+0.2 m`，对应 `(0.44224, -0.20878, 0.64174) m`。以右手侧抓试算朝向和当前全身 22 关节作 IK 种子，结果仍为 0 解。只把 X 收回到 `0.380 m`，保持 Y、Z 与该偏移一致时，IK 返回 1 解；FK 复核位置误差约 `0.5 mm`、旋转误差约 `0.02°`。这个点的实际偏移是 `x−0.16224 m、y−0.1 m、z+0.2 m`，预备请求保存在 `outputs/right_observation_yminus010_preview.json`。此结果只验证运动学，尚未执行右臂动作或检查路径碰撞；不要把它写成所有盒子通用的固定偏移。

随后曾把 `TCP -Z` 对齐盒子中心指向右侧的向量 `[+0.03282, -0.99931, +0.01760]`，得到四元数 `[0.5412825133, -0.4645545206, -0.4736624539, -0.5165716000]`。观察点 `(0.360, -0.250, 0.640) m` 对该朝向 IK 有解，FK 回算位置误差约 `0.42 mm`、旋转误差约 `0.002°`。历史记录见 `outputs/right_observation_box_aligned_reachable_preview.json`、`outputs/right_observation_box_aligned_reachable_ik.json`、`outputs/right_observation_box_aligned_reachable_fk.json`。这些记录是运动学测试结果，**不能作为新的运动指令**。

**更正：上段向量实际上是盒子中心指向右侧的外法向。** 从右侧观察点朝盒子伸出，方向应具有相反的侧向分量。上段四元数让 `TCP -Z` 指向盒子外侧；在该观察点，`TCP -Z` 与观察点指向盒子中心的三维夹角为 `117.1°`。图见 `outputs/right_observation_direction_diagnostic.png`。`manual_observation.py` 现在会在发送运动前拒绝这种 `TCP -Z` 背离盒子中心的侧抓目标。IK/FK 有解只证明运动学可达，不能证明手的伸出方向正确。

此后还曾把 TCP `-Z` 从观察点直接指向历史帧中的盒子中心，得到四元数 `xyzw=[0.3319525415, 0.2525987976, -0.9088109852, 0.0079969329]`。默认 IK 返回 1 解，但该方向混入观察点本身的前后和高度偏移，与正确侧抓进给方向相差超过 60°；它也不能作为侧抓测试命令。历史预备请求和验证结果见 `outputs/right_observation_to_center_preview.json`、`outputs/right_observation_to_center_ik_default.json`、`outputs/right_observation_to_center_fk.json`。

进一步按盒子侧面法向重算：右侧外法向为 `[+0.032819, -0.999306, +0.017595]`，因此**右手侧抓进给方向**为 `[-0.032819, +0.999306, -0.017595]`，恰好等于左侧外法向；左手侧抓方向相反。上段“观察点直接指向盒子中心”混入了观察点本身的前后、高度偏移，并不是侧抓进给方向。保持旧示教滚转角的右手轴对齐测试四元数为 `xyzw=[0.4928789361, 0.4982696985, -0.4903766173, 0.5180042809]`。在 `(0.360, -0.250, 0.640) m` 无 IK 解；`(0.340, -0.180, 0.700) m` 虽有解，但右臂 Chest_Z 接近关节上限。改用更远的 `(0.300, -0.220, 0.750) m` 后，IK 有 1 解、FK 位置误差约 `0.36 mm`、旋转误差约 `0.021°`，胸部关节余量更大。新方向投影图为 `outputs/right_side_normal_inward_visual.png`，仅准备不执行的请求见 `outputs/right_side_normal_inward_better_preview.json`。该预备请求记录 TCP 轴与右侧法向反方向的夹角为 `0°`。此四元数仍未包含灵巧手需“侧过来”的角度偏移，不能当成最终夹持姿态；本轮未发送运动服务。

右手现场观察反馈：上述 TCP 伸出方向正确，掌心朝外。保存的执行记录 `outputs/right_side_normal_inward_execution.json` 表明实际 TCP 到达 `(0.300, -0.220, 0.750) m`，位置误差约 `0.32 mm`。尝试绕**TCP 局部 Z 轴**旋转 `180°`，保留 TCP `-Z` 进给方向并反转垂直于该轴的手掌朝向，得到测试四元数 `xyzw=[0.4982696985, -0.4928789361, 0.5180042809, 0.4903766173]`。原位置对此姿态 IK 无解；测试点 `(0.260, -0.180, 0.750) m` 有 1 解，FK 位置误差约 `0.36 mm`、旋转误差约 `0.021°`。只读结果见 `outputs/right_palm_inward_flip_preview.json`、`outputs/right_palm_inward_flip_ik_default.json`、`outputs/right_palm_inward_flip_far_fk.json`。掌心是否真正朝内需现场观察，未把 `180°` 写入已验证偏移配置；本轮未发送运动服务。

之后的掌心翻转执行记录见 `outputs/right_palm_inward_flip_execution.json`，实际 TCP 位于约 `(0.2591, -0.1798, 0.7501) m`，姿态误差约 `0.072°`。用户要求在此位置让 **TCP `-Z` 向基座 `+X` 再偏约 40°**，计算方式为在上次四元数左侧乘基座 `Rz(-40°)`，不是绕 TCP 自身轴转。新测试四元数 `xyzw=[0.2996458345, -0.6335729729, 0.3190461194, 0.6379711871]`，对应 TCP `-Z=[+0.617201, +0.786609, -0.017595]`；目标位置仍为 `(0.260, -0.180, 0.750) m`。当前右臂默认 IK 为 1 解，FK 位置误差约 `0.32 mm`、旋转误差约 `0.022°`。预备请求和投影图见 `outputs/right_palm_inward_tilt_x40_preview.json`、`outputs/right_palm_inward_tilt_x40_visual.png`。运动入口需显式传入 `--base-z-yaw-deg=-40`；未传时 40° 偏角会被方向检查拒绝。本轮只读验证，未发送运动服务。

**2026-11-26 实际观察结果：** 用户运行了上段 `-40°` 测试，`outputs/right_palm_inward_tilt_x40_execution.json` 中 `MoveJByPose` 返回成功，运动后 TCP 位置误差约 `0.34 mm`、姿态误差约 `0.031°`。用户认为朝向“差不多”，决定 **2026-11-27** 再尝试抓取。此反馈只确认观察朝向接近需求；手指角度、接触点、进给路径和真正夹持尚未验证。抓取配置只保存上述相对旋转偏移，历史绝对位姿仅保留在执行日志中。

## 2026-11-27 whole_body 只读试算

用户在取视频流前把脖子设置为 `[0, 0.34] rad`；本次采图 TF 中 `NECK→HEAD` 的俯仰也约为 `0.34 rad`，实时关节状态中的 `Neck_Y` 为 `0.3400 rad`。因此本次盒子基座坐标使用包含颈部姿态的 `T_base_head @ T_head_camera @ T_camera_box`。相机图像与动态 TF 相差约 3.2 秒，计算前提是这段时间里脖子和机器人底座没有再运动。

输入见 `input/grasp_2026_11_27_final`，FoundationPose 输出和轮廓叠图见 `outputs/grasp_2026_11_27_final_pose.json` 与 `outputs/grasp_2026_11_27_final_quality/grasp_2026_11_27_final_pose_overlay.png`。轮廓 IoU 为 0.953，深度中位绝对误差约 2.68 mm。盒子中心基座坐标约 `[0.67235, -0.01547, 0.57391] m`，小面朝下，抓两片大面。右端比左端近约 15.3 mm，选右臂。把昨天的局部 Z 轴 `180°` 和基座 Z 轴 `-40°` 相对偏移用于今日视觉朝向，TCP `-Z` 方向约 `[0.8121, 0.5835, -0.0042]`。

`grasp/prepare_trial.py` 只写试验位姿；本次曾用 `grasp/check_whole_body.py` 和 `grasp/ros_compat_v2` 对 `/zj_humanoid/upperlimb/IK/whole_body`、`/zj_humanoid/upperlimb/FK/whole_body` 做一次只读试算。`MoveJByPose/whole_body` 的消息 MD5 已核对，但本次没有调用运动服务。用户决定后续直接控制真机靠近，不再运行 IK/FK 或继续扫描观察点。

按之前的 `X−0.1、Y−0.1、Z+0.2 m` 观察偏移，试验点为 `[0.57235, -0.11547, 0.77391] m`，IK/FK 有解，但右臂 `Chest_Z_R` 距上限只有约 0.012 rad。只读扫描后选 `[0.500, -0.200, 0.774] m` 作为余量更大的**观察点**，其最小右臂关节余量约 0.415 rad，FK 位置误差约 0.37 mm。该观察点相对当前盒子中心的偏移为约 `[-0.17235, -0.18453, +0.20009] m`；它不是固定盒型偏移，也不是抓取接触点。精确结果见 `outputs/grasp_2026_11_27_final_observation.json` 和 `outputs/grasp_2026_11_27_whole_body_scan_b.json`。手指角度、接触点与运动路径仍需现场调试，机械臂运动由用户自行控制。

用户手动执行当前右臂观察位姿时运行以下命令。`manual_whole_body.py` 读取保存的位姿，向 `/zj_humanoid/upperlimb/movej_by_pose/whole_body` 发送一次同步运动请求；它不调用 IK/FK。只有显式 `--execute` 才会发送运动请求。单臂规则记录在 `config/boxes.yaml`：右臂 `arm_type=10`（右臂 2 + 腰 8），左臂 `arm_type=9`（左臂 1 + 腰 8），目标放在 `pose[0]`。这个历史观察位姿脚本只处理单臂请求；上面的侧抓预抓脚本另行传入两只手的目标并使用 `arm_type=11`。不可传入包含脖子的 `15`：2026-11-27 第三步 `[0.550, -0.150, 0.654] m` 用 `15` 时服务返回 `movej_by_pose failed, neck cartesian planning is not supported`。此前同一目标用 `2`（仅右臂）返回 `movej_by_pose failed`；这不能证明右臂加腰的 `10` 会失败。

```bash
docker run --rm --network host --user "$(id -u):$(id -g)" \
  -e ROS_MASTER_URI="${ROS_MASTER_URI:-http://192.168.217.1:11311}" \
  -v "$PWD/outputs:/work/outputs" \
  box-grasp:amd64 bash -lc \
  '. /opt/ros/noetic/setup.bash && . /opt/mpc_ws/setup.bash && python3 /opt/box_grasp/manual_whole_body.py --request /work/outputs/grasp_2026_11_27_final_observation.json --execute --output /work/outputs/grasp_2026_11_27_first_move.json'
```

后续想调整 TCP 位置，在 `python3 ...` 后追加 `--offset-base DX DY DZ`，三个数是**相对保存的盒子中心**的目标偏移，单位米；也可以用 `--xyz X Y Z` 指定基座系绝对目标位置。两者不能同时使用。脚本保留同一四元数，速度与加速度默认各为 `0.05`，可通过 `--v`、`--acc` 修改。每次用新的 `--output` 文件保存实际服务结果。

本次右臂手动试验最终目标见 `outputs/grasp_2026_11_27_step_07_right10.json`，随后读取的实际 TCP 相对该帧盒子中心偏移为约 `[-0.073193, -0.133233, +0.010603] m`（基座 XYZ）。已记录在 `config/boxes.yaml` 的 `faces.small.right.trial_observations`。用户当时反馈“当前盒子太矮，不适合侧抓”，故该偏移仅为试验记录，不是已验证的接触偏移。当前统一高度阈值规则以 `grasp_geometry` 为准；这条历史试验记录不改变规则。

该现场反馈与现行规则一致：旧盒子小面朝下时模型竖直高度约 85 mm，**低于 140 mm，应顶抓**。当时记录的侧抓偏移保留为历史试验，不能用于现行抓取模式。
