<div align="center">

<img src="assets/veyra-app-icon.png" alt="KinoLens Logo" width="112" />

# KinoLens

**Windows 实时 GPU 视频画质增强 · AI 补帧 · 离线游戏字幕 HUD**

<p>
  <a href="https://github.com/NanChen042/KinoLens/releases/latest">
    <img src="https://img.shields.io/badge/%E2%AC%87_%E7%AB%8B%E5%8D%B3%E4%B8%8B%E8%BD%BD_KinoLens_%E6%9C%80%E6%96%B0%E5%AE%89%E8%A3%85%E7%89%88_(Setup.exe)-FF6B2C?style=for-the-badge&logo=windows11&logoColor=white" alt="立即下载 KinoLens 最新安装版 (Setup.exe)" />
  </a>
</p>

<p>
  <a href="https://github.com/NanChen042/KinoLens/releases">📦 全部历史版本 (Releases)</a>
  &nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="https://github.com/NanChen042/KinoLens/issues">🐛 问题反馈 (Issues)</a>
  &nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="README_EN.md">🌐 English</a>
  &nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="LICENSE">📜 GPL-3.0</a>
</p>

<p>
  <b>当前版本：<code>2.2.7</code></b> · Windows 11 x64 · DirectX 12 · NVIDIA &amp; AMD · 更新日期：<b>2026-12-26</b>
</p>

<sub>原 <b>VeyraMod</b>，现正式更名为独立品牌 <b>KinoLens</b> · 基于开源项目 Veyra 与 LocalizationPlus 修改整合</sub>

</div>

