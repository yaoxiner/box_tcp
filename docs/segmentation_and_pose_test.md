# 盒子分割与 FoundationPose 测试记录

## 当前决定

2026-11-30 更新：**深度前景 + SAM2 + FoundationPose** 已成为视觉镜像默认入口 `app/ros_sam2.py`；YOLOE 自动路线暂停，等待用户训练好的 YOLO。选盒先按承载平面前后方向排队，相连上下盒只让顶盒参与；前排没有通过 CAD 检查的位姿时，不跳后排。保存帧复测分别在 `outputs/sam2_row_final_20261130/` 和 `outputs/sam2_stack_final_20261130/` 选出并排单盒、堆叠顶盒。下面 2026-11-26 的方案 A 结果均为历史记录。

2026-11-30 更新抓取几何规则：小面朝下时，CAD 在当前姿态的竖直高度 **≥140 mm** 才选择侧抓；不足则顶抓。原来的“模型 ≥14 mm 且实测 ≥135 mm”以及三帧精确测高门控已撤出主流程。深度仍用于当前帧桌面前景、堆叠粗分层、FoundationPose 输入和 CAD/深度位姿校验。历史测高问题保留为诊断记录：140 mm 盒子曾测得 133–138 mm，85×37×62 mm 盒子曾测得 68–71 mm；这些误差不再决定抓取模式。

堆叠顶盒的分割使用每个像素**相对承载平面**的高度生成上层提示点，再以候选高度比较上下层。这是粗分层，不是测顶盒自身的物理高度。保存的堆叠帧中顶盒候选高度中位数约 237 mm、下层约 117 mm，间隔约 120 mm；顶盒单独掩码的 CAD 覆盖率 0.955、深度残差 3.52 mm，见 `outputs/sam2_stack_final_20261130/selected/preview.png` 和 `pose_crop.png`。这种区分仍依赖相对高度与分割；换场景不能保证必然成功。抓取模式现由顶盒 CAD 尺寸和姿态决定，下方邻盒继续记录以供空间检查。

重建镜像后的最新在线单帧见 `outputs/live_sam2/frame_1796017489_839439/`：自动选中堆叠顶盒候选 1，下方候选 2 被记为 `stack_relation: true`。85×37×62 mm CAD 投影覆盖率 0.969、深度残差 1.43 mm；模型竖直高度 62 mm，模式判为顶抓。`grasp_plan.json` 没有 `measured_height_m`，`summary.json` 仍将 `grasp_ready` 标为 `false`，因为手部接触和邻盒空间尚未验证。未发布 ROS 位姿或调用运动服务。

选盒规则中的 `front_row_tolerance_m` 已由 8 mm 改为暂定 20 mm，并改用承载平面上的**前后方向坐标**，使左右位置不改变分排距离。上下相连的错位堆叠先归为一叠，只让顶盒参与前排排序。保存的三盒并排帧旧 8 mm 会误分两排，新 20 mm 归为同排；真实多排排距还需标定。历史局部测高程序另有 8 mm 桌面一致性检查，现不参与抓取模式判断。

历史实时只读试验：用户已确认当前前排绿白盒实际是 **85×37×62 mm**。`outputs/sam2_live_20261130_run01/`、`outputs/sam2_live_20261130_run02/` 误用了 60×25×140 mm CAD，各三帧仅一帧通过；`outputs/sam2_live_20261130_run03/` 同一错误 CAD 六帧均未通过。对同一保存帧换成正确 CAD，覆盖率从约 0.892 提升到 0.967、深度误差从约 7.0 降到 1.7 mm；正确 CAD 的实时六帧在 `outputs/sam2_live_20261130_oldcad_run02/` 有五帧通过，其中四帧为上一帧位姿经当前 RGB-D 再验证。旧版镜像经 Compose 的三帧实测见 `outputs/live_sam2/` 与 `outputs/sam2_compose_final_20261130.log`：三帧均通过视觉检查，后两帧标记为当前帧验证过的旧位姿，未发布 ROS 位姿。**视觉通过率不等于位姿真值或抓取精度。** 旧版抓取测高校验中，即使用正确 CAD，五个视觉有效帧测得的高度约 68–71 mm，而模型对应高度为 62 mm；校验大多拒绝。理想平面一帧给出 70.26 mm、几乎零区间，真实邻近桌面给出 68.30–79.25 mm。另一帧视觉覆盖率 0.951、深度残差 1.60 mm，生成平面测高 68.17 mm，原始桌面中位数 63.90 mm，但邻近区域范围达 50.06–71.81 mm，图见 `outputs/live_sam2/frame_1796006164_946249/pose_overlay.png`。这些记录说明旧测高不宜作为模式阈值；当前模型规则不使用它。一次完整 ROS 处理函数回放见 `outputs/sam2_ros_replay_20261130/`。机器人未收到运动服务调用。

