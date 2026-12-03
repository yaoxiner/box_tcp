# 抓取朝向离线测试

此目录用于验证视觉位姿能否转换成抓取候选。项目另有独立的抓取镜像；机器人 ROS 服务客户端位于 `grasp/`。
视觉镜像包含 `grasp_plan.py` 和 `local_support.py` 的**几何分析副本**，用于 ROS 在线分析；它不包含机械臂运动客户端。当前 SAM2 视觉入口是 `bash scripts/run_visual_sam2_once.sh 盒型ID`，逐帧保存视觉位姿和基于 CAD 的抓取几何判断。旧的 `bash scripts/run_visual_grasp_once.sh box_060x025x140` 仍使用 YOLOE，只保留为历史偏移量测试脚本。

2026-11-30 的实时视觉测试里，用户已确认前排绿白盒是 85×37×62 mm；用该 CAD 的多帧位姿可以通过投影和深度校验。历史独立测高约 68–71 mm，高于模型姿态对应的 62 mm，且不同邻近桌面区域给出的范围可达 50–72 mm。现在精确测高只作为历史诊断，不再控制侧抓/顶抓模式；主流程按 CAD 模型竖直高度 140 mm 阈值判定。视觉位姿与抓取几何结果分别保存，不自动运动。

堆叠顶盒自动分割仍利用相对桌面的高度差找顶盒；它离桌面的总高度不用于自身 CAD 尺寸判断。实时分析记录下方堆叠盒的候选索引，抓取空间和灵巧手接触位置留待验证。

- `grasp_plan.py`：从 FoundationPose 位姿和承载平面法向按模型面面积判断朝下面，再应用所有盒型共用的 CAD 阈值。小面朝下只有模型竖直高度 ≥140 mm 才侧抓，否则从顶部沿顶面外法向的反方向接近，仍夹大面。深度测高若提供只保留为诊断，不改变模式。`--box-id box_060x025x140` 使用新 CAD 尺寸，输出几何抓取方向；灵巧手姿态偏移和接触位置待标定。
- `compare_taught_orientation.py`：用一次右手示教拟合顶部抓取的 TCP 倾斜角，再比较候选朝向；只适用于顶部抓取测试。
- `capture_tf.py`：从在线 ROS TF 话题采样坐标变换，供离线换算。
- `live_orientation.py`：把视觉位姿、抓取面和 TF 转到机器人基座系。侧抓输出左右侧外法向及反向的手部进给方向；顶抓输出顶部外法向及反向的手部进给方向。右手轴对齐测试四元数使 TCP `-Z` 沿进给方向；顶抓可用 `--top-offset-local-rpy-deg R P Y` 追加待现场标定的局部角度偏移。未给偏移时标记 `orientation_offset_status=pending`，不作为最终运动姿态。

运行前把项目 `app/` 加入 `PYTHONPATH`。`app/support_plane.py` 是视觉候选筛选共用的平面拟合代码。

`scripts/run_demo.sh` 已挂载 `experiments/` 和 `grasp/config/`。新模型的面别入口可用 `BOX_APP=/work/experiments/grasp/grasp_plan.py bash scripts/run_demo.sh ... --box-id box_060x025x140`；即使几何分类有效，`hand_calibration_status: pending` 仍表示不能生成已标定的抓取指令。

离线 `grasp_plan.py` 仍可从**当前深度帧**中，取目标掩码下方或两侧桌面，估计承载平面法向并记录旧式测高诊断；这些测高数值不参与 140 mm 阈值。当前 ROS 主流程直接使用已选承载平面的法向和 CAD 位姿判断朝下面，无需局部盒高估计。`--table-roi x0,y0,x1,y1` 可手动指定离线分析的桌面；`--background-depth` 可提供同机位空场景深度。抓取动作仍需灵巧手姿态、接触点和邻盒空间实测验证。

当前新盒子的自动分析命令：

```bash
BOX_APP=/work/experiments/grasp/grasp_plan.py bash scripts/run_demo.sh \
  --pose /work/outputs/new_box_2026_11_27_pose.json \
  --depth /work/input/new_box_2026_11_27/depth.png \
  --mask /work/outputs/new_box_2026_11_27_seg/mask_00.png \
  --intrinsics /work/input/new_box_2026_11_27/K.json \
  --box-id box_060x025x140 \
  --output /work/outputs/new_box_2026_11_27_grasp_plan.json
```

2026-11-26 在线相机测试：最新帧见 `input/live_grasp_2026_11_26/`，视觉位姿、质量检查、抓取面分类和两个候选方向分别见 `outputs/live_grasp_2026_11_26_pose.json`、`outputs/live_grasp_2026_11_26_quality/`、`outputs/live_grasp_2026_11_26_grasp_plan.json`、`outputs/live_grasp_2026_11_26_orientation.json`。识别为小面朝下，需侧向夹两块大面。按盒子左右端的前后距离选手，方法见 `grasp/side_selection.py`。对左手取左侧外法向的相反方向，对右手取右侧外法向的相反方向；四元数的滚转角仍为顶部抓取示教外推的**测试值**。头部 TF 与 RGB 帧相差约 27 秒，期间的头部变换在两次 TF 采样间基本稳定；仍未做严格同步、侧抓示教、可达性或手部碰撞校验。

2026-11-27 新盒子单帧测试：实物外尺寸更正为 `60×25×140 mm`，旧的 `60×25×14 mm` 模型已删除。相机帧在 `input/new_box_2026_11_27/`，YOLOE 掩码在 `outputs/new_box_2026_11_27_seg/`，正确 CAD 的位姿、叠加图和抓取几何结果分别在 `outputs/new_box_2026_11_27_pose.json`、`outputs/new_box_2026_11_27_quality/` 和 `outputs/new_box_2026_11_27_grasp_plan.json`。CAD 投影与掩码 IoU `0.952`、覆盖率 `0.977`、深度中位绝对误差约 `3.8 mm`；判为小面朝下、侧抓大面。手动选左上方桌面 `470,520,590,620` 曾测得 `132.5 mm`，盒底邻近 `500,620,610,700` 测得 `140.0 mm`。自动流程选盒底下方三块桌面，分别测得 `139.2、143.0、141.2 mm`，中位数约 `141.2 mm`；这些差别显示单个 ROI 的高度不宜当作实物精确尺寸或抓取接触点。

同日在线一键链路测试见 `outputs/live_box_060x025x140_20261127_145806/`：自动 YOLOE 掩码、FoundationPose 位姿、CAD/深度检查、局部桌面高度、同步头部 TF、基座几何和侧抓选手均完成。位姿掩码覆盖率约 `0.993`、深度中位绝对误差约 `2.16 mm`；自动高度约 `146.1 mm`，候选范围约 `140.8–151.6 mm`，判为小面朝下侧抓大面。图像与最近的头部 TF 相差约 `11 ms`；右端比左端前约 `8.4 mm`，规则选右臂。右手 TCP 四元数仍只是侧面法向轴对齐测试值，掌心滚转角与接触位置待现场标定。未发布 ROS 位姿，也未调用运动服务。
