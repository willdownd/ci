# 🏺 Porcelain Art Explorer ｜ 瓷艺探索者

> 基于 **深度学习（CycleGAN）** 与 **Flutter** 的青花瓷生成与文化科普跨平台 APP（Android / iOS / HarmonyOS）

瓷艺探索者是一款融合中国传统青花瓷文化与现代 AI 技术的移动应用。项目将 **文化科普、AI 生成创作、文创设计与商城展示** 结合起来，让用户以低门槛参与青花瓷文化的学习、创作与再设计。

---

## ✨ Features｜核心功能

- 🔐 **登录与开屏**：白蓝主色调，融入青花瓷元素，提供便捷安全的登录体验  
- 🏠 **主页探索**：青花瓷文化与功能入口汇总，适合初学者与文化爱好者  
- 🎨 **AI 创作（核心）**：上传线稿/草图，生成青花瓷风格图像，可多次调整直至满意  
- 👗 **青花瓷风格服饰**：上传服饰图像，生成青花瓷样式服饰效果  
- 🛒 **商城展示**：青花瓷、青花服饰、文创产品展示，支持工作室合作对接  
- 📚 **陶瓷科普**：介绍瓷器种类、制作工艺等内容（可扩展社区交流）

---

## 🖼️ Screenshots｜界面截图

> 请将截图按以下路径放入仓库（建议 png/jpg）。若图片名不同，请同步修改 README 中的路径。

### 🔐 登录界面（2 张）
<p align="center">
  <img src="docs/images/login/login1.png" width="45%" />
  <img src="docs/images/login/login2.png" width="45%" />
</p>

### 🏠 主页（3 张）
<p align="center">
  <img src="docs/images/home/home1.png" width="30%" />
  <img src="docs/images/home/home2.png" width="30%" />
  <img src="docs/images/home/home3.png" width="30%" />
</p>

### 🎨 创作（3 张）
<p align="center">
  <img src="docs/images/create/create1.png" width="30%" />
  <img src="docs/images/create/create2.png" width="30%" />
  <img src="docs/images/create/create3.png" width="30%" />
</p>

### 🛒 商城（3 张）
<p align="center">
  <img src="docs/images/shop/shop1.png" width="30%" />
  <img src="docs/images/shop/shop2.png" width="30%" />
  <img src="docs/images/shop/shop3.png" width="30%" />
</p>

---

## 🧠 Tech Stack｜技术栈

### 客户端（App）
- **Dart**
- **Flutter**
- 一套代码多端运行：Android / iOS / HarmonyOS

### AI / 模型
- **Python**
- **PyTorch**
- **CycleGAN**（无监督风格迁移）
- 图像预处理与数据构建（彩色图、线稿图等）

---

## 🤖 AI Generation Pipeline｜AI 生成流程

1. 用户上传 **线稿/草图** 或 **服饰图片**  
2. 图像预处理（尺寸、格式、颜色空间、归一化等）  
3. CycleGAN 进行无监督风格迁移/生成  
4. 输出 **青花瓷风格图像** 或 **青花瓷风格服饰效果**  
5. 用户可重复调整与多次生成以获得更满意结果  

---

## 🚧 Challenges & Solutions｜难点与突破

### 1) 青花瓷内容的准确性与深度
**问题**：团队非青花瓷专业研究者，科普内容依赖公开资料，可能存在准确性与深度不足。  
**思路**：与青花瓷专家、文化学者、博物馆合作校验内容；提供可信来源链接，提升权威性。

### 2) 数据处理与模型生成效果
**问题**：线稿与彩色图分布差异大，训练与生成稳定性要求高。  
**思路**：数据清洗与分类、构建合适的数据域；基于 CycleGAN 网络结构进行训练与效果迭代优化。

---

## 🌟 Innovation｜创新点

- 📱 **三系统应用**：Flutter + Dart 实现 Android / iOS / 鸿蒙统一开发  
- 🎨 **青花瓷生成**：传统美学与 AI 结合，“几笔线条”生成青花瓷花纹  
- 👗 **文创制作**：将 AI 生成花纹应用于服饰与文创产品设计，并结合商城展示  
- 📚 **陶瓷科普**：在 App 中加入器型/工艺等内容，助力文化传播

---

## 🎯 Social Value｜社会价值

- 📚 **文化教育**：提升大众对青花瓷文化的了解  
- 🏺 **文化传承与保护**：推动传统工艺在数字时代的传播与关注  
- 🎨 **创意与艺术**：鼓励用户创作，促进艺术与技术交汇  
- 🏭 **创意产业发展**：为艺术家/设计师提供展示与推广渠道

---
## 🚀 Quick Start｜快速开始

> 以下命令为「仓库标准结构」写法：  
> - Flutter 客户端代码放在 `app/`  
> - AI（PyTorch/CycleGAN）代码放在 `ai/`  
> 如果你的实际目录名不同，把 `app` / `ai` 改成你仓库里的真实文件夹名即可。

---

### 📱 App（Flutter）

```bash
# 进入 Flutter 项目目录
cd app

# 安装依赖
flutter pub get

# 运行（默认连接真机或模拟器）
flutter run