当前只读视觉联调已开始，机械臂运动仍由用户控制。抓取任务的首要目标是在当前工作区域找出**一个可抓取的盒子**，无需先找齐或统计所有盒子。每帧选出一个候选，生成并检查二值掩码，再把该掩码和**匹配该盒子尺寸**的 CAD 送入 FoundationPose。视觉位姿通过质量检查不等于抓取判定已通过。

本项目已有第一个盒子的 85 × 37 × 62 mm 米制 OBJ。其他尺寸盒子必须使用各自对应的米制模型；仅分割正确不能保证使用错误尺寸 CAD 时的 6D 位姿正确。

## 两套方案的打通状态（2026-11-26）

| 方案 | 单命令离线流程 | 保存帧验证 | ROS 实时完整流程 | 自动抓取 |
| --- | --- | --- | --- | --- |
| A：YOLOE 原始掩码 + 深度差 + FoundationPose | 已打通；不调用 SAM2 | 三盒画面选中右盒，输出掩码、位姿和深度检查 | YOLOE 原始掩码 + FoundationPose 已有入口；**深度差筛选尚未接入** | 未接入 |
| B：深度前景 + 多点/高度分层 + SAM2 + FoundationPose | 已打通；使用 SAM2 | 并排帧选中右盒；堆叠帧选中顶盒，均输出掩码、位姿和图像检查 | `app/ros_sam2.py` 已接入同步 RGB-D；默认只保存图像与 JSON | 未接入 |

这里的“已打通”只指**离线 RGB-D 帧从候选到相机坐标系 6D 位姿的计算链路**。没有独立位姿真值、抓取手选择、可达性/碰撞检查或机器人实抓验证；现有覆盖率和深度误差阈值也只是临时筛选，不能称为完整抓取系统。方案 A 当前结果在 `outputs/yoloe_policy_row_visual/` 与 `outputs/yoloe_policy_stack_checked/`，方案 B 当前结果在 `outputs/depth_policy_multi_row/` 与 `outputs/depth_policy_multi_stack_fixed/`；命令见 `README.md`。

## 已实现的方案

1. **方案 A，YOLOE 直接分割 + 深度差**：`app/yoloe_depth.py` 使用 YOLOE 自身的实例掩码，以空场景深度图筛选新增物体，只选 1 个候选，然后调用 FoundationPose；整个入口不加载 SAM2。ROS 自动 YOLOE 入口也已改成直接使用 YOLOE 原始掩码，但深度差筛选目前只在离线入口。
2. **方案 B，当前主流程**：`app/depth_segment.py --auto-target` 在深度前景及高于承载平面的区域自动取多个点，用 SAM2 产生单盒候选，再按前排与高度排序并检查 FoundationPose 位姿。`app/ros_sam2.py` 把相同函数接入 ROS 同步 RGB-D；指定 `--target-x/--target-y` 的离线入口仍可只测一个人工点。
3. **指定目标框时**：`app/segment.py` 仍可用 SAM2.1 Tiny 按框分割盒子。`app/infer.py --bbox x0,y0,x1,y1` 会把这块掩码交给 FoundationPose。这是兼容的人工/外部检测框入口，不属于不使用 SAM2 的方案 A。
4. **后续实时接口**：`app/yolo_bbox_node.py` 可在提供训练好的 YOLO 检测权重后，发布 `geometry_msgs/PolygonStamped` 目标框。四个角点是原始 RGB 图像像素坐标，`header` 复制自检测使用的 RGB 帧。`app/ros_infer.py --stamped-bbox-topic /box_tcp/target_bbox_stamped` 将目标框、RGB 和深度按时间戳同步，再用 SAM2 分割。`app/manual_bbox_node.py` 可用固定框代替 YOLO 做接口检查。
5. **安全的预览模式**：当前主流程运行 `bash scripts/run_visual_sam2_once.sh box_085x037x062`，默认保存每帧掩码和位姿图，不发布 ROS 位姿。只看实时分割时可用 `BOX_ID=box_085x037x062 bash scripts/run_demo.sh --segment-only --max-frames 1`；旧的 `app/ros_infer.py --segment-only` 属于 YOLOE 历史入口。

