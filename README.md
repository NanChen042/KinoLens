<div align="center">

<img src="assets/veyra-app-icon.png" alt="VeyraMod Logo" width="112" />

# VeyraMod

**Windows 实时 GPU 视频画质增强 · AI 补帧 · 离线游戏字幕 HUD**

<p>
  <a href="https://github.com/NanChen042/VeyraMod/releases/latest">
    <img src="https://img.shields.io/badge/%E2%AC%87_%E7%AB%8B%E5%8D%B3%E4%B8%8B%E8%BD%BD_VeyraMod_%E6%9C%80%E6%96%B0%E5%AE%89%E8%A3%85%E7%89%88_(Setup.exe)-FF6B2C?style=for-the-badge&logo=windows11&logoColor=white" alt="立即下载 VeyraMod 最新安装版 (Setup.exe)" />
  </a>
</p>

<p>
  <a href="https://github.com/NanChen042/VeyraMod/releases">📦 全部历史版本 (Releases)</a>
  &nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="https://github.com/NanChen042/VeyraMod/issues">🐛 问题反馈 (Issues)</a>
  &nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="README_EN.md">🌐 English</a>
  &nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="LICENSE">📜 GPL-3.0</a>
</p>

<p>
  <b>当前版本：<code>2.2.5.3-mod</code></b> · Windows 11 x64 · DirectX 12 · NVIDIA &amp; AMD · 更新日期：<b>2026-12-16</b>
</p>

<sub>独立定制发行版 · 基于开源项目 Veyra 与 LocalizationPlus 深度整合与重构</sub>

</div>

---

## ⬇ 快速下载与上手

