# Submission Evaluator

一个用于评估声音分类任务提交文件的网页应用。

## 功能

- 上传 `submission.csv` 文件（包含 `ID` 和 `TARGET` 列）
- 自动计算 Accuracy 和 F1-Score
- 显示最终得分：**80% × Accuracy + 20% × F1-Score**
- 显示每个类别的详细指标（Precision, Recall, F1-Score）

## 部署到 GitHub Pages

### 方法 1：使用 GitHub Pages（推荐）

1. 将整个 `submission_evaluator` 文件夹推送到 GitHub 仓库
2. 在 GitHub 仓库设置中启用 GitHub Pages
3. 选择 `submission_evaluator` 文件夹作为源
4. 访问 `https://yourusername.github.io/repository/submission_evaluator/`

### 方法 2：作为仓库根目录

1. 将 `submission_evaluator` 文件夹中的内容复制到仓库根目录
2. 在 GitHub 仓库设置中启用 GitHub Pages
3. 选择根目录作为源
4. 访问 `https://yourusername.github.io/repository/`

## 文件结构

```
submission_evaluator/
├── index.html              # 主页面
├── kaggle_test.csv         # 测试数据映射（ID -> 文件名）
├── UrbanSound8K.csv        # 真实标签数据（文件名 -> classID）
└── README.md               # 本文件
```

## 设置步骤

1. **复制参考数据文件**：
   ```bash
   # 从项目根目录运行
   cp Kaggle_Data/metadata/kaggle_test.csv submission_evaluator/
   cp UrbanSound8K.csv submission_evaluator/
   ```

   或者运行提供的设置脚本：
   ```bash
   cd submission_evaluator
   chmod +x setup.sh
   ./setup.sh
   ```

2. **测试本地运行**：
   - 使用 Python 简单 HTTP 服务器：
     ```bash
     cd submission_evaluator
     python3 -m http.server 8000
     ```
   - 在浏览器中访问 `http://localhost:8000`

3. **部署到 GitHub**：
   - 将文件推送到 GitHub 仓库
   - 启用 GitHub Pages
   - 访问生成的 URL

## 使用说明

1. 打开网页应用
2. 点击"选择 CSV 文件"或拖拽 `submission.csv` 文件到上传区域
3. 点击"计算得分"按钮
4. 查看结果：
   - **最终得分**：80% × Accuracy + 20% × F1-Score
   - **Accuracy**：整体准确率
   - **F1-Score**：宏平均 F1 分数
   - **各类别详细指标**：每个类别的 Precision、Recall、F1-Score

## Submission CSV 格式

提交文件必须包含以下列：

```csv
ID,TARGET
0,4
1,5
2,2
...
```

- `ID`: 测试样本的 ID（0 到 1652）
- `TARGET`: 预测的类别 ID（0 到 9）

## 类别映射

- 0: air_conditioner
- 1: car_horn
- 2: children_playing
- 3: dog_bark
- 4: drilling
- 5: engine_idling
- 6: gun_shot
- 7: jackhammer
- 8: siren
- 9: street_music

## 技术说明

- 纯前端实现，无需后端服务器
- 使用原生 JavaScript，无外部依赖
- 支持拖拽上传
- 响应式设计，支持移动设备

## 注意事项

- 确保 `kaggle_test.csv` 和 `UrbanSound8K.csv` 文件在正确的位置
- 如果使用 GitHub Pages，文件大小限制为 100MB
- CSV 文件必须使用 UTF-8 编码