目前没有针对这些盒子的 YOLO 检测权重，也没有机器人上的 YOLO 目标框话题。YOLO 节点联调、品类到 CAD 的映射、自动抓取手选择和机械臂控制均留到位姿效果验证后。

## 已验证的结果与限制

- 三个并排的绿色白色盒子，给定三个框后，SAM2 分别输出三个掩码；与此前人工掩码的像素 IoU 约为 0.910、0.918、0.851。棕色纸盒也能按框分割。
- 自动候选加 SAM2 在原十盒画面分出 10 个实例，并已在 RTX 5060 的 8 GB 显存上与 FoundationPose 连续完成单盒位姿推理。
- 2026-11-26 新的堆叠场景已保存于 `input/live_next_2026_11_26/`；旧 ROI 和阈值只保留了下方 4 个实例。复查原始 YOLOE 输出后确认上方和右侧盒子也有候选；扩大 ROI、调整阈值后共检出 6 个，结果保存在 `outputs/live_next_yoloe_wide/`。测试过通用 FastSAM 自动候选，它在这一帧生成 268 个候选且把盒子拆成多个面，因此没有接入默认流程。
- ROS 相机、深度和内参仍可读取。使用手动框模拟节点与带时间戳框的分割模式，已在当时相机画面完成一次同步检查，仅保存了 `outputs/live_stamped_bbox_demo/` 的预览和掩码，没有发布位姿。此后按用户要求暂停实时联调。

这些结果证明分割接口可用，不等于全部包装都能自动检出，也不等于 FoundationPose 的朝向或抓取位姿已经达到要求。

### 无 YOLO 的深度前景路线

`app/depth_segment.py` 已实现离线深度背景差和多连通块输出。它不使用包装图案：`input/current_box/` 的单盒画面得到 1 个前景掩码，结果在 `outputs/depth_single_box/`；`input/camera_check_2026_11_26/` 的三个并排盒子在深度差中合并为 1 个区域。在中间盒位置 `(756,614)` 给 SAM2 一个点后，生成 `outputs/depth_three_middle/selected/mask_00.png`，并成功完成离线 FoundationPose 推理。

这个中间盒的点提示掩码与此前人工掩码的 IoU 约为 0.742，和框提示位姿的平移相差约 0.5 mm，但旋转结果相差约 180°；长方体本身有 180° 对称，仍需结合可见面和抓取方向检查。SAM2 在三盒局部图上无提示自动分割时输出多个碎片和整组区域，未稳定生成三个完整单盒实例。因此“有背景差”解决了前景定位，**没有自动解决贴合盒子的实例拆分**。

此前单点版的记录：最大深度前景内点 `(807,607)` 在三盒相连画面选中了右侧单盒，结果在 `outputs/depth_auto_one/selected/`。其 CAD 投影 IoU 为 0.930，深度中位绝对误差 8.67 mm；与此前右盒人工掩码所得位姿中心相差 0.67 mm、原始旋转相差约 180°（长方体对称）。同一人工掩码位姿的深度中位绝对误差约 8.83 mm。该历史结果只证明单点可用，不代表当前多候选策略的完整测试。

当前多候选版可加 `--estimate-pose --intrinsics ... --mesh ...` 一次运行完整 B 流程。并排三盒测试在 `outputs/depth_policy_multi_row/`：多个深度点生成三个候选，优先尝试的一个候选覆盖率 0.55、深度误差 25.7 mm，被拒绝；之后选中右盒，覆盖率约 0.99、深度误差约 8.8 mm，左侧检出紧邻盒。输出包含候选掩码、每次 FoundationPose 位姿、最终 `pose_overlay.png` 和 `pose_crop.png`。

堆叠测试最初失败：普通深度距离变换优先在底部宽区域取点，落在顶层边缘的 SAM2 点提示分到了背景，导致没有可用顶盒候选。加入**相对承载平面的高度分层提示**后，`outputs/depth_policy_multi_stack_fixed/` 自动生成顶盒、下层盒和外侧独立盒候选；堆叠组只保留最上盒参与选择，最终顶盒位姿覆盖率约 0.955、深度中位绝对差约 3.52 mm，并报告下方紧邻盒。该测试说明保存帧上的顶盒路径已经打通；不能据此保证所有错位堆叠或不同包装都能成功。