> [!TIP]
> 👉 **[点这里前往最新 Release 下载 `VeyraMod-Setup.exe`（约 85 MB，新装 / 升级通用）](https://github.com/NanChen042/VeyraMod/releases/latest)** — 全中文安装向导，有 D 盘默认装到 `D:\Game\VeyraMod`；**老用户升级也直接双击覆盖安装，自动保留已导入的运行库、四库字幕与全部个人配置**。

### 第一步：选择安装包格式

| 文件名 | 约大小 | 适用人群与说明 |
| --- | --- | --- |
| **`VeyraMod-<版本>-win64-Setup.exe`**（**主推**） | ~85 MB | **新装与覆盖升级首选**：全中文向导，自动创建桌面/开始菜单快捷方式；覆盖升级自动保留 `runtime/`、`GameSub/` 与个人配置，省去手动解压。 |
| **`VeyraMod-<版本>-win64-update-patch.zip`** | ~40 MB | **便携版增量补丁**（可选）：仅含主程序、QML 与着色器，适合习惯手动覆盖的便携目录用户。 |
| **`VeyraMod-<版本>-win64-portable.zip`** | ~110 MB | **免安装便携完整包**（可选）：解压到任意可写目录，运行 `veyra_qml_ui.exe` 即可。 |

---

### 第二步：按需补充显卡 AI 运行库与离线四库字幕（三选一，导入一次永久保留）

因开源 CI 构建不直接打包闭源显卡运行库（`runtime/`）与 ~3 GB 四库离线字幕库（`GameSub/`），请按需求任选一种方案：

- **情况 1 · 只用基础功能**（本地视频、采集卡播放、FSR 超分、调色、普通字幕）：
  - **除了 `Setup.exe` 什么都不用多下**，装完直接用。
- **情况 2 · 开启满血 AI 补帧与画质**（NVIDIA DLSS / VFG 补帧丝滑 / NR / XeSS，**无需**四库语音字幕）：
  - 按显卡下载 **1 个标准运行库包**，解压后在软件内一键导入：
    - **NVIDIA 显卡（764 MiB）**：[`Veyra-2.2.5-NVIDIA-win64-portable.zip`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.5/Veyra-2.2.5-NVIDIA-win64-portable.zip)
    - **AMD 显卡（942 MiB）**：[`Veyra-2.2.5-AMD-win64-portable.zip`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.5/Veyra-2.2.5-AMD-win64-portable.zip)
- **情况 3 · 全都要**（满血 AI 补帧画质 + GTA 6 电台 / 歌词 / 路人 / 警频完整四库中英字幕）：
  - **无需再下上面的标准包**，按显卡下载对应 **双分卷完整包（共 2 个文件）** 到同一文件夹，用 7-Zip / Bandizip 右键解压 `.zip.001` 后一键导入，一次全齐：
    - **NVIDIA 完整四库包（2.94 GiB）**：[`分卷 1 (.zip.001)`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.5/Veyra-2.2.5-NVIDIA-win64-portable-RadioSub.zip.001) · [`分卷 2 (.zip.002)`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.5/Veyra-2.2.5-NVIDIA-win64-portable-RadioSub.zip.002)
    - **AMD 完整四库包（3.12 GiB）**：[`分卷 1 (.zip.001)`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.5/Veyra-2.2.5-AMD-win64-portable-RadioSub.zip.001) · [`分卷 2 (.zip.002)`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.5/Veyra-2.2.5-AMD-win64-portable-RadioSub.zip.002)
  - *（可选：若已导入 2.2.5 四库并希望补充 2.2.5.2 新增的 209 条军方语音，可前往 [`Veyra-LocalizationPlus v2.2.5.2`](https://github.com/liusihang/Veyra-LocalizationPlus/releases/tag/v2.2.5.2) 获取 64 MB 增量升级包或单独四库包。）*

#### 导入方法与避坑提示
1. **一键自动导入**：打开 VeyraMod → **设置 → 组件与许可 → 选择目录导入…**，选中刚刚解压好的文件夹。软件会自动识别内部的 `runtime/`（含 `app\runtime\`）、`runtime_local/` 与 `GameSub/`，自动执行 `prepare_resources` 解包并补齐 `update-version.json`，重启后即可删除临时下载压缩包释放磁盘空间。
2. **采集卡四库字幕权限提示**：若采集卡画面正常但四库字幕提示「当前片源没有可匹配的 PCM 音频」，请打开 Windows **设置 → 隐私和安全性 → 麦克风**，开启「**允许桌面应用访问你的麦克风**」后重启软件即可（Windows 将采集卡音频归类为录音设备）。
3. **后续软件内一键升级**：VeyraMod 启动后自动检查本仓库新版本，支持 3/4 段版本号（如 `2.2.5.3-mod`），检测到更新后可在顶部提示条或 **设置 → 关于** 一键自动下载安装（支持镜像回退与 SHA-256 校验，升级后永久保留已导入的 `runtime/` 与 `GameSub/`）。

<details>
<summary>查看手动目录结构对照（仅手动拷贝用户需要）</summary>

```text
D:\Game\VeyraMod\
├── veyra_qml_ui.exe        ← 主程序（升级仅替换主程序、qml、shaders 与依赖 DLL）
├── qml/
├── shaders/
├── runtime/                ← 显卡 AI 运行库（升级自动保留）
└── GameSub/                ← 四库离线语音字幕库（升级自动保留）
```

</details>

---

## 界面预览与实机效果

<p align="center">
  <img src="docs/images/veyramod/home-light.png" alt="VeyraMod 首页（浅色纸白主题）" width="49%">
  &nbsp;
  <img src="docs/images/veyramod/home-dusk.png" alt="VeyraMod 首页（日落深靛紫主题）" width="49%">
</p>

<p align="center"><sub>浅色纸白与日落双主题首页 · Liquid Glass 悬浮顶栏 · 6 组全局强调色实时切换</sub></p>

<p align="center">
  <img src="docs/images/veyramod/gamesub-hud-showcase.png" alt="VeyraMod 2.2.5.2-mod 四库字幕 HUD 实机渲染" width="100%">
</p>

<p align="center"><sub>VeyraMod 定制四库字幕 HUD（内置 <code>Hud.qml</code> 原生渲染）：深色毛玻璃警情面板 · 调度/空中/军方徽章 · 透明暖色动态歌词与进度条</sub></p>

<p align="center">
  <img src="docs/images/veyramod/pro-fg-light.png" alt="VeyraMod 专业模式（实时播放、补帧与去除重复帧）" width="100%">
</p>

<p align="center"><sub>专业模式工作台 · 实时帧率与上屏遥测 · 外置「识别 30 帧主机游戏（去除重复帧）」与补帧丝滑控制</sub></p>

<p align="center">
  <img src="docs/images/veyramod/settings-look-light.png" alt="VeyraMod 设置与外观定制" width="100%">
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

### VeyraMod 专属定制
- **品牌与数据完全隔离**：全部数据、缓存、截图、录制与开机自启键均与其它版本隔离（`%LOCALAPPDATA%\VeyraMod`、`runtime_local/user-data-veyramod`、`Pictures/VeyraMod`、`Videos/VeyraMod`），支持并存。
- **全新视觉与交互打磨**：钛金属光学镜头图标（全 `16–256px` 矢量导出）、Liquid Glass 悬浮顶栏、无边框专业工作台、灰度抗锯齿字体、6 组主题强调色、窗口尺寸记忆与「存储统计 / 清理缓存 / 恢复出厂设置」。
- **内置定制 GameSub HUD**：优先使用 VeyraMod 内置精修歌词与毛玻璃警频 HUD，导入或更新离线字幕包不会覆盖自定义样式，同时完全兼容用户放入 `GameSub/ui/hud-layout.json` 的自定义布局。
- **聚焦常用片源**：保留本地视频、采集卡、屏幕捕获、极简 / 专业列表 / 节点 / 调色 / 导出全管线，精简冗余串流、赞助与推广入口。

### 最新更新 · `2.2.5.3-mod`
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

## 开源许可与致谢

- 本项目为基于开源项目 [**Likely7/Veyra-NRVideo**](https://github.com/Likely7/Veyra-NRVideo)（核心 D3D12 实时 GPU 视频增强与 Qt Quick 框架）和 [**liusihang/Veyra-LocalizationPlus**](https://github.com/liusihang/Veyra-LocalizationPlus)（GameSub 四库离线声纹字幕与 HUD），并吸收社区 PR 贡献修改整合的独立衍生版本，**与原作者无任何官方隶属关系**。
- 本项目继续遵循 **GNU General Public License v3.0** 协议开源发布（详见 [LICENSE](LICENSE)、[NOTICE.md](NOTICE.md) 与 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)），**按“现状”提供，不作任何担保**。
- 闭源显卡运行库与离线媒体库与本仓库源码分离，对外分发时请保留许可证与声明文件并遵守相应组件再分发条款；开发者文档入口见 [docs/README.md](docs/README.md)、[docs/DEVELOPMENT.md](docs/DEVELOPMENT.md) 与 [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)。
