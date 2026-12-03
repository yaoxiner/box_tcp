# ros message for one 6d grasp planning result

string label    # 物品名称
float32 score   # 评分
float32 width   # 抓取宽度
float32 depth   # 抓取深度
float32[] rotation_matrix  # 预测抓取在相机坐标系下的旋转矩阵，按行排列 [T_00, T_01, T_02, T_10, T_11, ...]，长度=9x1
float32[] translation  # 预测抓取在相机坐标系下的平移，按行排列 [T_x, T_y, T_z]，长度=3x1