这一步不需要准确数出盒子总数；`--auto-target` 内部可生成多个候选，但最终只输出**一个通过暂定质量检查的候选**。若 SAM2 把相邻盒子合在一起、没有候选通过检查，程序会报错，不输出新的最终位姿。机械臂可达性和手部碰撞仍未检查；当前离线工具没有把候选直接交给机械臂。

### YOLOE 原始掩码路线（不使用 SAM2）

`app/yoloe_depth.py` 在相同的三盒帧上直接取 YOLOE 的分割掩码，用空场景深度图确认掩码区域属于新增前景，再用 85 × 37 × 62 mm CAD 运行 FoundationPose。YOLOE 找到右侧单盒 1 个候选，置信度约 0.223，掩码像素全部落在深度前景内。输出位于 `outputs/yoloe_direct_one/`：`mask_00.png`、`pose.json`、`summary.json`、`foreground.png`。该脚本既不实例化 SAM2，也不依赖 SAM2 权重文件。

CAD 投影相对 YOLOE 原始掩码 IoU 为 0.922；在掩码内，实测深度与模型可见表面的中位绝对差约 8.90 mm。与方案 B 自动选出的右盒位姿中心相差约 0.67 mm，原始旋转矩阵相差约 179°，符合无贴图长方体可能出现的 180° 对称解，但还需要按抓取朝向核查。这是此前使用视觉提示权重的历史测试；当前默认已切换为免提示权重，不依赖包装参考图。新模式仍需在不同包装、堆叠和货架帧上比较候选命中率、深度残差及抓取可达性。

复现命令见 `README.md` 的“方案 A”。历史 `app/ros_infer.py` 的 YOLOE 路径直接采用原始掩码；只有显式使用 `--sam-refine` 才会让 SAM2 细化自动掩码。该旧入口没有接入方案 A 的深度差筛选，当前视觉默认入口是 `app/ros_sam2.py`。

### 方案 A 的当前选盒规则与图像输出

按用户确认的抓取优先级，**先选画面中部的承载平面**（桌面或货架层），不要求同一行一定选水平中间盒。空场景深度图会在工作 ROI 的中心附近寻找可拟合的平面；需要指定某个货架层时可用 `--support-roi`。在此平面上，YOLOE 候选先按新增深度前景过滤。当前默认免提示权重不支持同帧视觉提示；仅在显式使用旧 `visual_prompt` 模式时才补充候选。相连的竖直堆叠作为一组，只有最上盒参与后续排序；堆外独立盒明显更近时优先考虑它。其余盒子先比较距离，距离相近时比较检测到的紧邻盒数量，再用水平居中作最后的参考。

每个候选的 FoundationPose 位姿还要检查 CAD 对原始掩码的覆盖率和模型/深度残差；暂用覆盖率至少 0.85、深度中位绝对误差至多 15 mm，失败则尝试下一个候选。该阈值是**离线筛选**，没有用实抓数据标定。无同步 `T_base_head` 时，距离使用相机距离代理；提供与 RGB 时间差不超过 0.5 秒的 `--base-head-tf` 及 `config/cam2head.json` 后，才按机器人基座平面距离比较。“离机器人最近”在当前离线保存帧中因此仍是近似。

最新三盒并排结果在 `outputs/yoloe_policy_row_visual/`：首轮 YOLOE 只检出右盒，同帧提示补出左盒和中间盒；优先尝试的左盒位姿覆盖率 0.591、深度误差 23.0 mm，被拒绝；接着选中右盒，覆盖率 0.993、深度误差 8.9 mm，并检测到左侧紧邻中间盒。最终 `pose_overlay.png` 是原始 RGB 上的 CAD 线框和 XYZ 坐标轴，`pose_crop.png` 是放大图。被拒绝的左盒也有 `candidate_pose_01_overlay.png` 和 `candidate_pose_01_crop.png` 供查看。

最新竖直堆叠结果在 `outputs/yoloe_policy_stack_checked/`：6 个 YOLOE 候选归为一个堆叠组和一个外侧独立盒；程序只把堆叠最上盒与外侧独立盒比较，最终选中最上盒，检测到其下方紧邻两个候选。用不完全对齐的上层盒、堆外独立盒更近、同排可选边缘盒三种构造情形检查过排序规则。当前紧邻输出分为 YOLOE 检出的邻盒与四个图像方向附近的深度前景；深度提示可发现漏检风险，但并不能确认侧面有足够手指空间，也不能证明未提示的方向完全空旷。

