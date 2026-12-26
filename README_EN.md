<div align="center">

<img src="assets/veyra-app-icon.png" alt="KinoLens Logo" width="112" />

# KinoLens

**Real-Time GPU Video Enhancement · AI Frame Generation · Offline GameSub HUD for Windows**

<p>
  <a href="https://github.com/NanChen042/KinoLens/releases/latest">
    <img src="https://img.shields.io/badge/%E2%AC%87_Download_Latest_KinoLens_(Setup.exe)-FF6B2C?style=for-the-badge&logo=windows11&logoColor=white" alt="Download Latest KinoLens (Setup.exe)" />
  </a>
</p>

<p>
  <a href="https://github.com/NanChen042/KinoLens/releases">📦 All Releases</a>
  &nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="https://github.com/NanChen042/KinoLens/issues">🐛 Issues</a>
  &nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="README.md">🇨🇳 简体中文</a>
  &nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="LICENSE">📜 GPL-3.0</a>
</p>

<p>
  <b>Version: <code>2.2.7</code></b> · Windows 11 x64 · DirectX 12 · NVIDIA &amp; AMD · Updated: <b>2026-12-26</b>
</p>

<sub>Formerly <b>VeyraMod</b> · Independent brand built atop open-source Veyra &amp; LocalizationPlus</sub>

</div>

