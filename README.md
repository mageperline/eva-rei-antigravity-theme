# EVA-00 // Rei Ayanami Theme for Antigravity

[English](./README.en.md) | 简体中文

> **零号机深海钴蓝驾驶舱主题** — 为 Antigravity 2.38+（配合 `chuanban-antigravity-theme-patch`）打造的《新世纪福音战士》绫波丽 / NERV 风格全套 UI 皮肤。

![EVA-00 Rei Ayanami Theme Preview](./assets/preview-main.png)

---

## ✨ 主题特性（Features）

| 模块 | 视觉设计与交互细节 |
|---|---|
| **左栏装甲（EVA-00 Deck）** | 深钴哑光金属漆面、双道冰蓝右沿装甲接缝、左下角 `NERV // UNIT-00 DECK` 铭文与左上角呼吸红光 **NERV** 水印 |
| **插入栓选中条（`PLUG-00`）** | 当前活跃会话/项目独享斜切红色 `PLUG-00` 插入栓锁扣 + 周期性扫描光束，运行中自动切换 **NERV 橙红警戒色** |
| **双八边形 A.T. Field 额度环** | 4 层同心正八边形力场进度环（`每周` / `5小时`）+ 八向辐射角线 + 错相 `1.7s` 扩散涟漪，外框统一 `10px` EVA 切角 |
| **斜切毛玻璃指挥舱（打字栏）** | 左红右蓝 6 边切角边框 + 高透深海毛玻璃内芯 + 四角 L 型 HUD 准星角标；待机显示 `UNIT-00 // COMMAND INPUT`，生成中切换 `EMERGENCY // PROCESSING` |
| **MAGI 三核遥测 & 警戒中止** | 底部遥测胶囊嵌入动态 `MAGI` 三核菱形指示器；中止按钮带红黑流动斜纹警戒带与 `NERV 中止` 标识 |
| **壁纸切换器 & 透光调节** | 内置多套零号机 / 绫波丽壁纸（默认 **零号抱偶**），可在 **设置 → 外观** 内一键切换壁纸或拖动 `15%–85%` 透光滑块 |
| **高亮壁纸可读性护航** | 双端纯透明文字滚动淡出（不遮黑壁纸）、深钴磨砂 Markdown 表格/提示框/代码卡、`inline-pill` 文件芯片、解除遮暗的锐利 **EVA 菱形** 轮次导航 |

---

## 📦 目录结构（Repository Layout）

```text
eva-rei-antigravity-theme/
├── theme/
│   ├── custom.css           # 核心 EVA-00 主题样式（含菱形导航、切角、毛玻璃与作战联动）
│   ├── custom.js            # 四层正八边形 A.T. Field 构建器、壁纸选择器与运行状态联动
│   └── config.eva00.json    # 配套深海钴蓝配色变量与模块开关配置
├── scripts/
│   ├── install.ps1          # Windows 一键安装脚本（自动备份原有配置并合并参数）
│   └── install.sh           # macOS / Linux 一键安装脚本
├── assets/
│   ├── preview-main.png     # 实机运行截图
│   ├── nerv-logo.png        # NERV 徽标素材
│   └── rei-plush-bg.jpg     # 默认壁纸原图
├── LICENSE
└── README.md
```

---

## 🚀 快速安装（Installation）

### 前置条件
- 已安装 **Antigravity**（2.38+）并启用 `chuanban-antigravity-theme-patch`（用户自定义样式目录位于 `~/.gemini/antigravity/theme-patch/user/`）。

### 方式一：一键脚本安装（推荐）

**Windows（PowerShell）**
```powershell
git clone https://github.com/mageperline/eva-rei-antigravity-theme.git
cd eva-rei-antigravity-theme
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

**macOS / Linux**
```bash
git clone https://github.com/mageperline/eva-rei-antigravity-theme.git
cd eva-rei-antigravity-theme
bash ./scripts/install.sh
```

> 脚本会自动备份你原有的 `custom.css`、`custom.js`、`config.json`（带时间戳后缀 `.bak-*`），复制主题文件，并在保留你现有语言/上下文设置的前提下自动开启 `customCss`、`customJs` 与 `darkThemeVars`。若 Antigravity 正在运行，约 3 秒内热更新生效。

### 方式二：手动安装

1. 将 `theme/custom.css` 与 `theme/custom.js` 复制到：
   - Windows: `%USERPROFILE%\.gemini\antigravity\theme-patch\user\`
   - macOS / Linux: `~/.gemini/antigravity/theme-patch/user/`
2. 打开同目录下的 `config.json`，确保开启：
   ```json
   "modules": {
     "customCss": true,
     "customJs": true
   }
   ```
3. 将 `theme/config.eva00.json` 中的 `darkPreset` 与 `darkThemeVars` 合并进你的 `config.json`（推荐配合暗色模式）。

---

## 🎨 使用与自定义

- **切换壁纸 / 调整透光率**：打开 Antigravity **设置 → 外观**，在 `EVA-00 // 绫波丽壁纸` 面板中选择壁纸或拖动透光滑块。
- **卸载还原**：直接删除 `~/.gemini/antigravity/theme-patch/user/` 下的 `custom.css`、`custom.js`，或将 `.bak-*` 备份文件改名还原即可。

---

## 📄 开源协议与声明（License & Disclaimer）

- 本项目中的 CSS / JS 主题代码与安装脚本基于 **MIT License** 开源。
- 《新世纪福音战士》（Neon Genesis Evangelion）、绫波丽（Rei Ayanami）、零号机（EVA-00）、NERV 等相关角色与标识版权归属 **khara / GAINAX** 原作方所有，本项目仅用于个人桌面美化与学习交流。
