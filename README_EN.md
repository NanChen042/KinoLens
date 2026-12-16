<div align="center">

<img src="assets/veyra-app-icon.png" alt="VeyraMod Logo" width="112" />

# VeyraMod

**Real-Time GPU Video Enhancement · AI Frame Generation · Offline GameSub HUD for Windows**

<p>
  <a href="https://github.com/NanChen042/VeyraMod/releases/latest">
    <img src="https://img.shields.io/badge/%E2%AC%87_Download_Latest_VeyraMod_(Setup.exe)-FF6B2C?style=for-the-badge&logo=windows11&logoColor=white" alt="Download Latest VeyraMod (Setup.exe)" />
  </a>
</p>

<p>
  <a href="https://github.com/NanChen042/VeyraMod/releases">📦 All Releases</a>
  &nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="https://github.com/NanChen042/VeyraMod/issues">🐛 Issues</a>
  &nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="README.md">🇨🇳 简体中文</a>
  &nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="LICENSE">📜 GPL-3.0</a>
</p>

<p>
  <b>Version: <code>2.2.5.2-mod</code></b> · Windows 11 x64 · DirectX 12 · NVIDIA &amp; AMD · Updated: <b>2026-12-15</b>
</p>

<sub>Independent customized distribution · Built atop open-source Veyra &amp; LocalizationPlus</sub>

</div>

---

## ⬇ Quick Download & Setup