> [!NOTE]
> **Rebrand & Open-Source Notice**: Formerly known as **`VeyraMod`**, this project is now officially renamed **`KinoLens`** as of **`v2.2.6.3`** (repository renamed to [`NanChen042/KinoLens`](https://github.com/NanChen042/KinoLens); the `-mod` suffix has been retired). **KinoLens** is an independent GPL-3.0 derivative built atop open-source [**Likely7/Veyra-NRVideo**](https://github.com/Likely7/Veyra-NRVideo) and [**liusihang/Veyra-LocalizationPlus**](https://github.com/liusihang/Veyra-LocalizationPlus) and is not affiliated with or endorsed by the upstream authors.
>
> **Seamless Migration for Existing Users**: Run `KinoLens-2.2.7-win64-Setup.exe` directly — the installer preserves existing `KinoLens` installs or instantaneously migrates `D:\Game\VeyraMod` (or `{localappdata}\Programs\VeyraMod`) `runtime/`, `GameSub/`, and user profiles on the same drive without re-downloading.

---

## ⬇ Quick Download & Setup

> [!TIP]
> 👉 **[Click here to download the latest `KinoLens-Setup.exe` (~85 MB, fresh installs & migrations)](https://github.com/NanChen042/KinoLens/releases/latest)** — Modern single-card installer defaulting to `D:\Game\KinoLens` when `D:` exists; **upgrading from `VeyraMod` or older `KinoLens` builds automatically migrates/preserves your imported GPU runtimes, GameSub databases, and preferences**.

### 1. Choose Installer Package

| Package | Approx. Size | Best For |
| --- | --- | --- |
| **`KinoLens-<ver>-win64-Setup.exe`** (Recommended) | ~85 MB | **First-time install & seamless migration/upgrade**: modern single-card wizard; preserves `runtime/`, `GameSub/`, and settings automatically. |
| **`KinoLens-<ver>-win64-update-patch.zip`** | ~40 MB | **Fast delta patch** (optional): contains only the updated executable, QML UI, and shaders for portable folders. |
| **`KinoLens-<ver>-win64-portable.zip`** | ~110 MB | **Portable archive** (optional): extract anywhere writable and launch `veyra_qml_ui.exe`. |

---

### 2. Optional GPU Runtimes & 4-Database Offline Subtitles (Pick One — Import Once, Reused Forever)

Open-source CI builds exclude proprietary vendor GPU runtimes (`runtime/`) and the ~3 GB 4-channel offline audio-fingerprint subtitle databases (`GameSub/`). Pick one option based on what you need:

- **Option 1 · Basics only** (local video, capture card playback, FSR upscaling, color grading, standard subtitles):
  - **Nothing extra needed** — `Setup.exe` works out of the box.
- **Option 2 · Full AI Frame Generation & GPU Enhancement** (NVIDIA DLSS / VFG Smooth / NR / XeSS, without GameSub databases):
  - Download **1 Standard pack** for your GPU, extract it, and use the in-app one-click importer:
    - **NVIDIA**: [`Veyra-2.2.7-NVIDIA-win64-portable.zip`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.7/Veyra-2.2.7-NVIDIA-win64-portable.zip)
    - **AMD**: [`Veyra-2.2.7-AMD-win64-portable.zip`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.7/Veyra-2.2.7-AMD-win64-portable.zip)
- **Option 3 · Everything** (Full GPU runtimes + 4-channel GTA 6 Radio / Lyrics / NPC / Police offline subtitles):
  - **Skip the Standard pack above** — download both parts of the RadioSub archive into the same folder, extract `.zip.001` with 7-Zip / Bandizip, and run the in-app one-click importer once:
    - **NVIDIA Full Pack**: [`Part 1 (.zip.001)`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.7/Veyra-2.2.7-NVIDIA-win64-portable-RadioSub.zip.001) · [`Part 2 (.zip.002)`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.7/Veyra-2.2.7-NVIDIA-win64-portable-RadioSub.zip.002)
    - **AMD Full Pack**: [`Part 1 (.zip.001)`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.7/Veyra-2.2.7-AMD-win64-portable-RadioSub.zip.001) · [`Part 2 (.zip.002)`](https://github.com/Likely7/Veyra-NRVideo/releases/download/v2.2.7/Veyra-2.2.7-AMD-win64-portable-RadioSub.zip.002)
  - *(Existing `2.2.5` / `2.2.6` runtime and RadioSub packs remain fully compatible with automatic `GameSub` updater migration on launch. To add the 209 military radio lines from LocalizationPlus 2.2.5.2 onto an existing GameSub folder, see [`Veyra-LocalizationPlus v2.2.5.2`](https://github.com/liusihang/Veyra-LocalizationPlus/releases/tag/v2.2.5.2).)*

#### Import Steps & Tips
1. **One-click importer**: Open KinoLens → **Settings → Components & Licenses → Import Folder…**, then select the extracted folder. KinoLens automatically locates `runtime/` (including nested `app\runtime\`), `runtime_local/`, and `GameSub/`, runs `gamesub.prepare_resources`, and generates `GameSub/update-version.json`. After restarting, you can safely delete the temporary downloaded files.
2. **Capture-card audio permission tip**: If capture-card video plays normally but GameSub reports no matchable PCM audio, enable Windows **Settings → Privacy & security → Microphone → Let desktop apps access your microphone** and restart KinoLens.
3. **Silent background auto-updates**: KinoLens automatically checks `NanChen042/KinoLens` for updates, silently downloads in the background (with HTTP `Range` auto-resume, mirror fallback, and full-file SHA-256 verification), and shows a calm **Restart Now** banner once ready while preserving `runtime/` and `GameSub/`.

<details>
<summary>Manual folder layout reference (optional)</summary>

```text
D:\Game\KinoLens\
├── veyra_qml_ui.exe        ← Main binary (upgraded cleanly; preferences preserved)
├── qml/
├── shaders/
├── runtime/                ← Vendor GPU AI runtimes (preserved/migrated automatically)
└── GameSub/                ← 4-database offline subtitle packs (preserved/migrated automatically)
```

</details>

---

## Interface & Live HUD Showcase

<p align="center">
  <img src="docs/images/veyramod/home-light.png" alt="KinoLens Home (Light Paper)" width="49%">
  &nbsp;
  <img src="docs/images/veyramod/home-dusk.png" alt="KinoLens Home (Dusk Indigo)" width="49%">
</p>

<p align="center"><sub>Light Paper &amp; Dusk Indigo themes · Liquid Glass floating top dock · 6 global accent colors</sub></p>

<p align="center">
  <img src="docs/images/veyramod/gamesub-hud-showcase.png" alt="KinoLens GameSub HUD Showcase" width="100%">
</p>

<p align="center"><sub>KinoLens custom GameSub HUD (rendered natively via built-in <code>Hud.qml</code>): obsidian-glass police intel card, dispatcher/air/military badges, and transparent warm-amber lyrics with live progress bar</sub></p>

<p align="center">
  <img src="docs/images/veyramod/pro-fg-light.png" alt="KinoLens Professional Mode" width="100%">
</p>

<p align="center"><sub>Professional workbench · Real-time telemetry &amp; frame pacing · 30fps console duplicate-frame detection &amp; FG Smooth</sub></p>

<p align="center">
  <img src="docs/images/veyramod/settings-look-light.png" alt="KinoLens Settings & Appearance" width="100%">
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

## Highlights & Latest Update (`2.2.7`)

### KinoLens Highlights
- **Independent Brand & Isolated Data**: Stores data, caches, screenshots, recordings, and startup entries independently (`%LOCALAPPDATA%\KinoLens`, `runtime_local/user-data-kinolens`, `Pictures/KinoLens`, `Videos/KinoLens`) with automatic migration from legacy `VeyraMod`.
- **Refined Visuals & UX**: Titanium Cinema Lens app icon (`16–256px` vector-rendered), modern single-card installer, Liquid Glass top dock, frameless workbench, grayscale text antialiasing, 6 accent colors, window size memory, and storage/cache management.
- **Built-In Refined GameSub HUD**: Prioritizes KinoLens's custom lyrics and obsidian-glass police HUD so imported packs or plugin updates never overwrite your HUD look while preserving custom `GameSub/ui/hud-layout.json` files.
- **Streamlined Sources**: Focuses on local video, capture cards, screen capture, IPTV / M3U8 playlists, Minimal/List/Color workflows without sponsor clutter.

### Latest Update · `2.2.7`
- **Merged Upstream Veyra `v2.2.7`**:
  - **Direct-URL Bilibili / YouTube / Twitch Playback & Post-FG Danmaku**: Paste video or live URLs into the Network dialog to run them through the native D3D12 SR/NR/FG pipeline; real-time danmaku and live chat composite after frame generation without affecting optical flow; adds quality/HDR switching, YouTube 4K HDR 403 multi-source fallback with parallel audio open, one-click retry UI, DPAPI-encrypted last network source persistence (`#720`), and a new **Online Video Platforms** settings section.
  - **Fullscreen Recording, G-SYNC & HDR Overlay**: Keeps HDR and target resolution steady during fullscreen→windowed transitions while recording, hardens `LiveRecorder` segment handoff & NVENC session switches, fixes `#707` G-SYNC black-screen loops (3-mode NVIDIA power policy + 300ms overlay hover debounce), adds global `100–500 nits` HDR overlay luminance (`#602`, unified with per-layer GameSub brightness), and remembers dragged recording timer offsets (`#716`).
  - **Capture, Decoding, Scheduling & Recovery**: High-resolution waitable timers (`#628`), `+8000 ppm` slow USB capture audio drift tracking (`#694`), AMD VFG input-region cache invalidation & DirectML stub compatibility (`#696`/`#701`), stdout-isolated virtual camera probing (`#695`/`#721`/`#723`/`#725`), 1080i H.264 field-order fixes (`#719`), and safe GPU-timeout capture recovery (`#704`).
  - **UI, GameSub & 11-Language Localization**: Fullscreen SR/FG quick controls and telemetry panel (`#652`), GameSub `#708` stdout drain with bounded auto-restart (plus automatic 2.2.5/2.2.6 updater script migration), detached top-level playlist window (`#569`), non-RTX SR fallback fixes (`#637`), full Polish translation across 11 languages (`#666`/`#712`, 5,221 combined catalog entries), and Pro meters height hysteresis (`#548`).
- **Preserved All KinoLens Customizations**:
  - Kept `KinoLens` branding & Likely7 / liusihang attributions, Plan B single-card installer with legacy `VeyraMod` migration, silent background auto-updater with HTTP `Range` resume, `StartupMusic`, independent Dusk `wordmark-dusk` / `DuskIntro`, minimalist `VToast` / `VMenu` / `VSelect`, and built-in custom GameSub glass HUD.

<details>
<summary>Previous update · 2.2.6.3</summary>

- **Official Rebrand from `VeyraMod` to `KinoLens`**:
  - Updated all visible branding, window titles, intros, About page, dialogs, CI artifacts, installer, default install path (`D:\Game\KinoLens`), and profile folder (`user-data-kinolens`), retiring the `-mod` version suffix;
  - **Seamless Migration from `VeyraMod`**: The installer detects `D:\Game\VeyraMod` (or `{localappdata}\Programs\VeyraMod`) and instantaneously moves `runtime/`, `GameSub/`, and user profiles on the same drive; on startup the app migrates legacy settings and removes the old `VeyraMod` login-startup entry;
  - **Full Upstream Attribution**: Prominent rename notice and credits to **Likely7** and **liusihang** across Home, About, installer footer, `NOTICE.md`, `THIRD_PARTY_NOTICES.md`, and bilingual READMEs.
- **Modern Single-Card Windows Installer (Plan B)**:
  - Replaced legacy Inno Setup wizard pages with a seamless `540×380` white card featuring the Titanium Cinema Lens icon, primary orange CTA, collapsible custom options drawer, and automatic upgrade/migration detection.
- **Silent Background Auto-Update with HTTP `Range` Resume**:
  - Automatically downloads verified updates in the background (toggleable under **Settings → About → Background auto-download updates**) with HTTP `Range` resume, live download speed, and a calm **Restart Now** banner.

</details>

<details>
<summary>Previous update · 2.2.6.2-mod</summary>

- **In-App Auto-Updater Reliability Fixes**:
  - **Independent Hard Watchdog Timers**: Added an **8 s** hard `QTimer` deadline for checksum fetching (falling back to GitHub direct or skipping cleanly to installer download with PE header verification) and a **20 s** no-data stall watchdog for installer downloads, fixing permanent hangs on Qt 6.8.3 + Schannel proxy redirects;
  - **Isolated Download Connection Pool**: Uses a dedicated `downloadNetwork_` torn down and rebuilt with `clearConnectionCache` / `clearAccessCache` on retry, cancel, timeout, or fallback, disables HTTP/2 reuse (`Http2AllowedAttribute = false`), and adds a `downloadGeneration_` guard so cancelled/stale replies never interfere with retries;
  - **Lifecycle Diagnostics & Feedback**: Added `[auto-update]` diagnostic logs across the download lifecycle and a `VToast` notification when manual checks in **Settings → About** discover a new release.
- *(Users on `2.2.5.3-mod` or earlier can upgrade directly in place — includes everything from `2.2.6.1-mod` while automatically preserving imported runtimes, GameSub databases, and preferences.)*

</details>

<details>
<summary>Previous update · 2.2.6.1-mod</summary>

- **Merged Upstream Veyra `v2.2.6` Core Improvements**:
  - **VFG DirectML Graph Builder & AMD SM 6.6 Kernels**: Added `VfgDmlGraphBuilder` and 5 SM 6.6 shaders (and fixed the CI `#else` stub signature for builds without AMD DML SDK);
  - **GTA 6 HUD & Minimap Protection**: Added `HudLockVfgLayout` / `HudLockVfgCompose` frame-generation protection shaders;
  - **IPTV / M3U / M3U8 Playlists & Channel Switching**: Import local or remote M3U/M3U8 playlists (auto-distinguishing HLS streams from IPTV channel lists) with channel icons, group subtitles, and quick switching;
  - **Capture Profiles**: Save, overwrite, load, and delete device/format/color/audio profiles inside the Capture Source dialog;
  - **Recording Pause & Indicator**: Pause/resume recordings with a standalone fullscreen `RecordingIndicator` kept outside D3D12 frames and subtitle overlays;
  - **Live Bitrate Telemetry**: Updated Pro Mode meters to Input / Video / Audio / Preview rows showing codec, total bitrate, and audio sample format.
- **Cherry-Picked LocalizationPlus `v2.2.6.1` Police Fixes**:
  - Expire stale police reports and reset the incident after two minutes of silence (preventing old deployments/wanted status from lingering indefinitely), plus verified deployment notice handoff tests.
- **Preserved VeyraMod Customizations & Polish**:
  - Retained **Startup Music (`StartupMusic`)**, independent Dusk `wordmark-dusk` / `DuskIntro`, Titanium Cinema Lens icon, minimalist `VToast` / `VMenu` / `VSelect`, and all isolated preferences;
  - Added an explicit SR passthrough explanation hint in `Status.cpp` when a source already matches the target resolution (e.g., 2K → 2K).

</details>

<details>
<summary>Previous update · 2.2.5.3-mod</summary>

- **New App Icon & Independent Dusk Theme**: Full `16–256px` Titanium Cinema Lens app icon (with updated Light/Dark home and intros), while preserving the independent Dusk `wordmark-dusk` artwork and `DuskIntro`; unified the `TopDock` home button with tooltip and accessibility metadata.
- **Modern Minimalist Popups & UI Polish**:
  - Introduced unified minimalist `VToast` notifications (replacing legacy bright-green boxes with clean status badges, hover-pause, click-to-dismiss, integer-pixel slides, and automatic clearance below update banners and Pro/Node toolbars);
  - Upgraded `VMenu`, `VSelect`, and `ToolTip` to crisp opaque concentric floating surfaces with software-UI contact shadows, zero glyph-warping unfold slides, taller `540px` menus with visible scrollbars/bottom fade cues, and decluttered scenario preset menus;
  - Redesigned the Home resume pill, switched the 4 launcher cards to clean color-only hover transitions without double-tap overlap, and completed `VRise` entrance coverage;
  - Tidied **Settings → Appearance**: moved ultrawide side backgrounds below core theme controls, clarified 21:9/32:9 applicability, compacted previews, and auto-hid brightness when Black is selected.
- **Core Logic & Stability Fixes**:
  - **Background Official Folder Importer**: Moved directory copy and `prepare_resources` unpacking onto a worker thread (`std::jthread`) with live progress bar, double-click guard, and dedicated restart prompt so importing 3 GB packs never freezes the UI;
  - **In-App Updater Hardening**: Automatically falls back from mirror to GitHub direct on SHA-256 mismatch, blocks updates while exporting or recording, and uses `ShellExecuteExW` on Windows so cancelling UAC never quits the app;
  - **Active Scenario Tracking**: Applying any of the 6 recommended scenario presets now displays its active name and checkmark instead of falling back to "Custom" (resetting automatically when parameters are edited);
  - **Additional Fixes**: Replaced non-existent `onHasSourceChanged` in `ProPerfOrbs`, fixed TopDock indicator highlight on Export (`exp`), made `gameSubHudConfig` dynamically refreshable without restart, added `vySoftwareUi` + `uiDeviceGeneration` fallbacks on accent swatch `Shape`s, and tagged manifest components cleanly.

</details>

<details>
<summary>Previous update · 2.2.5.2-mod</summary>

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

</details>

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

## License & Original Author Acknowledgments

- **KinoLens (formerly VeyraMod)** is an independent derivative work built atop the following open-source projects — **sincere thanks to the original authors and contributors** (KinoLens is **not affiliated with or endorsed by the upstream authors**):
  - [**Likely7/Veyra-NRVideo**](https://github.com/Likely7/Veyra-NRVideo) (**Likely7** and contributors) — core D3D12 real-time GPU enhancement engine, AI frame-generation pipeline, and Qt Quick framework;
  - [**liusihang/Veyra-LocalizationPlus**](https://github.com/liusihang/Veyra-LocalizationPlus) (**liusihang / Richard Lew** and contributors) — GameSub 4-database audio fingerprinting & localization HUD;
  - [**Phosphor Icons v2.1.1**](https://phosphoricons.com/) (MIT License) — UI vector icons.
- Distributed under the **GNU General Public License v3.0** (see [LICENSE](LICENSE), [NOTICE.md](NOTICE.md), and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)), provided **AS IS with NO WARRANTY**.
- Proprietary GPU runtimes and offline media databases are excluded from source; keep license and notice files intact when redistributing. Developer documentation starts at [docs/README.md](docs/README.md), [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md), and [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).
