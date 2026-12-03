# 盒子实例分割与 6D 位姿：FoundationPose 推理镜像

**项目当前进度、已验证范围与下一步：**[PROJECT_STATUS.md](PROJECT_STATUS.md)。现有盒子尺寸见 [config/box_sizes.yaml](config/box_sizes.yaml)。

## 当前方向（更新至 2026-12-03）

**方案 B「深度前景 + SAM2 实例分割 + FoundationPose」已接为视觉镜像默认入口。** 免包装参考图 YOLOE 在多盒堆叠实景中出现整叠掩码和单面碎片，已暂停继续调试；待用户训练好 YOLO 后再评估接入。普通 YOLOv8 对照脚本、权重和输出已清理。

`app/ros_sam2.py` 同步读取 ROS RGB-D，优先从当前帧可见桌面拟合平面并生成深度前景，再复用 `app/depth_segment.py --auto-target` 的 SAM2 单盒候选、前排排序和 FoundationPose 校验。镜像已重建；保存的并排帧选出单盒、堆叠帧选出顶盒。用户已确认 **2026-11-30 当前相机前排绿白盒是 85×37×62 mm**：误用 60×25×140 mm 模型的一组六帧 0 帧通过，改用正确模型的一组六帧 5 帧通过，最终镜像经 Compose 处理的三帧全部通过视觉校验。通过的位姿可在短时间静止场景下逐帧用新 RGB-D 重新验证；复用时标记 `validated_previous_pose`。前排都失败时不跳到后排，并保存 `diagnostic_pose_overlay.png` 供查看。旧的 `scripts/run_visual_grasp_once.sh` 和 `app/ros_infer.py` 仍是 YOLOE 历史抓取测试入口，不是视觉默认入口。

**当前抓取模式不再用精确深度测高。** 小面朝下时，仅按 CAD 竖直尺寸是否达到 140 mm 判断侧抓或顶抓；任何顶抓姿态的 CAD 高度须 ≥40 mm，低于 40 mm 时视觉仍输出 6D 位姿，但当前顶抓动作跳过，留给后续独立抓取策略。完整判定见[抓取准入规则](docs/graspability_rules.md)。原来的“实测 ≥135 mm”和跨帧测高门控已从主流程移除。深度仍用于桌面前景、堆叠分层与 FoundationPose 的位姿质量检查。旧实测曾把 62 mm 模型测成 68–71 mm，显示其不适合作为当前抓取模式阈值。选盒分排沿桌面前后方向比较，暂定同排容差 20 mm；它不是盒高容差，也未经过实物排距标定。

堆叠顶盒的自动分割使用相对承载平面的高度**分层和排序**，无需精确测出该盒自身高度。保存帧和最新在线单帧都选出独立顶盒掩码并通过视觉位姿检查；最新图见 [`pose_crop.png`](outputs/live_sam2/frame_1796017489_839439/pose_crop.png)。在线结果识别到下方堆叠盒，按 85×37×62 mm CAD 判为顶抓；不含实测盒高。是否有足够抓取空间、灵巧手姿态和接触位置仍需单独验证。