方案 B 的单命令流程也会保存 `pose_overlay.png` 和 `pose_crop.png`，并排及堆叠实测分别见 `outputs/depth_policy_multi_row/`、`outputs/depth_policy_multi_stack_fixed/`。两套图均为相机坐标系下的**视觉核查**，目前不发布抓取动作。

### 2026-11-26 掩码对照实验（离线，无机器人）

在 `input/camera_check_2026_11_26/` 的中间盒上，用同一 RGB-D 帧和同一 85 × 37 × 62 mm CAD 比较三种输入：SAM2 实例掩码、`[728,573,786,655]` 矩形框填充的伪掩码、整幅图填充的伪掩码。相对 SAM2 结果，紧贴盒子的矩形框所得位姿平移差约 **0.2 mm**、旋转差约 **0.3°**；整图填充所得位姿平移差约 **0.516 m**、旋转差约 **129.8°**。输出分别见 `outputs/pose_sam_middle.json`、`outputs/pose_bbox_middle.json`、`outputs/pose_full_frame_mask.json`。

这说明 FoundationPose 的首次 `register()` 必须接收掩码数组，但在该帧中紧致矩形框可以充当伪掩码。该盒子的矩形框几乎全被目标占满，不能据此推断倾斜、堆叠或背景占比较大的盒子也适用。实验没有独立真值位姿，所以“与 SAM2 接近”不等于抓取精度已验证。当前单帧和 ROS 代码都每次调用 `register()`；若以后改用 `track_one()`，首次注册仍需掩码，后续跟踪调用不需要新掩码。

### 2026-11-26 单面掩码实验（离线，无机器人）

在同一中间盒上，用 SAM2 的**面级矩形提示**分别分割正面 `[729,598,787,656]` 和顶面 `[729,573,787,599]`。正面掩码约 3338 像素，顶面约 1384 像素；它们是单个可见面，并非整盒掩码。用点提示加另一面的排除点时，掩码混入相邻盒子，因此本帧选用面级框。掩码保存在 `outputs/front_bbox_mask.png` 和 `outputs/top_bbox_mask.png`。

两张单面掩码分别送入同一 85 × 37 × 62 mm CAD 的 FoundationPose `register()`。用此前的完整实例掩码结果作**相对参照**，再把估计的 CAD 投影与完整实例掩码、实测深度比较：

| 注册输入 | 相对完整掩码的中心差 | 原始旋转差 | CAD 轮廓 IoU | CAD/实测深度中位绝对差 |
| --- | ---: | ---: | ---: | ---: |
| 完整实例掩码 | 0 | 0 | 0.898 | 2.70 mm |
| SAM2 正面掩码 | 0.05 mm | 0.2° | 0.894 | 2.67 mm |
| SAM2 顶面掩码 | 45.34 mm | 90.3° | 0.863 | 39.85 mm |

正面单面掩码在**这一帧**可用，顶面单面掩码则明显错误。顶面掩码自身的实测深度与它得到的 CAD 位姿相比，中位绝对差约 67.6 mm；因此即使没有完整实例掩码，也能用单面区域的深度残差拒绝这次错误估计。输出位姿见 `outputs/pose_sam_front_face.json`、`outputs/pose_sam_top_face.json`，完整参照见 `outputs/pose_sam_middle.json`；检查图及数字见 `outputs/sam_face_pose_evaluation/`。以上差异是不同方法的**相对一致性**，没有独立测量的位姿真值，不能据此宣称 0.05 mm 的抓取精度。

可用现有命令复现单面路线。下面的框是原始 1280×720 像素坐标，换盒子或机位后必须重新指定：

```bash
BOX_APP=/opt/app/segment.py bash scripts/run_demo.sh \
  --rgb /work/input/camera_check_2026_11_26/rgb.png \
  --bbox 729,598,787,656 --output-dir /work/outputs/face_front

BOX_APP=/opt/app/infer.py bash scripts/run_demo.sh \
  --rgb /work/input/camera_check_2026_11_26/rgb.png \
  --depth /work/input/camera_check_2026_11_26/depth.png \
  --intrinsics /work/input/camera_check_2026_11_26/K.json \
  --mask /work/outputs/face_front/mask_00.png \
  --mesh /opt/models/box_085x037x062_meters.obj \
  --output /work/outputs/face_front_pose.json

BOX_APP=/opt/app/evaluate_pose.py bash scripts/run_demo.sh \
  --rgb /work/input/camera_check_2026_11_26/rgb.png \
  --depth /work/input/camera_check_2026_11_26/depth.png \
  --intrinsics /work/input/camera_check_2026_11_26/K.json \
  --mask /work/outputs/face_front/mask_00.png \
  --mesh /opt/models/box_085x037x062_meters.obj \
  --pose /work/outputs/face_front_pose.json \
  --output-dir /work/outputs/face_front_check
```

