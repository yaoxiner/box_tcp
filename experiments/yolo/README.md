# YOLOE 免包装参考图测试

主流程使用 Ultralytics 官方 `yoloe-11s-seg-pf.pt` 免提示权重。`models/segmentation.json` 设置 `mode: prompt_free`，没有 `reference_image` 或 `example_bboxes`；模型只接收当前 RGB 图，不需要预先提供任何包装图。

2026-11-27 当前两盒相机帧 `input/yoloe_two_boxes_20261127/rgb.png` 的分割结果见 [`two_boxes_only.png`](../../outputs/yoloe_pf_two_boxes_20261127/two_boxes_only.png)。左侧竖盒的框为 `[632,544,705,673]`，置信度 `0.810`；右侧绿白盒的框为 `[747,588,850,672]`，置信度 `0.659`。对应掩码为 `mask_00.png` 和 `mask_02.png`。这个图是**推理后人为选中两个盒子用于展示**，不是模型只输出了两个目标；原始 ROI 内有 7 个候选，含桌面和卷尺等误检。

免提示模型把两盒分别标为 `passbook` 和 `matchbox`（使用 1280 输入尺寸的独立检查），因此类别名不能作为是否为盒子的依据。后续仍需借助深度、承载平面、已知尺寸 CAD 和 FoundationPose 质量检查筛选。

单帧分割：

```bash
BOX_APP=/opt/app/segment.py bash scripts/run_demo.sh \
  --rgb /work/input/yoloe_two_boxes_20261127/rgb.png \
  --direct-yoloe \
  --output-dir /work/outputs/yoloe_pf_two_boxes_20261127
```

原始免提示类别和完整画面检测可用 `inspect_yoloe_pf.py` 查看。`--target-bbox` 只用于事后评估 IoU，不传给模型。

同日当前多盒叠放帧 `input/yoloe_multi_boxes_20261127/rgb.png` 见 [`preview.png`](../../outputs/yoloe_pf_multi_boxes_kept_20261127/preview.png)。当前 ROI 输出 16 个候选，其中既有整叠大掩码，也有多块独立盒面/单盒掩码；卷尺、桌面也在候选中。原去重规则会把被整叠大掩码包含的单盒候选全部删除，现改为仅在两个掩码 IoU 大于 0.8 时去重。这个修复保留了小实例，但**还不能仅凭 YOLOE 输出准确盒数**，相邻堆叠仍需几何拆分和 CAD/深度验证。运行时没有写死盒子数量。

在同一多盒帧中，手动以图像点 `(600,600)` 选择左侧独立白盒做链路校验。免提示掩码送入 FoundationPose 后，[CAD 投影结果](../../outputs/yoloe_pf_multi_boxes_kept_20261127/quality/isolated_box_pose_overlay.png)的轮廓 IoU 为 `0.960`、掩码覆盖率 `0.979`、深度中位绝对误差 `3.05 mm`。这只验证该候选的位姿；当前自动默认第一个候选是整叠掩码，不能把它当成已经实现了自动多盒选择。

此前保存的三盒并排帧 `input/camera_check_2026_11_26/rgb.png` 上，免提示模型只给出右侧单盒的明确掩码，其他两个没有被可靠地分开。当前权重对各种包装和紧邻排布仍需继续测试。

右侧堆叠只取最上面的绿白盒时，YOLOE 自动候选 `mask_07.png` 给出单盒掩码。使用已有的 `85×37×62 mm` CAD 进入 FoundationPose 后，[顶盒放大对照图](../../outputs/yoloe_pf_multi_boxes_kept_20261127/top_box_quality_085x037x062/top_box_pose_crop.png)中红线为 CAD 投影：IoU `0.946`、掩码覆盖率 `0.992`、深度中位绝对误差 `2.91 mm`。位姿文件为 `top_box_pose_085x037x062.json`，坐标系是相机。此次从候选中明确指定了顶盒掩码，尚未证明运行时可自动选中顶盒；下层盒子没有求位姿。抓取需从上方靠近，具体 TCP 朝向仍要结合顶面法向和灵巧手标定。

同帧桌面法向与顶盒 CAD 的 `-Y` 轴点积约 `0.9996`，因此顶面为 `X×Z=85×62 mm` 的大面，底面也是大面。按现有规则，从上方夹两侧中面；这里仅确认抓取面类别，不产生机械臂运动指令。