> [!NOTE]
> **品牌更名与开源声明**：本项目原名为 **`VeyraMod`**，自 **`v2.2.6.3`** 起正式更名为独立品牌 **`KinoLens`**（仓库同步更名为 [`NanChen042/KinoLens`](https://github.com/NanChen042/KinoLens)，不再使用 `-mod` 后缀）。本项目基于原作者 **Likely7**（[`Likely7/Veyra-NRVideo`](https://github.com/Likely7/Veyra-NRVideo)）与 **liusihang**（[`liusihang/Veyra-LocalizationPlus`](https://github.com/liusihang/Veyra-LocalizationPlus)）的开源代码修改整合，严格遵循 **GNU GPL v3.0** 协议，与原作者无官方隶属关系。
>
> **老用户无缝迁移**：直接下载并运行 `KinoLens-2.2.7-win64-Setup.exe`，安装器会自动保留旧版 `KinoLens` 或同盘迁移原 `D:\Game\VeyraMod`（或 `{localappdata}\Programs\VeyraMod`）中已导入的 `runtime/`、`GameSub/` 与全部个人配置，**无需重新下载 3 GB 运行库与四库字幕**。

---

## ⬇ 快速下载与上手

> [!TIP]
> 👉 **[点这里前往最新 Release 下载 `KinoLens-Setup.exe`（约 85 MB，新装 / 迁移升级通用）](https://github.com/NanChen042/KinoLens/releases/latest)** — 现代单卡片中文安装向导，有 D 盘默认装到 `D:\Game\KinoLens`；**从原 `VeyraMod` 或旧版 `KinoLens` 升级时直接双击运行，自动迁移/保留已导入的运行库、四库字幕与全部个人配置**。

### 第一步：选择安装包格式

| 文件名 | 约大小 | 适用人群与说明 |
| --- | --- | --- |
| **`KinoLens-<版本>-win64-Setup.exe`**（**主推**） | ~85 MB | **新装与覆盖升级首选**：现代单卡片中文向导，自动创建桌面/开始菜单快捷方式；升级与原 VeyraMod 迁移均自动保留 `runtime/`、`GameSub/` 与个人配置。 |
| **`KinoLens-<版本>-win64-update-patch.zip`** | ~40 MB | **便携版增量补丁**（可选）：仅含主程序、QML 与着色器，适合习惯手动覆盖的便携目录用户。 |
| **`KinoLens-<版本>-win64-portable.zip`** | ~110 MB | **免安装便携完整包**（可选）：解压到任意可写目录，运行 `veyra_qml_ui.exe` 即可。 |

---

### 第二步：按需补充显卡 AI 运行库与离线四库字幕（三选一，导入一次永久保留）

因开源 CI 构建不直接打包闭源显卡运行库（`runtime/`）与 ~3 GB 四库离线字幕库（`GameSub/`），请按需求任选一种方案：

- **情况 1 · 只用基础功能**（本地视频、采集卡播放、FSR 超分、调色、普通字幕）：
  - **除了 `Setup.exe` 什么都不用多下**，装完直接用。
- **情况 2 · 开启满血 AI 补帧与画质**（NVIDIA DLSS / VFG 补帧丝滑 / NR / XeSS，**无需**四库语音字幕）：
  - 按显卡下载 **1 个标准运行库包**，解压后在软件内一键导入：
    - **NVIDIA 显卡**：[`Veyra-2.2.7-NVIDIA-win64-portable.zip`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.7/Veyra-2.2.7-NVIDIA-win64-portable.zip)
    - **AMD 显卡**：[`Veyra-2.2.7-AMD-win64-portable.zip`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.7/Veyra-2.2.7-AMD-win64-portable.zip)
- **情况 3 · 全都要**（满血 AI 补帧画质 + GTA 6 电台 / 歌词 / 路人 / 警频完整四库中英字幕）：
  - **无需再下上面的标准包**，按显卡下载对应 **双分卷完整包（共 2 个文件）** 到同一文件夹，用 7-Zip / Bandizip 右键解压 `.zip.001` 后一键导入，一次全齐：
    - **NVIDIA 完整四库包**：[`分卷 1 (.zip.001)`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.7/Veyra-2.2.7-NVIDIA-win64-portable-RadioSub.zip.001) · [`分卷 2 (.zip.002)`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.7/Veyra-2.2.7-NVIDIA-win64-portable-RadioSub.zip.002)
    - **AMD 完整四库包**：[`分卷 1 (.zip.001)`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.7/Veyra-2.2.7-AMD-win64-portable-RadioSub.zip.001) · [`分卷 2 (.zip.002)`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.7/Veyra-2.2.7-AMD-win64-portable-RadioSub.zip.002)
  - *（已导入 `2.2.5` / `2.2.6` 运行库或四库包的老用户可直接复用，软件启动时会自动迁移兼容 `GameSub` 更新器脚本，无需重复下载；如需补充新增军方语音，也可前往 [`Veyra-LocalizationPlus v2.2.5.2`](https://github.com/liusihang/Veyra-LocalizationPlus/releases/tag/v2.2.5.2) 获取 64 MB 增量升级包。）*

#### 导入方法与避坑提示
1. **一键自动导入**：打开 KinoLens → **设置 → 组件与许可 → 选择目录导入…**，选中刚刚解压好的文件夹。软件会自动识别内部的 `runtime/`（含 `app\runtime\`）、`runtime_local/` 与 `GameSub/`，自动执行 `prepare_resources` 解包并补齐 `update-version.json`，重启后即可删除临时下载压缩包释放磁盘空间。
2. **采集卡四库字幕权限提示**：若采集卡画面正常但四库字幕提示「当前片源没有可匹配的 PCM 音频」，请打开 Windows **设置 → 隐私和安全性 → 麦克风**，开启「**允许桌面应用访问你的麦克风**」后重启软件即可（Windows 将采集卡音频归类为录音设备）。
3. **后台静默自动更新**：KinoLens 启动后自动检查 `NanChen042/KinoLens` 新版本，默认在后台静默下载（支持 HTTP `Range` 断点续传、镜像回退与全文件 SHA-256 校验），下载就绪后顶部常驻提示 **「立即重启」**，一键静默覆盖升级并永久保留已导入的 `runtime/` 与 `GameSub/`。

<details>
<summary>查看手动目录结构对照（仅手动拷贝用户需要）</summary>

```text
D:\Game\KinoLens\
├── veyra_qml_ui.exe        ← 主程序（升级仅替换主程序、qml、shaders 与依赖 DLL）
├── qml/
├── shaders/
├── runtime/                ← 显卡 AI 运行库（升级/迁移自动保留）
└── GameSub/                ← 四库离线语音字幕库（升级/迁移自动保留）
```

</details>

---

## 界面预览与实机效果

<p align="center">
  <img src="docs/images/veyramod/home-light.png" alt="KinoLens 首页（浅色纸白主题）" width="49%">
  &nbsp;
  <img src="docs/images/veyramod/home-dusk.png" alt="KinoLens 首页（日落深靛紫主题）" width="49%">
</p>

<p align="center"><sub>浅色纸白与日落双主题首页 · Liquid Glass 悬浮顶栏 · 6 组全局强调色实时切换</sub></p>

<p align="center">
  <img src="docs/images/veyramod/gamesub-hud-showcase.png" alt="KinoLens 四库字幕 HUD 实机渲染" width="100%">
</p>

<p align="center"><sub>KinoLens 定制四库字幕 HUD（内置 <code>Hud.qml</code> 原生渲染）：深色毛玻璃警情面板 · 调度/空中/军方徽章 · 透明暖色动态歌词与进度条</sub></p>

<p align="center">
  <img src="docs/images/veyramod/pro-fg-light.png" alt="KinoLens 专业模式（实时播放、补帧与去除重复帧）" width="100%">
</p>

<p align="center"><sub>专业模式工作台 · 实时帧率与上屏遥测 · 外置「识别 30 帧主机游戏（去除重复帧）」与补帧丝滑控制</sub></p>

<p align="center">
  <img src="docs/images/veyramod/settings-look-light.png" alt="KinoLens 设置与外观定制" width="100%">
</p>

<p align="center"><sub>无边框设置面板 · 界面配色与主题强调色 · 一键导入组件与「存储统计 / 清理缓存 / 恢复出厂」</sub></p>

<details>
<summary>展开查看动态演示与 2.2.5 底层实测对比</summary>

<br>

<p align="center">
  <a href="assets/veyra-2.0.0-promo.mp4">
    <img src="assets/veyra-2.0.0-promo.webp" alt="实时超分与补帧效果演示（点击查看高清 MP4 视频）" width="100%">
  </a>
</p>

<p align="center"><sub>实时超分与补帧动态演示（点击画面打开内置高清视频 <code>assets/veyra-2.0.0-promo.mp4</code>）</sub></p>

<p align="center">
  <img src="docs/images/2.2.5/vfg-221-fgsmooth-benchmark.png" alt="补帧丝滑 50ms 掉帧补位与切效停顿实测" width="49%">
  &nbsp;
  <img src="docs/images/2.2.5/hud-and-subtitle-hold-225.png" alt="实时 HUD 锁定与游戏字幕防拖影重构对比" width="49%">
</p>

<p align="center"><sub>底层管线实测：补帧丝滑（<code>fgSmooth</code>）与切效提速（左） · D3D12 交换链内 HUD 锁定与字幕防拖影对比（右）</sub></p>

</details>

---

## 核心特性与最新更新

### KinoLens 专属特性
- **品牌独立与数据隔离**：全部数据、缓存、截图、录制与开机自启键均独立存储（`%LOCALAPPDATA%\KinoLens`、`runtime_local/user-data-kinolens`、`Pictures/KinoLens`、`Videos/KinoLens`），并自动平滑迁移原 `VeyraMod` 配置与媒体库。
- **全新视觉与交互打磨**：钛金属光学镜头图标（全 `16–256px` 矢量导出）、现代单卡片中文安装向导、Liquid Glass 悬浮顶栏、无边框专业工作台、灰度抗锯齿字体、6 组主题强调色、窗口尺寸记忆与「存储统计 / 清理缓存 / 恢复出厂设置」。
- **内置定制 GameSub HUD**：优先使用 KinoLens 内置精修歌词与毛玻璃警频 HUD，导入或更新离线字幕包不会覆盖自定义样式，同时完全兼容用户放入 `GameSub/ui/hud-layout.json` 的自定义布局。
- **聚焦常用片源**：保留本地视频、采集卡、屏幕捕获、IPTV / M3U8 列表切台、极简 / 专业列表 / 调色全管线，精简冗余推广与赞助入口。

### 最新更新 · `2.2.7`
- **完整融合上游 Veyra `v2.2.7` 核心升级**：
  - **B站 / YouTube / Twitch 在线直连增强与补帧后弹幕叠加**：在「播放地址 / 网络」窗口直接粘贴视频或直播链接即可接入原生 D3D12 超分、降噪与补帧管线；实时弹幕与聊天在补帧输出后独立合成不干扰光流；支持清晰度 / HDR 切换、YouTube 4K HDR 403 多路回退与并行音轨起播提速、失败一键重试，以及 Windows DPAPI 记住上次网络源（`#720`）；设置页新增「在线视频平台」分类。
  - **全屏录制、G-SYNC 显示兼容与 HDR 叠加升级**：全屏录制中切回窗口自动保持 HDR 与目标分辨率状态避免中断录制，加固 `LiveRecorder` 分段交接与 NVENC 会话切换；修复 `#707` G-SYNC 移动鼠标反复黑屏（NVIDIA 电源策略三档 + 300ms 浮层防抖）；新增全局 HDR 界面叠加亮度 `100–500 nits`（`#602`，并与 KinoLens 逐层 GameSub 亮度融合）；录制计时浮窗支持拖动并记住偏移（`#716`）。
  - **采集、解码、调度与稳定性修复**：高精度可等待定时唤醒（`#628`）；慢速 USB 采集音频漂移修正（`#694`）；AMD VFG 区域缓存修复与无 DML 桩兼容（`#696`/`#701`）；虚拟摄像头 stdout 隔离探测防列表为空（`#695`/`#721`/`#723`/`#725`）；1080i H.264 场序识别修复（`#719`）；采集 GPU 超时安全恢复（`#704`）。
  - **界面、GameSub 与 11 语全覆盖**：全屏底部实时超分/补帧快捷控制与性能面板（`#652`）；GameSub `#708` 标准输出排空与有界自动恢复（启动自动迁移兼容 2.2.5 / 2.2.6 更新器脚本）；非固定播放列表独立顶层窗口（`#569`）；非 RTX 显卡超分回退修复（`#637`）；新增波兰语（Polski）共 11 种语言完整本地化（`#666`/`#712`，合并保留 KinoLens 定制词条共 5,221 条）；专业模式仪表高度迟滞（`#548`）。
- **完整保留 KinoLens 全部专属特性**：
  - 完整保留 `KinoLens` 独立品牌与原作者致谢（Likely7 / liusihang）、方案 B 单卡片中文安装器与 `VeyraMod` 自动迁移、后台静默自动更新与 HTTP `Range` 续传、启动音乐（`StartupMusic`）、独立日落 `wordmark-dusk` / `DuskIntro`、极简 `VToast` / `VMenu` / `VSelect` 浮层以及内置精修四库毛玻璃 HUD。

<details>
<summary>查看历史版本更新 · 2.2.6.3</summary>

- **正式更名为独立品牌 `KinoLens`（原 `VeyraMod`）**：
  - 全面更新窗口标题、开场动画、主页、关于页、弹窗、CI 构建产物、安装包、默认安装路径（`D:\Game\KinoLens`）与用户数据目录（`user-data-kinolens`），版本号去掉 `-mod` 后缀；
  - **原 `VeyraMod` 老用户无缝迁移**：安装器自动检测本机 `D:\Game\VeyraMod`（或 `{localappdata}\Programs\VeyraMod`）并同盘秒级迁移 `runtime/`、`GameSub/` 与个人配置；主程序启动时亦自动迁移旧配置并清理旧 `VeyraMod` 开机自启项；
  - **完整保留原作者致谢**：首页、关于页、安装器底部、`NOTICE.md`、`THIRD_PARTY_NOTICES.md` 与中英文 `README` 均明确标注原名 `VeyraMod` 及上游开源作者 **Likely7** 与 **liusihang**。
- **全新现代极简单卡片安装包（方案 B）**：
  - 移除旧版默认光盘盒图标与多页向导，改为无缝纯白标题栏 `540×380` 居中大卡片（钛金属镜头图标 + 橙色主按钮 + 可折叠「自定义安装选项 ∨」抽屉 + 自动检测升级/迁移提示）。
- **静默后台自动更新 + 断流自动续传**：
  - 启动检测到新版本后默认在后台静默下载并校验（可在 **设置 → 关于 → 后台自动下载更新** 开关控制），新增 **HTTP `Range` 自动断点续传** 与实时网速显示，就绪后顶部常驻提示 **「立即重启」**，一键静默覆盖并自动重启。

</details>

<details>
<summary>查看历史版本更新 · 2.2.6.2-mod</summary>

- **软件内自动更新可靠性彻底修复**：
  - **独立硬超时看门狗**：为校验清单获取新增 **8 秒**独立 `QTimer` 硬超时（镜像超时自动切回 GitHub 直连，直连超时自动跳过清单进入安装包下载并保留 PE 头校验），为安装包下载新增 **20 秒无数据**看门狗（每收到数据自动续期），解决 Qt 6.8.3 + Schannel 经代理重定向时永久卡死在「正在获取校验清单…」的问题；
  - **隔离下载连接池，修复取消后重下无效**：更新下载改用独立 `downloadNetwork_`，每次重下、取消、超时或镜像回退都会清理连接/访问缓存并重建实例，关闭 HTTP/2 复用（`Http2AllowedAttribute = false`）并加入 `downloadGeneration_` 世代保护，彻底避免复用被中止的异常通道；
  - **完整诊断日志与检查反馈**：补全 `[auto-update]` 全生命周期日志；手动在「设置 → 关于」点「检查」发现新版本时新增 `VToast` 提示反馈。
- *（从 `2.2.5.3-mod` 及更早版本直接覆盖升级即可，已完整包含 `2.2.6.1-mod` 融合的上游 Veyra `v2.2.6`、LocalizationPlus `v2.2.6.1` 警情修复与启动音乐等全部功能，自动保留已导入运行库、四库字幕与个人设置。）*

</details>

<details>
<summary>查看历史版本更新 · 2.2.6.1-mod</summary>

- **完整融合上游 Veyra `v2.2.6` 核心升级**：
  - **VFG 补帧 DirectML 图构建与 AMD SM 6.6 加速**：新增 `VfgDmlGraphBuilder` 与 5 个 SM 6.6 着色器（修复无 AMD DML SDK 环境的 CI `#else` 存根签名），进一步提升 AMD/Intel/NVIDIA 兼容与吞吐效率；
  - **GTA 6 HUD 与小地图保护**：新增 `HudLockVfgLayout` / `HudLockVfgCompose` 补帧保护管线与独立标注；
  - **IPTV / M3U / M3U8 频道列表与切台**：播放地址与播放列表支持导入本地/网络 M3U/M3U8 列表（自动区分 HLS 直播流与 IPTV 频道表），播放列表支持频道图标、分组字幕与快捷切台；
  - **采集配置档（Capture Profiles）**：采集卡对话框新增「采集配置」分组，支持一键保存、覆盖保存、切换与删除设备/格式/色彩/音频配置；
  - **录制暂停与独立状态指示器**：新增录制暂停/恢复与全屏独立 `RecordingIndicator`（不进入 D3D12 画面与字幕叠加）；
  - **专业模式实时码率面板**：重写为「输入 / 视频 / 音频 / 预览」布局，直显视频编码、总码率与音频采样规格。
- **同步合入 LocalizationPlus `v2.2.6.1` 警情修复**：
  - 过期警情报告自动淘汰，静默超过 2 分钟自动重置警情事件（避免旧增援/通缉状态永久残留），并补全增援通知转入状态板前的单测校验。
- **保留 VeyraMod 专属特性与细节改进**：
  - 完整保留 **启动音乐（`StartupMusic`）**、独立日落 `wordmark-dusk` / `DuskIntro`、钛金属镜头图标、`VToast` / `VMenu` / `VSelect` 现代极简浮层与全部个性化设置；
  - 新增超分「直通未生效」原因提示（如 2K 源匹配 2K 目标无需放大时在状态说明中给出明确解释）。

</details>

<details>
<summary>查看历史版本更新 · 2.2.5.3-mod</summary>

- **全新品牌图标与独立日落主题**：全尺寸 `16–256px` 钛金属电影镜头应用图标（浅色 / 深色主页与开场动画同步升级），完整保留日落主题专属的 `wordmark-dusk` 图形与独立开场动画；顶部导航栏统一 `home` 图标并补全悬浮提示与无障碍名称。
- **现代极简浮层与交互重构**：
  - 新增统一极简提示条 `VToast`（替代旧荧光绿提示，支持状态徽标、悬停暂停、单击关闭、整数像素滑入，并自动避让更新横幅与专业模式工具栏）；
  - 重构下拉菜单 `VMenu`、下拉框 `VSelect` 与全局 `ToolTip`：同心圆角不透明浮层、软件渲染轻接触影、取消展开缩放消除中文原生字体变形，放宽说明型菜单最大高度与滚动条可见度，精简「预设与场景方案」去除重复「方案」徽章与双层标题；
  - 首页「继续上次」升级为紧凑自适应交互胶囊，四张启动卡片采用纯色彩过渡（无位移晃动）并消除采集卡按钮双层按压，补齐 `VRise` 入场动画覆盖；
  - 优化「设置 → 外观」：将「两侧背景」移至核心配色之后，标注仅 21:9 / 32:9 超宽带鱼屏生效、压缩圆角预览并在选「黑色」时自动隐藏亮度滑块。
- **核心逻辑与稳定性修复**：
  - **一键导入官方目录后台线程化**：大文件拷贝与 `prepare_resources` 解包移入后台线程，提供实时进度条、防连点保护与专属导入重启提示，消除导入 3 GB 四库包时的主线程假死；
  - **软件内自动更新边界加固**：镜像下载 SHA-256 校验失败自动回退 GitHub 直连重下；正在导出或录制时拦截更新；Windows 改用 `ShellExecuteExW` 正确识别 UAC 取消且不再误退出主程序；
  - **场景方案状态同步**：修复应用 6 套「推荐场景方案」后顶部按钮仍显示「自定义」且菜单无勾选的问题（手动修改任意参数自动恢复「自定义」）；
  - **其余细节修复**：修复 `ProPerfOrbs` 不存在的 `onHasSourceChanged` 信号、导出页 `exp` 顶部胶囊高亮错位、`gameSubHudConfig` 改为带 `NOTIFY` 支持放进 `hud-layout.json` 免重启热识别、`Shape.CurveRenderer` 补齐软件渲染回退与 GPU 重置刷新，以及组件就绪状态改用 `fromManifest` 标记替代 `list.length > 5`。

</details>

<details>
<summary>查看历史版本更新 · 2.2.5.2-mod</summary>

- **社区高价值底层修复合入**：
  - **`#664`** 采集卡预览时钟连续微调时保留 NR/FG 历史，不再无故重置重热身；
  - **`#629`** 冷启动仅对已编译 QML（`*.qml/*.js/*.mjs/qmldir`）计算缓存哈希，跳过 39 MB 字体/图片资源；
  - **`#628`** 录制编码器与 DXGI 呈现同步改用 Windows 高精度可等待定时器（0.25ms / 0.5ms）替代 `Sleep(1)`；
  - **`#630`** 修复 8-bit 4:2:2（YUY2 / UYVY / YVYU）采集卡 DXVA 色度采样位置对齐；
  - **`#627`** 引擎暂停、采集驱动与重连等待改为按需事件唤醒；
  - **`#639` & `#644`** 解锁极简模式全工作区高度上限，同步修复远程游玩 ICE 候选批量序列化。
- **LocalizationPlus 2.2.5.2 整合（`#650`）**：
  - HDR 字幕亮度 9 档可调（100–500 nit，默认 203）；
  - 细黑边清晰字幕、警频军方盾徽与空中单位图标、独立「警用无线电位置 / 详细情报位置」设置与置灰联动；
  - 修复重新上车后字幕恢复延迟、新增环境声过滤实验开关并接入可视化 HUD 布局编辑器（[`hud-layout-editor.html`](qml/Veyra/overlay/hud-layout-editor.html)）。
- **字幕插件深度排查与修复**：
  - 内置 `Hud.qml` 优先加载并兼容用户自定义 `hud-layout.json`；
  - 融合透明无底框暖色歌词（修复中途锁定歌曲时的进度条真实起点比例）与深色毛玻璃警情卡片；
  - 自动生成 `GameSub/update-version.json` 修复插件独立检查更新报错；
  - 延长退出时 `python.exe` 子进程回收超时至 1500ms 消除 Qt 销毁报错，且瞬时 `stale PCM` 抖动不再误清警情面板。

</details>

<details>
<summary>查看历史版本更新 · 2.2.5.1-mod</summary>

- **软件内一键自动更新**：支持 3/4 段版本号（`2.2.5.1-mod`、`2.2.5.2-mod`），内置下载进度条、镜像回退、SHA-256 校验与静默覆盖重启动作；
- **四库自动解包与状态徽章**：导入或启动自动运行 `gamesub.prepare_resources` 还原警频压缩包，`设置 → 组件与许可` 展示实时「显卡库 / 四库字幕」就绪徽章；
- **屏幕捕获与裁剪升级**：一步直达窗口/显示器选择，全局清洗重复显示器名称，补齐多处一键停止/重新裁剪/还原完整画面入口，裁剪工具条支持顶部自由拖拽；
- **交互与体验修复**：修复极简/全屏 90° 旋转只读属性静默失效、设置窗口尺寸即时生效、重做单层 `Canvas` 圆角引导遮罩消除高 DPI 黑线，以及专业模式遥测读数防闪烁锁存。

</details>

---

## 使用要点与系统要求

1. **系统要求**：Windows 11 x64、DirectX 12（需正常安装显卡与采集卡驱动，无需安装 Qt / Python / SDK）。
2. **推荐起步配置**：先确认基础画面与声音正常，再按需开启超分、NR 与补帧。游玩标准版 PS5 30 帧游戏时，60 帧采集建议开启「**60→30（智能兼容）** + **补帧丝滑**」，30 帧采集建议开启「**自动识别帧率**」；全屏模式可获最高效的独立翻转送显。
3. **常用快捷键**（均可在 **设置 → 快捷键** 中自定义）：
   - **增强快捷切换**：`Ctrl+Alt+PgDown / PgUp`（切换预设）、`Ctrl+Alt+G`（补帧倍率）、`Ctrl+Alt+F`（补帧开关）、`Ctrl+Alt+S`（超分开关）、`Ctrl+Alt+N`（NR 开关）、`Ctrl+Alt+C`（原画对比）。
   - **播放与字幕**：`Space`（暂停/继续）、`F`（全屏）、`Tab`（极简/专业切换）、`F7 / F8 / F9`（截图 / 录制 / 即时回放）、`Shift+F7 / F8`（游戏字幕增强开关 / NPC 模式）。
4. **OBS / RTSS 兼容**：与 OBS 游戏采集或小飞机 RTSS 同开时，可在 **设置 → 兼容** 中启用兼容模式，避免画面钩子冲突。

<details>
<summary>展开查看处理管线架构图与进阶说明（列表 / 节点 / 导出）</summary>

```mermaid
flowchart TD
    UI[Qt Quick / QML 界面] --> Bridge[共享 Bridge / 配置 / 会话 / 预设]
    Sources[本地视频 / 采集卡 / 屏幕捕获] --> Source[FrameSource：帧、时间戳、色彩]
    Bridge --> Graph[共享 EnhanceGraph：有效处理链]
    Source --> Graph
    Graph --> Effects[多 NR / 单 SR / 调色 / Video HDR]
    Effects --> Live[实时预览：可选末端补帧]
    Live --> Present[原生 D3D12 视频窗口 + 交换链内 HUD]
    Effects --> Export[列表离线导出 / 截图]
    Export --> Sink[编码封装 / 图片保存]
    Bridge --> Queue[导出队列：每任务配置快照]
    Queue --> Export
```

- **列表模式**：提供画质、补帧、色彩、声音、显示 5 个面板；支持最多 4 层独立 NR（RTX 20–50 SF310.9.16 / RTX 50 原版 / AMD RX 7000–9000 实验）及 **NR 全局保护区域**（保护 HUD 与内嵌字幕区域不被过度降噪）。
- **节点模式**：可右键自由连线编排 NR 与调色相对超分的位置（光流输入后共享、超分单实例、补帧固定末端）；节点模式仅用于实时预览，**不支持离线导出**，导出前请切回列表确认效果。
- **离线导出**：切回列表确认画质后可在导出页队列批量裁剪导出 MP4 / MKV，支持多音轨与内嵌字幕保留；**设置 → 关于** 可随时查看诊断日志路径 `logs/veyra-qml.log`。

</details>

---

## 开源许可与原作者致谢

- **KinoLens（原 VeyraMod）** 是基于以下优秀开源项目修改整合的独立衍生版本，**特此向原作者与社区贡献者致以诚挚感谢**（本项目与原作者无任何官方隶属关系）：
  - [**Likely7/Veyra-NRVideo**](https://github.com/Likely7/Veyra-NRVideo)（原作者 **Likely7** 及贡献者）— 核心 D3D12 实时 GPU 视频增强引擎、AI 补帧管线与 Qt Quick 框架；
  - [**liusihang/Veyra-LocalizationPlus**](https://github.com/liusihang/Veyra-LocalizationPlus)（原作者 **liusihang / Richard Lew** 及贡献者）— GameSub 四库离线声纹字幕与 HUD 生态；
  - [**Phosphor Icons v2.1.1**](https://phosphoricons.com/)（MIT License）— 界面矢量图标集。
- 本项目继续遵循 **GNU General Public License v3.0** 协议开源发布（详见 [LICENSE](LICENSE)、[NOTICE.md](NOTICE.md) 与 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)），**按“现状”提供，不作任何担保**。
- 闭源显卡运行库与离线媒体库与本仓库源码分离，对外分发时请保留许可证与声明文件并遵守相应组件再分发条款；开发者文档入口见 [docs/README.md](docs/README.md)、[docs/DEVELOPMENT.md](docs/DEVELOPMENT.md) 与 [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)。