`app/evaluate_pose.py` 针对**长方体** OBJ 计算投影轮廓和可见表面的深度残差。仅有单面掩码时，完整盒体轮廓的 IoU 不能作为有效判据；重点看单面区域的深度残差和投影覆盖率。阈值尚未标定，当前工具只做离线检查，不自动放行机械臂抓取。

已知盒子尺寸时，一个面的几何信息理论上能确定盒体候选位姿：需要该面是哪一组尺寸、平面法向、边界/角点以及法向的朝外方向；然后从面中心沿盒体内部偏移半个厚度。只有平面法向而没有面内边界时，绕法向的旋转仍不确定；部分遮挡、贴紧相邻盒子和深度缺失也会影响角点与法向。下一步可把深度平面拟合、盒子尺寸匹配和 CAD 投影检查接到候选生成中，再针对顶面和堆叠场景验证。当前单面实验尚未实现这一步几何初始化。

用单面掩码内的深度点做探索性平面拟合时，正面拟合的矩形边长约 64×84 mm，与 CAD 的 62×85 mm 面接近。顶面掩码混入了明显更远的深度（99 百分位约 1.09 m，而目标面主体约 0.96 m）：未经筛除时拟合出不合理的约 64×146 mm；过滤离中位深度超过 25 mm 的点后约为 43×63 mm，接近 CAD 的 37×62 mm 面。这表明尺寸确有约束作用，但深度边界清理和遮挡检查是必要步骤，当前探索结果不作为自动位姿输出。

## 当前单帧测试步骤

先明确采集帧中的**目标是哪一个盒子**、其真实尺寸和对应 CAD。之后对同一帧执行：

```bash
# 1. 按目标框生成掩码和预览；框为原始 RGB 图像像素坐标。
BOX_APP=/opt/app/segment.py bash scripts/run_demo.sh \
  --rgb /work/input/live_next_2026_11_26/rgb.png \
  --bbox x0,y0,x1,y1 \
  --output-dir /work/outputs/selected_box_segmentation

# 2. 检查 preview.png 和 mask_00.png 后，用同一帧 RGB-D 估计位姿。
BOX_APP=/opt/app/infer.py bash scripts/run_demo.sh \
  --rgb /work/input/live_next_2026_11_26/rgb.png \
  --depth /work/input/live_next_2026_11_26/depth.png \
  --intrinsics /work/input/live_next_2026_11_26/K.json \
  --mask /work/outputs/selected_box_segmentation/mask_00.png \
  --mesh /opt/models/box_085x037x062_meters.obj \
  --output /work/outputs/selected_box_pose.json
```

上面第二步的 `/work/outputs/...` 掩码路径需确保容器可读。当前 `scripts/run_demo.sh` 已挂载 `outputs/`。若目标不是 85 × 37 × 62 mm，请把 `--mesh` 换成其正确米制 OBJ。

每次测试保存目标框、掩码预览、6D 位姿矩阵，并核查：掩码是否只含目标盒子；深度是否与 RGB 对齐；CAD 尺寸是否匹配；模型投影与盒子边缘及深度是否吻合；朝下的面和抓取方向是否符合预期。未通过这些检查的位姿不作为抓取输入。

## 以后恢复 YOLO 联调

获得针对目标盒子的 YOLO 检测权重后，先用 `app/yolo_bbox_node.py --model /work/models/boxes-detect.pt` 在相机 RGB 帧上选中一个目标并发布 `/box_tcp/target_bbox_stamped`。下游先运行 `app/ros_infer.py --stamped-bbox-topic /box_tcp/target_bbox_stamped --segment-only` 检查掩码和时间戳；再核查检测类别与 CAD 的对应关系、位姿质量，最后才启用位姿发布与机械臂抓取。旧的 `sensor_msgs/RegionOfInterest` 无时间戳接口只作兼容，优先使用带时间戳的 `PolygonStamped`。