> [!TIP]
> 👉 **[Click here to download the latest `VeyraMod-Setup.exe` (~85 MB, for both fresh installs & upgrades)](https://github.com/NanChen042/VeyraMod/releases/latest)** — Full installer defaulting to `D:\Game\VeyraMod` when `D:` exists; **upgrading in place automatically preserves your imported GPU runtimes, GameSub databases, and all preferences**.

### 1. Choose Installer Package

| Package | Approx. Size | Best For |
| --- | --- | --- |
| **`VeyraMod-<ver>-win64-Setup.exe`** (Recommended) | ~85 MB | **First-time install & one-click upgrades**: creates Start Menu / Desktop shortcuts and **preserves existing `runtime/`, `GameSub/`, and settings** on in-place upgrade. |
| **`VeyraMod-<ver>-win64-update-patch.zip`** | ~40 MB | **Fast delta patch** (optional): contains only the updated executable, QML UI, and shaders for portable folders. |
| **`VeyraMod-<ver>-win64-portable.zip`** | ~110 MB | **Portable archive** (optional): extract anywhere writable and launch `veyra_qml_ui.exe`. |

---

### 2. Optional GPU Runtimes & 4-Database Offline Subtitles (Pick One — Import Once, Reused Forever)

Open-source CI builds exclude proprietary vendor GPU runtimes (`runtime/`) and the ~3 GB 4-channel offline audio-fingerprint subtitle databases (`GameSub/`). Pick one option based on what you need:

- **Option 1 · Basics only** (local video, capture card playback, FSR upscaling, color grading, standard subtitles):
  - **Nothing extra needed** — `Setup.exe` works out of the box.
- **Option 2 · Full AI Frame Generation & GPU Enhancement** (NVIDIA DLSS / VFG Smooth / NR / XeSS, without GameSub databases):
  - Download **1 Standard pack** for your GPU, extract it, and use the in-app one-click importer:
    - **NVIDIA (764 MiB)**: [`Veyra-2.2.5-NVIDIA-win64-portable.zip`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.5/Veyra-2.2.5-NVIDIA-win64-portable.zip)
    - **AMD (942 MiB)**: [`Veyra-2.2.5-AMD-win64-portable.zip`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.5/Veyra-2.2.5-AMD-win64-portable.zip)
- **Option 3 · Everything** (Full GPU runtimes + 4-channel GTA 6 Radio / Lyrics / NPC / Police offline subtitles):
  - **Skip the Standard pack above** — download both parts of the RadioSub archive into the same folder, extract `.zip.001` with 7-Zip / Bandizip, and run the in-app one-click importer once:
    - **NVIDIA Full Pack (2.94 GiB)**: [`Part 1 (.zip.001)`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.5/Veyra-2.2.5-NVIDIA-win64-portable-RadioSub.zip.001) · [`Part 2 (.zip.002)`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.5/Veyra-2.2.5-NVIDIA-win64-portable-RadioSub.zip.002)
    - **AMD Full Pack (3.12 GiB)**: [`Part 1 (.zip.001)`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.5/Veyra-2.2.5-AMD-win64-portable-RadioSub.zip.001) · [`Part 2 (.zip.002)`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.5/Veyra-2.2.5-AMD-win64-portable-RadioSub.zip.002)
  - *(Optional: to add the 209 new military radio lines from LocalizationPlus 2.2.5.2 onto an existing 2.2.5 GameSub folder, see [`Veyra-LocalizationPlus v2.2.5.2`](https://github.com/liusihang/Veyra-LocalizationPlus/releases/tag/v2.2.5.2).)*

#### Import Steps & Tips
1. **One-click importer**: Open VeyraMod → **Settings → Components & Licenses → Import Folder…**, then select the extracted folder. VeyraMod automatically locates `runtime/` (including nested `app\runtime\`), `runtime_local/`, and `GameSub/`, runs `gamesub.prepare_resources`, and generates `GameSub/update-version.json`. After restarting, you can safely delete the temporary downloaded files.
2. **Capture-card audio permission tip**: If capture-card video plays normally but GameSub reports no matchable PCM audio, enable Windows **Settings → Privacy & security → Microphone → Let desktop apps access your microphone** and restart VeyraMod.
3. **In-app silent upgrades**: VeyraMod automatically checks `NanChen042/VeyraMod` for new 3- or 4-segment releases (e.g. `2.2.5.2-mod`), with progress bar, mirror fallback, SHA-256 verification, and silent upgrade preserving `runtime/` and `GameSub/`.

<details>
<summary>Manual folder layout reference (optional)</summary>

```text
D:\Game\VeyraMod\
├── veyra_qml_ui.exe        ← Main binary (upgraded cleanly; preferences preserved)
├── qml/
├── shaders/
├── runtime/                ← Vendor GPU AI runtimes (preserved across upgrades)
└── GameSub/                ← 4-database offline subtitle packs (preserved across upgrades)
```

</details>

---

## Interface & Live HUD Showcase

<p align="center">
  <img src="docs/images/veyramod/home-light.png" alt="VeyraMod Home (Light Paper)" width="49%">
  &nbsp;
  <img src="docs/images/veyramod/home-dusk.png" alt="VeyraMod Home (Dusk Indigo)" width="49%">
</p>

<p align="center"><sub>Light Paper &amp; Dusk Indigo themes · Liquid Glass floating top dock · 6 global accent colors</sub></p>

<p align="center">
  <img src="docs/images/veyramod/gamesub-hud-showcase.png" alt="VeyraMod 2.2.5.2-mod GameSub HUD Showcase" width="100%">
</p>

<p align="center"><sub>VeyraMod custom GameSub HUD (rendered natively via built-in <code>Hud.qml</code>): obsidian-glass police intel card, dispatcher/air/military badges, and transparent warm-amber lyrics with live progress bar</sub></p>

<p align="center">
  <img src="docs/images/veyramod/pro-fg-light.png" alt="VeyraMod Professional Mode" width="100%">
</p>

<p align="center"><sub>Professional workbench · Real-time telemetry &amp; frame pacing · 30fps console duplicate-frame detection &amp; FG Smooth</sub></p>

<p align="center">
  <img src="docs/images/veyramod/settings-look-light.png" alt="VeyraMod Settings & Appearance" width="100%">
</p>

<p align="center"><sub>Frameless Settings panel · Themes &amp; accent presets · Built-in component importer &amp; storage/cache tools</sub></p>

<details>
<summary>Expand animated demo &amp; 2.2.5 pipeline benchmarks</summary>

<br>

<p align="center">
  <a href="assets/veyra-2.0.0-promo.mp4">
    <img src="assets/veyra-2.0.0-promo.webp" alt="Real-time super-resolution & frame-generation demo (click to view MP4)" width="100%">
  </a>
</p>

<p align="center"><sub>Real-time SR &amp; Frame Generation demo (click image to open bundled <code>assets/veyra-2.0.0-promo.mp4</code>)</sub></p>

<p align="center">
  <img src="docs/images/2.2.5/vfg-221-fgsmooth-benchmark.png" alt="fgSmooth cadence recovery & effect toggle latency" width="49%">
  &nbsp;
  <img src="docs/images/2.2.5/hud-and-subtitle-hold-225.png" alt="In-swapchain D3D12 HUD lock & subtitle anti-smear" width="49%">
</p>

<p align="center"><sub>Low-level pipeline benchmarks: <code>fgSmooth</code> cadence recovery (left) · D3D12 HUD lock &amp; anti-smear subtitles (right)</sub></p>

</details>

---

## Highlights & Latest Update (`2.2.5.2-mod`)

### VeyraMod Customizations
- **Complete Brand & Data Isolation**: Isolated data, caches, screenshots, recordings, and startup registry keys (`%LOCALAPPDATA%\VeyraMod`, `runtime_local/user-data-veyramod`, `Pictures/VeyraMod`, `Videos/VeyraMod`).
- **Refined Visuals & UX**: Titanium Cinema Lens app icon (`16–256px` vector-rendered), Liquid Glass top dock, frameless workbench, grayscale text antialiasing, 6 accent colors, window size memory, and storage/cache management.
- **Built-In Refined GameSub HUD**: Prioritizes VeyraMod's custom lyrics and obsidian-glass police HUD so imported packs or plugin updates never overwrite your HUD look while preserving custom `GameSub/ui/hud-layout.json` files.
- **Streamlined Sources**: Focuses on local video, capture cards, screen capture, Minimal/List/Nodes/Color/Export workflows without sponsor or external streaming clutter.

### Latest Update · `2.2.5.2-mod`
- **High-Value Community Fixes**:
  - **`#664`** Preserve NR/FG history when the capture preview clock retimes a continuous timeline;
  - **`#629`** Hash only compiled QML files (`*.qml/*.js/*.mjs/qmldir`) for disk-cache selection (skips 39 MB of fonts/images);
  - **`#628`** Replace `Sleep(1)` polling in `MfVideoEncoder` and `PresentSink` with high-resolution waitable timers (0.25ms / 0.5ms);
  - **`#630`** Honour DXVA chroma siting tags for 8-bit 4:2:2 (`YUY2`/`UYVY`/`YVYU`) capture;
  - **`#627`** Wake idle, capture-driver, and reconnect waits on demand;
  - **`#639` & `#644`** Remove leftover vertical margin caps in Minimal Mode and fix ICE candidate batch serialization.
- **LocalizationPlus `2.2.5.2` Integration (`#650`)**:
  - 9-level HDR subtitle brightness (100–500 nits, default 203);
  - Thin black caption outlines, military shield & air-unit police badges, separate police radio & status placement controls;
  - Experimental matched-source stereo gate, vehicle reentry caption recovery, and visual HUD layout editor ([`hud-layout-editor.html`](qml/Veyra/overlay/hud-layout-editor.html)).
- **GameSub Audit & Polish Fixes**:
  - Prioritized built-in `Hud.qml` while honoring `GameSub/ui/hud-layout.json`;
  - Merged transparent warm-amber lyrics (fixing mid-line progress bar start fraction & animated equalizer) and obsidian-glass police cards;
  - Auto-generated `GameSub/update-version.json` to fix GameSub self-update check errors;
  - Extended `python.exe` teardown wait to 1500ms (eliminating exit `QProcess` errors) and preserved confirmed police status across transient `stale PCM` audio gaps.

<details>
<summary>Previous update · 2.2.5.1-mod</summary>

- **One-Click In-App Auto-Updater**: Supports 3/4-segment versions with live progress, mirror fallback, SHA-256 verification, silent upgrade, and auto-relaunch.
- **Automatic `GameSub` Unpacking & Badges**: Automatically runs `gamesub.prepare_resources` on import/startup and shows live GPU runtime & GameSub readiness badges.
- **Screen Capture & Crop Polish**: Direct capture selector, cleaned display names, quick Stop/Re-crop/Reset menus, and draggable crop toolbar.
- **UI Fixes**: Fixed read-only 90° preview rotation in `CineBar`, immediate window resize in Settings, seamless single-pass `Canvas` Onboarding Guide spotlight + MJPEG step-6 highlight, and anti-flicker telemetry latching in Pro Mode.

</details>

---

## Requirements & Shortcuts

1. **System Requirements**: Windows 11 x64, DirectX 12, up-to-date GPU and capture-card drivers (no Qt, Python, or SDK installation required).
2. **Recommended Capture Starting Point**: For standard 30fps PS5 games captured at 60fps, enable **60→30 (Smart Compatibility)** + **FG Smooth**; for 30fps capture, use **Auto frame-rate detection**. Use fullscreen for direct flip presentation.
3. **Essential Shortcuts** (customizable in **Settings → Shortcuts**):
   - **Enhancement**: `Ctrl+Alt+PgDown / PgUp` (cycle presets), `Ctrl+Alt+G` (cycle FG multiplier), `Ctrl+Alt+F` (FG toggle), `Ctrl+Alt+S` (SR toggle), `Ctrl+Alt+N` (all NR layers), `Ctrl+Alt+C` (compare).
   - **Playback & HUD**: `Space` (play/pause), `F` (fullscreen), `Tab` (Minimal/Pro), `F7 / F8 / F9` (screenshot / record / replay), `Shift+F7 / F8` (GameSub toggle / NPC mode).
4. **OBS / RTSS Compatibility**: Toggle compatibility options in **Settings → Compatibility** when capturing alongside OBS Game Capture or MSI Afterburner/RTSS.

<details>
<summary>Expand processing pipeline architecture &amp; List / Node / Export notes</summary>

```mermaid
flowchart TD
    UI[Qt Quick / QML UI] --> Bridge[Shared Bridge / Config / Presets]
    Sources[Local Video / Capture Card / Screen Capture] --> Source[FrameSource: frames, timestamps, color]
    Bridge --> Graph[Shared EnhanceGraph]
    Source --> Graph
    Graph --> Effects[Multi-NR / Single SR / Color / Video HDR]
    Effects --> Live[Live Preview: optional tail FG]
    Live --> Present[Native D3D12 Swapchain + In-Swapchain HUD]
    Effects --> Export[List Offline Export / Screenshot]
    Export --> Sink[Encoder Muxer / Image Output]
    Bridge --> Queue[Export Queue]
    Queue --> Export
```

- **List Mode**: Up to 4 independent NR layers (RTX 20–50 SF310.9.16 / RTX 50 NVIDIA original / experimental AMD RX 7000–9000) plus a global **NR protection region** to shield embedded HUDs and subtitles.
- **Node Mode**: Right-click graph wiring to order NR and color stages before/after SR (optical flow shared after input, single SR instance, tail FG); preview-only (switch back to **List** for offline export).
- **Offline Export**: Queue trimmed MP4/MKV exports from List mode while keeping selected or all audio/subtitle tracks. Logs are stored at `logs/veyra-qml.log`.

</details>

---

## License & Acknowledgments

- **VeyraMod** is an independent derivative work built atop open-source [**Likely7/Veyra-NRVideo**](https://github.com/Likely7/Veyra-NRVideo) (core D3D12 real-time GPU enhancement engine & Qt Quick framework) and [**liusihang/Veyra-LocalizationPlus**](https://github.com/liusihang/Veyra-LocalizationPlus) (GameSub 4-database audio fingerprinting & localization HUD), together with community PR fixes. It is **not affiliated with or endorsed by the upstream authors**.
- Distributed under the **GNU General Public License v3.0** (see [LICENSE](LICENSE), [NOTICE.md](NOTICE.md), and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)), provided **AS IS with NO WARRANTY**.
- Proprietary GPU runtimes and offline media databases are excluded from source; keep license and notice files intact when redistributing. Developer documentation starts at [docs/README.md](docs/README.md), [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md), and [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).