本项目使用 [NVlabs/FoundationPose](https://github.com/NVlabs/FoundationPose) 源码制作自定义镜像，面向 CAD 模型推理。没有使用其官方镜像；省去训练数据和 BundleSDF/Kaolin 构建。镜像带有第一个 85 × 37 × 62 mm 盒子的米制 OBJ；后续模型从项目 `models/` 挂载。默认启动入口是 ROS1 SAM2 视觉节点，默认只保存图像和位姿文件，不发布结果话题。

**项目分为视觉和抓取两个独立镜像。** 视觉镜像 `box-foundationpose:cuda128` 负责分割与 6D 位姿，不包含机械臂控制；抓取镜像以 `/home/hmit/naviai_control` 的控制器镜像为基础，通过 ROS 服务控制机械臂。抓取面与 TCP 朝向计算目前仍在 [`experiments/grasp/`](experiments/grasp/) 验证，观察位姿服务客户端放在 [`grasp/`](grasp/README.md)。`app/target_policy.py` 只做视觉候选选择与邻近情况报告。

每种盒子的尺寸、三种朝下面、左右手 8 臂关节和 6 手关节的示教值，统一保存在抓取侧的 [`grasp/config/boxes.yaml`](grasp/config/boxes.yaml)。未示教的值保持空值，避免误用。

模型统一按**长 × 宽 × 高**命名和建模，CAD/OBJ 轴为 `X=长、Y=宽、Z=高`，原点在盒子中心；大、中、小面按实际面积排序。新增的 [60 × 25 × 140 mm 模型](models/box_060x025x140/README.md)包含 FreeCAD、STEP 和 FoundationPose 米制 OBJ。可用 `BOX_LENGTH_MM=60 BOX_WIDTH_MM=25 BOX_HEIGHT_MM=140 freecadcmd generate_box.py` 生成同尺寸文件。所有盒型共用小面朝下规则：模型在当前姿态的竖直高度 **≥140 mm（含 140 mm）** 才侧抓两个大面；不足 140 mm 则从上方抓大面。新模型的灵巧手接触点和 TCP 姿态偏移仍待标定。

## 构建

```bash
docker build --pull=false --network host -t box-foundationpose:cuda128 .
```

## 当前视觉测试

机器人 ROS 和相机已连接时，运行一次三帧只读扫描：

```bash
bash scripts/run_visual_sam2_once.sh box_085x037x062
```

60×25×140 mm 盒的侧抓预抓测试已接入 SAM2 主流程。操作员运行下列一条命令，会重新采集 RGB-D 和同步头部 TF、自动选手、生成双臂预抓位姿，并在通过新鲜度与待机手检查后调用一次 `whole_body` 运动服务；不带 `--execute` 时只保存预览：

只测盒子水平摆放角度时运行下面的命令。它采集 RGB-D 和同步头部 TF，从最多两帧中选最后一帧通过校验的位姿，经 SAM2 与 FoundationPose 求位姿，不调用任何机械臂或灵巧手运动服务：

```bash
bash scripts/measure_box_angle_once.sh box_060x025x140
```

终端打印 `box_horizontal_yaw_deg`。该角度在 `zj_humanoid/BASE` 坐标系中计算：盒子左右两端同样靠前为 `0°`，**右端更靠近机器人为正**（约斜 45° 时约 `+45°`），左端更靠近为负。它是盒子左右轴线在水平面的角度，不是 TCP 朝向。每次侧抓拍摄都会把角度保存在本次的 `scan.json` 和 `side_selection.json`，并追加到 [`outputs/box_angle_history.csv`](outputs/box_angle_history.csv)；后续可将抓取偏移量、手势与此角度对照。若视觉校验未通过，本次不会写入角度记录。

```bash
SIDE_TIE_ARM=right bash scripts/run_side_pregrasp_sam2_once.sh box_060x025x140 --execute
```

若已完成上面的预抓且相机不能再观察盒子，2026-11-30 的固定基座位姿试验可由操作员运行 `bash scripts/run_saved_side_grasp_sequence.sh`：它不重新采集视觉，右手依次到同一 X/Y 的预抓点和抓取试验点；左手每次保持调用时的当前 TCP，`arm_type=11`。此命令只适用于盒子和机器人底座未移动的情况。

从拍摄开始执行当前 60×25×140 mm 盒的完整侧抓试验：`bash scripts/run_side_grasp_full_once.sh box_060x025x140`。它完成 SAM2 分割、FoundationPose 位姿与校验、相机到基座变换，再依次调用初始手势、右手预抓、抓取试验点、拇指第二关节手势、最终接触手势和基座 `Z+0.2 m` 提起。三个手势是三次独立的右手 `rosservice call`，无固定等待；每次服务返回后才进入下一步。手臂运动使用同一次视觉结果；任何一步失败，后续步骤停止。也可用 `scripts/apply_25mm_right_hand.sh` 的 `initial`、`thumb`、`contact` 参数单独调用手部阶段。

统一的左右手自动选择完整入口为 `bash scripts/run_side_grasp_auto_once.sh --execute`。它只拍摄一次，沿用“盒子哪一端更靠近机器人就选对应手”的规则；左右端前后差在 5 mm 内时默认选右手，可用 `SIDE_TIE_ARM=left` 改变平局偏好。选手和预抓目标校验通过后，脚本依次执行所选手的初始手势、双臂预抓、抓取、拇指阶段、接触阶段和提起，另一只手保持安全待机/当前 TCP；`arm_type=11`。当前入口只允许 `box_060x025x140` 的小面朝下侧抓，手势来自 25 mm 厚度的试验值。它自动调用运动服务，须由操作员显式运行。

截至 2026-12-01，操作员确认本盒型的**左右手侧抓初步调试完成**；当前参数、试验记录及后续可能更换运动服务的备注见[阶段存档](grasp/records/2026-12-01_side_grasp_preliminary.md)。

已增加 [SDK 顶抓首版](docs/top_grasp_trial.md)：对 `60×25×140 mm` 盒的中面朝下、25 mm 夹持厚度提供只读规划、仅预抓和带显式试验标记的完整序列。操作员已报告完整试抓成功两次；其他盒姿态、尺寸和掌心姿态仍需分别验证。

已增加 [MPC 顶抓首版](docs/mpc_top_grasp_flow.md)：沿用同一视觉顶抓计划和试验参数，转换到 WA2 MPC `base`，支持只读预览、仅预抓与完整试验。MPC 模式在流程外开启；当前尚未真机验证。

新增独立的 [MPC 全流程试验](docs/mpc_side_grasp_flow.md)：操作员先按[调用指令](docs/调用指令.md)在流程外手动开启 MPC，再运行 `bash scripts/run_side_grasp_mpc_once.sh --execute`。脚本使用 MPC 颈部服务调整拍摄角度，再拍摄；双臂当前位姿和 WA2 23 维关节状态均读 MPC 话题，三段手臂轨迹调用 `/wa/points_seq_tracking_with_joints`。已保存本次机器人初始姿态；尚未发送真实轨迹验证。

完整侧抓脚本在移动到抓取点后打印并保存 `outputs/本次运行目录/trial_geometry.json`：包含本次盒子角度、预抓和抓取点相对视觉盒中心的基座 XYZ 偏移（米），以及运动后实际 TCP 相对盒中心的偏移和到指令点的误差。`grasp_target_offset_box_horizontal_m` 另将同一偏移投影到盒子水平前方、右方和竖直上方，方便比较不同摆放角度。右手计算基准为已试抓画面的盒角 `−0.6226°`；左手取其镜像基准 `+0.6226°` 与 Y 反号的偏移，再按用户反馈为左手单独加基座 `X +0.01 m、Y +0.01 m、Z +0.01 m` 的试验修正。左手 XY 偏移与修正一起随本帧盒角旋转，Z 保持竖直。基准角仅用于计算，无须把盒子摆到该角度。左手朝向继续使用原有的 `+40°` 试验算法，右手位置算法不变。新修正待真机复核。

右手完整试验已得到用户“大概可以”的反馈。左手侧抓可先用 `bash scripts/run_left_side_pregrasp_once.sh` 生成只读预览；预抓运动由操作员在命令末尾加 `--execute` 触发。左手从拍摄到预抓、抓取试验点、三段手势及提起的独立入口为 `bash scripts/run_left_side_grasp_full_once.sh --execute`。左手朝向来自右手成功试验镜像；左右手的 25 mm 初始和拇指手势保持原值，两手最终接触手势均按用户反馈改为 `[0.32,1.2,0.47,0.50,0.50,0.46] rad`，仍待现场验证。右手旧接触手势保留在配置中作历史记录。

左手默认使用右手偏移的镜像计算，原 `--flat-compare` 选项保留为兼容别名，不再限制盒角为 `±5°`；若视觉规则选中右手，左手试抓脚本仍会在运动前停止。可先用 `bash scripts/run_left_side_pregrasp_once.sh` 查看只读预览，再由操作员运行 `bash scripts/run_left_side_grasp_full_once.sh --execute` 完整试抓。

左右手当前这一盒型的侧抓已初步调试；其他盒型、其他朝下面和不同夹持厚度仍需分别标定，现有数据还不足以推断通用的 TCP 偏移或手指关节规律。

早期左手试验中，手相对盒子向远离机器人方向偏约 `1–2 cm`；抓取点 TCP 均在指令位置 `1 mm` 内。之后试过左手 `+50°`，用户确认朝向错误，已恢复 `+40°`。后续位置与手势修正以及初步调试结论见上述阶段存档。

结果在 `outputs/sam2_.../frame_*/`：通过位姿校验时有 `selected/mask_00.png`、`pose_overlay.png`、`pose_crop.png`、`summary.json`、`grasp/grasp_plan.json`；前排位姿未通过时有拒绝原因和 `diagnostic_pose_overlay.png`，**诊断图不得用于抓取**。须传当前盒型对应的 CAD ID。默认从当前帧拟合桌面/货架平面，无需旧空桌照片；若平面不可见，可在固定机位清空目标区域后运行 `bash scripts/capture_background.sh`，再以 `BOX_BACKGROUND_REL=input/background/depth.png` 指定新背景。`BOX_FOREGROUND_ROI` 和 `BOX_SUPPORT_ROI` 可分别限定工作区与承载平面区域。该入口不会调用机械臂运动服务，也不会默认发布 ROS 位姿。

`docker compose up` 使用同一 SAM2 入口，默认处理三帧后退出。当前主机未配置 NVIDIA Container Toolkit，Compose 已直接挂载本机 GPU 设备和驱动库；换驱动版本时可设置 `BOX_LIBCUDA_PATH` 与 `BOX_PTX_PATH`。Compose 要求显式设置与当前实物匹配的 `BOX_ID`。需要相机坐标系视觉位姿话题时显式加 `--publish-pose`；该选项不发送任何运动命令。

默认使用精简构建路径：以 Python 3.11 基础镜像为起点，CUDA 12.8 编译包从 NVIDIA 中国站获取，Debian 和 PyPI 使用中科大镜像，PyTorch cu128 使用南京大学镜像。PyTorch3D、nvdiffrast 与 FoundationPose 源码已放入 `third_party/`，构建时无需访问 GitHub。首次构建仍需下载较大的 PyTorch 轮子并编译三个扩展。

## 权重

为保持镜像较小，权重放在宿主机 `weights/`，运行时挂载。请从 [FoundationPose 官方权重文件夹](https://drive.google.com/drive/folders/1DFezOAD0oD1BblsXVxqDsl8fj0qzB82i?usp=sharing) 取得以下四个文件：

国内网络可运行 `python3 download_weights.py`，脚本从 [HF-Mirror](https://hf-mirror.net/) 上的[社区备份](https://huggingface.co/gpue/foundationpose-weights)并行下载相同名称的两个推理权重和配置文件，支持断点续传；若需要严格使用官方发布文件，请从上面的官方链接下载并自行核对。

```
weights/2023-10-28-18-33-37/{config.yml,model_best.pth}  # refiner
weights/2024-01-11-20-02-45/{config.yml,model_best.pth}  # scorer
```

## 检查

先确认 `docker info --format '{{range $k,$v := .Runtimes}}{{$k}} {{end}}'` 中包含 `nvidia`。当前主机尚未配置该运行时，`docker run --gpus all` 会报 `no known GPU vendor found`。在 Ubuntu 24.04 宿主机上，使用 [NVIDIA 中国软件源](https://developer.download.nvidia.cn/compute/cuda/repos/ubuntu2404/x86_64/)安装 [NVIDIA Container Toolkit](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html)：

```bash
wget -O /tmp/cuda-keyring_1.1-1_all.deb \
  https://developer.download.nvidia.cn/compute/cuda/repos/ubuntu2404/x86_64/cuda-keyring_1.1-1_all.deb
sudo dpkg -i /tmp/cuda-keyring_1.1-1_all.deb
sudo sed -i 's@developer.download.nvidia.com@developer.download.nvidia.cn@' \
  /etc/apt/sources.list.d/cuda-ubuntu2404-x86_64.list
sudo apt-get update
sudo apt-get install -y nvidia-container-toolkit
sudo nvidia-ctk runtime configure --runtime=docker
sudo systemctl restart docker
```

之后检查镜像内的依赖、权重、模型和 GPU：

```bash
docker run --rm --gpus all -v "$PWD/weights:/opt/foundationpose/weights:ro" \
  --entrypoint python3 box-foundationpose:cuda128 /opt/app/check.py
```

当前 RTX 5060 开发机的 Docker 尚未安装 NVIDIA Container Toolkit。Demo 阶段可使用 [`scripts/run_demo.sh`](scripts/run_demo.sh)，它自动把宿主机的 GPU 设备和驱动库挂入容器，不修改系统配置：

```bash
bash scripts/run_demo.sh --capture-only
BOX_ID=box_085x037x062 bash scripts/run_demo.sh --max-frames 3
```

历史单盒抓取偏移量脚本仍使用 YOLOE，保留供复查；当前多盒视觉测试请使用上面的 SAM2 脚本：

现有盒型尺寸集中列在 [`config/box_sizes.yaml`](config/box_sizes.yaml)：85×37×62 mm 和 60×25×140 mm。运行时抓取配置在 [`grasp/config/boxes.yaml`](grasp/config/boxes.yaml)，两处尺寸有一致性测试。顶抓姿态的 CAD 竖直高度低于 40 mm 时，视觉仍输出 6D 位姿，但当前 SDK/MPC 顶抓流程不执行；这类姿态后续使用独立抓取策略。

```bash
bash scripts/run_visual_grasp_once.sh box_060x025x140
```

它从 ROS 采一帧同步 RGB-D，用当前盒型的 OBJ 完成 YOLOE 分割、FoundationPose、CAD/深度质量检查，并从当前深度估计承载平面法向后按 CAD 判断抓取模式；同时采样与图像时间最接近的头部 TF，换算盒子基座坐标。仅在侧抓模式下才比较左右手。每次运行写入独立的 `outputs/live_box_.../` 目录，包含 `pose_overlay.png`、`grasp_plan.json`、`orientation.json` 和汇总 `scan.json`；侧抓才有 `side_selection.json`。测试入口设置 `--analysis-only`，不发布 ROS 位姿，也不调用机械臂运动服务。新盒型必须传对应的盒型 ID；多盒时可用 `BOX_TARGET_X=像素X BOX_TARGET_Y=像素Y` 指定要测的实例。该暂停路线尚未接入多盒自动排序；不指定目标点时使用 YOLOE 的第一个实例。

侧抓预抓点可先用一键命令**只读预览**，再由操作员显式执行：

```bash
bash scripts/run_side_pregrasp_once.sh box_060x025x140
bash scripts/run_side_pregrasp_once.sh box_060x025x140 --execute
```

盒子左右两端的前后差小于 5 mm 时，自动选手会停在平局；当前右手已有测试朝向，可在上述命令前加 `SIDE_TIE_ARM=right`，只在平局时选右手。视觉差超过阈值时仍按较近一端选手。

两条命令各自重新采一帧。右手目标相对盒子中心为基座 `[-0.1,-0.2,+0.15] m`，左手为 `[-0.1,+0.2,+0.15] m`；结果保存在独立的 `outputs/side_pregrasp_.../`。侧抓测试统一使用 `arm_type=11`，`pose[0]` 是左手目标、`pose[1]` 是右手目标；未选中的手以 `grasp/config/boxes.yaml` 中记录的起始 TCP 为目标。发送运动请求前，程序检查未选中手当前 TCP 与记录值的偏差，超过位置 3 cm 或朝向 10° 就拒绝执行；选中手允许后续逐步调位置。`--execute` 仅由操作员使用。右手初始朝向沿用旧盒子侧抓的局部 Z 轴 `180°` 与基座 Z 轴 `−40°` **试验偏移**，并未验证适用于新盒子；左手没有示教朝向时会拒绝运动。偏移可用 `--offset-base DX DY DZ`、`--right-local-roll-deg` 和 `--right-base-yaw-deg` 在后续试验中调整。

历史脚本使用 `models/segmentation.json` 的 YOLOE 原始掩码；当前视觉主流程使用 `models/sam2.json`。生产部署需要与目标机器相匹配的 GPU 容器配置。

## 盒子实例分割

以下是暂停的方案 A 历史结果。其 [YOLOE 免提示实例分割](https://docs.ultralytics.com/models/yoloe/)权重 `yoloe-11s-seg-pf.pt` 不需要包装参考图或示例框，但在当前多盒场景不稳定；视觉默认路线已改用深度前景和 SAM2。

下列历史 `ros_infer.py` 参数命令需显式设 `BOX_APP=/opt/app/ros_infer.py`；当前视觉测试请用文首的 SAM2 脚本。

当前两盒相机帧的[清晰分割结果](outputs/yoloe_pf_two_boxes_20261127/two_boxes_only.png)：左侧竖盒与右侧绿白盒分别得到掩码，置信度约 `0.81`、`0.66`。完整 ROI 仍有 7 个候选，包含非盒物体和覆盖两盒的大掩码；单帧分割成功不代表自动过滤已完善。

当前多盒堆叠帧的[完整候选图](outputs/yoloe_pf_multi_boxes_kept_20261127/preview.png)显示独立盒与整叠大掩码并存。去重逻辑已改为保留被大掩码包含的小候选；当前 ROI 有 16 个候选，**候选数不是盒子数**。运行时不预设盒子数量，后续仍需用深度和 CAD 检验候选并拆分紧邻堆叠。
左侧独立白盒经手动图像点选择后，[FoundationPose 轮廓](outputs/yoloe_pf_multi_boxes_kept_20261127/quality/isolated_box_pose_overlay.png)与掩码 IoU `0.960`，掩码覆盖率 `0.979`，深度中位绝对误差 `3.05 mm`。默认自动候选仍可能是整叠大掩码，不能直接当作可抓取单盒。
右侧堆叠的最上盒也已单独验证：[顶盒 CAD 投影放大图](outputs/yoloe_pf_multi_boxes_kept_20261127/top_box_quality_085x037x062/top_box_pose_crop.png)对应 `85×37×62 mm` 模型，IoU `0.946`、深度误差 `2.91 mm`。这次明确指定了顶盒候选掩码，下层盒子没有求位姿。堆叠自动选择仍待接入；抓取从上方靠近。

此前的 YOLOE 候选加 SAM2 测试：十盒画面输出 10 个独立掩码；调整桌面 ROI 和阈值后，新堆叠画面输出 6 个独立掩码。三个并排的绿色白色盒子画面（`input/camera_check_2026_11_26/`）只自动检出 1 个；但抓取任务当前只需选出 1 个候选。对这张图直接使用 YOLOE 原始掩码加深度差，已自动选中右侧盒子并完成 FoundationPose 推理，见下节。分割不等于盒子品类识别；目标品类和匹配的 CAD 模型仍需由检测器或业务逻辑确定。

查看当前十盒画面的 YOLOE 原始掩码：

```bash
BOX_APP=/opt/app/segment.py bash scripts/run_demo.sh \
  --rgb /work/input/camera_retest_2026_11_26/rgb.png \
  --direct-yoloe \
  --output-dir /work/outputs/segmentation_retest_yoloe_direct
```

外部检测器给出框时，重复 `--bbox x0,y0,x1,y1` 可一次分割多个盒子。例如另一帧中三个相邻盒子：

```bash
BOX_APP=/opt/app/segment.py bash scripts/run_demo.sh \
  --rgb /work/input/camera_check_2026_11_26/rgb.png \
  --bbox 666,576,728,657 --bbox 728,573,786,655 --bbox 787,572,849,653 \
  --output-dir /work/outputs/sam_three_boxes
```

输出目录包含 `preview.png`、`instances.json` 和每个实例的 `mask_XX.png`。检测框使用原图 1280×720 像素坐标。Python 中可调用 `BoxSegmenter(...).segment_bboxes(rgb_bgr, bboxes)`，直接接收 YOLO 的 `xyxy` 框。`models/segmentation.json` 中的 `roi` 仅用于自动候选检测；显式 `--bbox` 不受它限制。更换相机或桌面位置时，根据工作区调整 ROI。

当前权重可从国内镜像重新取得：

```bash
wget -O models/yoloe-11s-seg-pf.pt https://github.com/ultralytics/assets/releases/download/v8.3.0/yoloe-11s-seg-pf.pt
wget -O models/sam2.1_t.pt https://hf-mirror.net/spaces/ArctionO/sam2-mask-replacement/resolve/main/sam2.1_t.pt
sha256sum models/yoloe-11s-seg-pf.pt models/sam2.1_t.pt
```

这两个文件的 SHA-256 应分别为 `292bdf157a9ec7315f34b567cb93467c5043cd1889a1cc18abbfdeb88d7a948d` 和 `3c1e81ca9b037dd39d70a014ddb9a813d6c4c4e12555420db7eaff31689bd4e3`。曾尝试的第三方 `yoloe-11s-seg-pf.pt` 与当前镜像不兼容；请使用以上官方文件。

## 方案 A：YOLOE 原始掩码 + 深度差 + FoundationPose

方案 A 和下面的方案 B 均曾在保存的 RGB-D 帧上完成**单命令离线选盒到 6D 位姿**。当前实时方案 B 状态见文首；这些历史“打通”结果不包含位姿真值验证或机械臂实抓。详细记录见 [`docs/segmentation_and_pose_test.md`](docs/segmentation_and_pose_test.md)。

此入口只需找到一个盒子，不调用 SAM2。YOLOE 直接输出实例掩码；深度背景差检查候选是否属于新出现的前景；从符合条件的候选中选择一个，使用对应 CAD 求 6D 位姿：

```bash
BOX_APP=/opt/app/yoloe_depth.py bash scripts/run_demo.sh \
  --rgb /work/input/camera_check_2026_11_26/rgb.png \
  --depth /work/input/camera_check_2026_11_26/depth.png \
  --background-depth /work/input/ros_capture_test/depth.png \
  --intrinsics /work/input/camera_check_2026_11_26/K.json \
  --roi 640,550,860,680 \
  --mesh /opt/models/box_085x037x062_meters.obj \
  --output-dir /work/outputs/yoloe_policy_row_visual
```

方案 A 现在按抓取任务选**一个**盒子：先在空场景深度中拟合工作区画面中部的承载平面；用 YOLOE 免提示分割生成候选，不需要包装参考图，也不调用 SAM2。接着只保留该平面上的候选，把相连的竖直堆叠视为一组，只让最上盒参与排序。堆外独立盒明显更近时优先选它；同一行不强制选水平中间，距离相近时优先紧邻盒更少的候选。候选的 FoundationPose 位姿若未通过掩码覆盖率和深度误差检查，会继续尝试下一个候选。旧的同帧视觉提示补候选只适用于显式选择 `visual_prompt` 模式的权重。

同时保存 `pose.json`（相机坐标系 4×4 位姿）、`pose_overlay.png`（原图叠加 CAD 线框及 XYZ 轴）、`pose_crop.png`（盒子放大图）和 `summary.json`（选择顺序、邻盒、检查结果）。每个尝试过的候选还有 `candidate_pose_XX.json`、`candidate_pose_XX_overlay.png`、`candidate_pose_XX_crop.png`，包括被拒绝的位姿。三盒离线帧的最新结果在 `outputs/yoloe_policy_row_visual/`：首轮只检出右盒，同帧提示找回另外两盒；左盒位姿检查失败后改选右盒，检测到它左侧紧邻中间盒。堆叠画面的结果在 `outputs/yoloe_policy_stack_checked/`，选中最上面的盒子。

`summary.json` 还分别列出 YOLOE 检出的邻盒，以及目标四个**图像方向**附近的新增深度占用；后者可提示漏检或未分开的物体，不能单凭空列表认定机械手有足够空间。当前无同步 TF 时，近远使用相机距离作代理；若提供与 RGB 帧时间差不超过 0.5 秒的 `--base-head-tf`，程序会结合 `/work/config/cam2head.json` 改用机器人基座平面距离。不同货架层可显式设置 `--support-roi`；相机或场景变化后需重采空场景深度。当前覆盖率 0.85、深度误差 15 mm 是离线筛选的暂定阈值，尚未标定抓取精度或检查手部碰撞。

## 方案 B：深度前景优先的离线测试

固定相机和桌面/货架时，可以先拍一张无目标盒子的深度图。`app/depth_segment.py` 用前后两帧的深度差提取新增物体，与包装图案无关，再把分离的前景输出为独立掩码。单盒离线测试：

```bash
BOX_APP=/opt/app/depth_segment.py bash scripts/run_demo.sh \
  --rgb /work/input/current_box/rgb.png \
  --depth /work/input/current_box/depth.png \
  --background-depth /work/input/ros_capture_test/depth.png \
  --roi 650,520,800,660 --output-dir /work/outputs/depth_single_box
```

紧挨的盒子通常会合成一块深度前景。此时可在目标盒子上给一个像素点，由 SAM2 从合并区域里提取该实例；例如已保存的三盒画面中间盒：

```bash
BOX_APP=/opt/app/depth_segment.py bash scripts/run_demo.sh \
  --rgb /work/input/camera_check_2026_11_26/rgb.png \
  --depth /work/input/camera_check_2026_11_26/depth.png \
  --background-depth /work/input/ros_capture_test/depth.png \
  --roi 640,550,860,680 --target-x 756 --target-y 614 \
  --output-dir /work/outputs/depth_three_middle
```

如果当前只需找到**一个可抓取候选**，使用 `--auto-target`：程序在深度前景里生成多个内点；若场景有明显高于承载平面的区域，会优先在高处生成提示点。SAM2 从这些点产生多个候选，随后复用方案 A 的承载平面、堆叠、距离、紧邻和位姿质量排序；仍只输出最终的一个盒子。并排三盒的保存画面示例：

```bash
BOX_APP=/opt/app/depth_segment.py bash scripts/run_demo.sh \
  --rgb /work/input/camera_check_2026_11_26/rgb.png \
  --depth /work/input/camera_check_2026_11_26/depth.png \
  --background-depth /work/input/ros_capture_test/depth.png \
  --roi 640,550,860,680 --auto-target --estimate-pose \
  --intrinsics /work/input/camera_check_2026_11_26/K.json \
  --mesh /opt/models/box_085x037x062_meters.obj \
  --output-dir /work/outputs/depth_policy_multi_row
```

这条命令依次完成深度前景、多点 SAM2 候选、排序、FoundationPose 位姿检查和失败后换候选，输出 `candidates/`、`selected/mask_00.png`、`pose.json`、`pose_overlay.png`、`pose_crop.png` 和 `summary.json`。同一三盒帧选中右盒，结果保存在 `outputs/depth_policy_multi_row/`。堆叠帧用相同命令把输入换成 `input/live_next_2026_11_26/`、ROI 换成 `550,380,1100,700`，结果在 `outputs/depth_policy_multi_stack_fixed/`：选中最上盒，深度中位绝对差约 3.52 mm，可查看 `pose_crop.png`。这些是**离线候选位姿**；还不能据此自动放行机械臂抓取。

结果包括 `foreground.png`（所有新增物体）、`preview.png` 和各连通块 `mask_XX.png`；选择目标时还会输出 `selected/mask_00.png` 和 `selected/preview.png`。当前工具是**离线测试入口**，不向 ROS 发布位姿。三盒测试的深度前景仍是一个连通块，SAM2 点提示在这帧取出了一个单盒；仅靠背景差不能保证自动拆分贴在一起的盒子。相机移动或桌面/货架摆设改变后，旧背景深度帧也需重采或进行几何配准。

当前固定机位也可用“无盒子”深度帧做桌面 Demo，无需 YOLO：

```bash
bash scripts/run_demo.sh \
  --background-depth /work/input/ros_capture_test/depth.png \
  --foreground-roi 560,520,875,700 \
  --max-frames 1
```

上述背景帧是在目标盒子放入前采集的；ROI 是当前桌面前方白纸的像素范围。节点在该范围内寻找相对背景抬高至少 12 mm 的最大连通区域，向 `/box_tcp/candidate_present` 发布 `std_msgs/Bool`，找到候选后运行 FoundationPose 并向 `/box_tcp/pose` 发布 6D 位姿。省略 `--max-frames 1` 可持续处理。换相机位置、桌面布局或目标区域后，需要重新采集无盒子的背景并调整 ROI。该布尔话题只表示发现新的桌面物体，不能区分外观相似的盒子；后续应接入目标检测或实例分割模型做具体品类识别。

RTX 5060 的 8 GB 显存不足以在原始 1280×720 图像上同时评分全部候选位姿，节点默认把 RGB、深度、掩码和内参同步缩放到最多 640×480；可用 `--max-width`、`--max-height` 调整。

## 单张 RGB-D 推理

输入：同分辨率、已配准的 RGB 和单通道深度图，目标盒子的二值掩码，以及相机内参。默认深度图单位是毫米，使用 `--depth-scale 0.001` 转成米。若深度图本身是米，设为 `1`。

`input/K.json` 示例：`{"fx": 600.0, "fy": 600.0, "cx": 320.0, "cy": 240.0}`；需替换为真实标定值。

```bash
mkdir -p input outputs
docker run --rm --gpus all --ipc=host --user "$(id -u):$(id -g)" \
  -v "$PWD/input:/work/input:ro" -v "$PWD/outputs:/work/outputs" \
  -v "$PWD/weights:/opt/foundationpose/weights:ro" \
  --entrypoint python3 box-foundationpose:cuda128 /opt/app/infer.py \
  --rgb /work/input/rgb.png --depth /work/input/depth.png \
  --mask /work/input/mask.png --intrinsics /work/input/K.json \
  --output /work/outputs/pose.json
```

已有 YOLO **检测框**时，直接传 `--bbox`，由 SAM2 生成 FoundationPose 所需的掩码：

```bash
BOX_APP=/opt/app/infer.py bash scripts/run_demo.sh \
  --rgb /work/input/camera_check_2026_11_26/rgb.png \
  --depth /work/input/camera_check_2026_11_26/depth.png \
  --intrinsics /work/input/camera_check_2026_11_26/K.json \
  --bbox 728,573,786,655 --output /work/outputs/pose_sam_middle.json
```

也可用 `--segment-config /work/models/segmentation.json` 自动检测候选并直接使用 YOLOE 掩码，再用 `--target-x/--target-y` 或 `--target-index` 选一个实例。仅在显式传入 `--sam-refine` 时，才用 SAM2 细化自动 YOLOE 掩码。若已有训练好的 YOLO **实例分割**权重，仍可用 `--yolo-model`。单纯的检测框权重需要额外的分割方法才能形成掩码。

输出 `pose_object_to_camera` 是模型原点到相机坐标系的 4×4 位姿矩阵，平移以米为单位；本项目默认盒子的模型原点位于几何中心。实际抓取还要使用相机到机器人基座的标定变换。新盒子可通过 `--mesh /work/models/box_060x025x140/box_060x025x140_meters.obj` 指定对应米制模型；ROS 入口用同一路径设置 `BOX_MESH`。

当前盒体没有包装贴图，长方体的对称方向可能存在朝向歧义。可先用真实 RGB-D 数据检验抓取点精度。

SAM2 也可用只包住**一个可见面**的小框输出单面掩码，再交给 FoundationPose。离线中间盒实验中，正面单面掩码与完整掩码所得位姿接近；顶面单面掩码则产生约 45 mm 的中心偏差。`app/evaluate_pose.py` 可用 CAD 投影和实测深度检查候选位姿；详细命令及结果见 [`docs/segmentation_and_pose_test.md`](docs/segmentation_and_pose_test.md)。单面方案目前是离线实验，还未自动生成几何初值或设置抓取放行阈值。

## ROS1 连接机器人头部相机

镜像内包含从本机 `naviai_control` 的 ROS Noetic 容器复制的 `rospy`、标准消息、机器人消息类和 `.msg` 定义；原容器的构建文件与消息安装包保存在 [`third_party/ros1_noetic/reference/`](third_party/ros1_noetic/reference/)。当前已在机器人上核实：彩色图为 `1280×720 rgb8`，对齐深度为 `1280×720 16UC1`（脚本自动将毫米换成米），内参来自 `/zj_humanoid/sensor/realsense_head/color/camera_info`。

镜像启动后自动运行 `app/ros_sam2.py`。它会按 `ROS_MASTER_URI` 自动选择本机 `ROS_IP`，连接 RGB、对齐深度和相机内参话题，用当前帧承载平面深度差、SAM2 和 FoundationPose 输出一个通过 CAD 检查的盒子位姿。默认只保存每帧图像与 JSON；`--publish-pose` 才发布相机坐标系位姿 `/box_tcp/pose` 和候选状态 `/box_tcp/candidate_present`。旧 `app/ros_infer.py` 保留 YOLOE、手动框与掩码话题入口，供历史测试。

后续 YOLO 节点若能给出**已选目标盒子**的框，优先发布标准 ROS1 消息 `geometry_msgs/PolygonStamped` 到 `/box_tcp/target_bbox_stamped`：四个角点是原始 RGB 像素坐标，`header` 必须复制自检测使用的 RGB 帧。设置 `BOX_STAMPED_BBOX_TOPIC=/box_tcp/target_bbox_stamped` 后，节点会把框与 RGB-D 按时间戳同步，再用 SAM2 按框分割。项目也保留 `sensor_msgs/RegionOfInterest` 的无时间戳兼容接口 `BOX_BBOX_TOPIC`，仅用于简单测试。

当前仅做只读视觉联调，机器人运动由用户控制。已验证结果和后续 YOLO 接入步骤见 [`docs/segmentation_and_pose_test.md`](docs/segmentation_and_pose_test.md)。若只检查实时分割，可设置 `BOX_ID=box_085x037x062` 后运行 `bash scripts/run_demo.sh --segment-only --max-frames 1`；预览保存在 `outputs/live_sam2/frame_*/`。

从项目目录启动当前三帧视觉 Demo：

```bash
BOX_ID=box_085x037x062 docker compose up
```

部署参数位于 [`docker-compose.yml`](docker-compose.yml)：主机网络、GPU 设备、ROS Master 地址、盒型和模型目录。若 ROS Master 地址不同，启动前设置 `ROS_MASTER_URI`；换盒时设置对应的 `BOX_ID`。当前 Demo 镜像为 `amd64`，用于这台 RTX 5060 开发机。

以后迁移到机器人时，需在 Jetson 上构建独立的 `arm64` 镜像。机器人提供的版本是 Ubuntu 22.04、Jetson Linux R36.4.4，对应 JetPack 6.2.1 和 CUDA 12.6；构建时选用与该版本匹配的 Jetson PyTorch/torchvision 基础镜像，把本项目的 PyTorch3D、nvdiffrast 和 FoundationPose CUDA 扩展按 Orin 的 `TORCH_CUDA_ARCH_LIST=8.7` 重新编译，再复制相同的 `app/`、ROS1 Python 消息包和盒子 OBJ。当前 `Dockerfile` 中的 x86_64 CUDA 软件源、PyTorch wheel 和 CUDA 12.8 编译参数不能直接用于 Jetson。Demo 阶段暂不制作机器人镜像。

可以先读取一帧同步 RGB-D 和真实相机内参。这一步不需要 GPU：

```bash
mkdir -p input
docker run --rm --network host --user "$(id -u):$(id -g)" \
  -v "$PWD/input:/work/input" \
  box-foundationpose:cuda128 --capture-only
```

采集结果位于 `input/ros_capture/`：`rgb.png`、`depth.png`、`K.json` 和 `metadata.json`。深度 PNG 保留原始 16 位毫米值，可与前面的单张图像推理命令配合使用。

也可以直接运行镜像。配置好 Docker 的 NVIDIA GPU 运行时，并挂载本项目的分割权重后，可持续估计选中盒子的位姿：

```bash
docker run --rm --network host --gpus all --ipc=host \
  --user "$(id -u):$(id -g)" \
  -v "$PWD/weights:/opt/foundationpose/weights:ro" \
  -v "$PWD/models:/work/models:ro" \
  box-foundationpose:cuda128
```

脚本按时间戳同步 RGB 和深度，使用相机话题内参，发布 `/box_tcp/pose`（`geometry_msgs/PoseStamped`）。`header.frame_id` 是 `realsense_head_color_optical_frame`，位置单位米；物体坐标原点由 OBJ 模型决定。可用 `--mask-topic` 改变目标掩码话题，或用 `--mask` 指定静态掩码。真实抓取时仍需把相机坐标下的位姿转换到机器人基座坐标系。
