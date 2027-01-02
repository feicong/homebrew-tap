<h1 align="center">feicong/homebrew-tap</h1>

<p align="center">
  Official public <strong>Homebrew</strong> &amp; <strong>ZeroBrew (<code>zb</code>)</strong> Tap and direct release catalog for Feicong's desktop &amp; mobile apps.<br>
  Fast Native Desktop &amp; Mobile Apps · Direct Downloads · No GitHub Token Required.
</p>

<p align="center">
  <a href="README.md"><strong>English</strong></a> | <a href="README.zh-CN.md">简体中文</a>
</p>

<p align="center">
  <a href="https://github.com/feicong/homebrew-tap/releases"><img src="https://img.shields.io/badge/Releases-Per--App%20%3Capp%3E--v%3Ca.b.c%3E-2563EB?style=flat-square&logo=github&logoColor=white" alt="Per-App Releases"></a>
  <img src="https://img.shields.io/badge/macOS-arm64%20%7C%20amd64-111827?style=flat-square&logo=apple&logoColor=white" alt="macOS">
  <img src="https://img.shields.io/badge/Windows-amd64%20%7C%20arm64-0078D4?style=flat-square&logo=windows&logoColor=white" alt="Windows">
  <img src="https://img.shields.io/badge/Linux-amd64%20%7C%20arm64-E95420?style=flat-square&logo=linux&logoColor=white" alt="Linux">
  <img src="https://img.shields.io/badge/Android-Phone%20%26%20TV-3DDC84?style=flat-square&logo=android&logoColor=white" alt="Android Phone and TV">
</p>

## Quick Tap Setup

```bash
# Add the tap once (optional — direct feicong/tap/<app> commands also work)
brew tap feicong/tap
```

- **Homebrew Cask (macOS `.app`):** Installs native `.app` bundles into `/Applications/`.
- **Homebrew & [ZeroBrew (`zb`)](https://github.com/lucasgelfond/zerobrew) Formula:** Installs standalone single-file binaries.
- **Per-App Release Convention (`<app>-v<a.b.c>`):** Every app publishes on its own versioned GitHub Release tag (`apple-v0.5.1`, `banana-v0.1.11`, `kiwi-v0.2.14`, `blueberry-v0.1.9`) with dedicated `SHA256SUMS.txt` manifests hosted publicly on [`feicong/homebrew-tap` Releases](https://github.com/feicong/homebrew-tap/releases) — **no authentication required**.
- **Gatekeeper Note (macOS):** Apps are ad-hoc signed. If macOS Gatekeeper prompts on first launch, open **System Settings → Privacy & Security → Open Anyway**, or run `xattr -dr com.apple.quarantine /Applications/<App>.app`.

## Apps Directory

| App | Overview | Latest Tag | Platforms | Quick Install |
| :---: | :--- | :---: | :--- | :--- |
| <img src="docs/images/apple-icon.png" alt="apple icon" width="40"><br>**`apple`**<br>*(红果通)* | Cross-platform short-drama &amp; manga player with multi-source aggregation, resolution-aware Auto Fill fullscreen, multi-season switcher, curated Editor's Picks, 1:1 split-screen episode drawer, Lock Binge Mode, Downloads Delete-All &amp; Vertical Manga Reader | [`apple-v0.5.1`](https://github.com/feicong/homebrew-tap/releases/tag/apple-v0.5.1) | macOS · Windows · Linux · Android Phone &amp; TV | `brew install --cask feicong/tap/apple`<br>`brew install feicong/tap/apple`<br>`zb install feicong/tap/apple` |
| <img src="docs/images/app-icon.png" alt="banana icon" width="40"><br>**`banana`** &amp; **`banana-ns`**<br>*(词元通)* | Desktop AI token quota &amp; usage monitor for Claude, Gemini / Antigravity, OpenAI Codex, and xAI Grok with menu bar stats, floating status strip &amp; budget alerts | [`banana-v0.1.11`](https://github.com/feicong/homebrew-tap/releases/tag/banana-v0.1.11) | macOS · Windows · Linux | `brew install --cask feicong/tap/banana`<br>`brew install --cask feicong/tap/banana-ns`<br>`zb install feicong/tap/banana` |
| <img src="docs/images/kiwi-icon.png" alt="kiwi icon" width="40"><br>**`kiwi`** &amp; **`kiwi-ns`**<br>*(访达通)* | Instant Finder-to-Terminal &amp; Editor launcher with full-color green kiwi right-click menu, native Finder toolbar button, animated 3-step setup guide, 10 terminals &amp; 18 editors/IDEs | [`kiwi-v0.2.14`](https://github.com/feicong/homebrew-tap/releases/tag/kiwi-v0.2.14) | macOS · Windows · Linux | `brew install --cask feicong/tap/kiwi`<br>`brew install --cask feicong/tap/kiwi-ns`<br>`zb install feicong/tap/kiwi` |
| <img src="docs/images/blueberry-icon.png" alt="blueberry icon" width="40"><br>**`blueberry`**<br>*(视窗通)* | Smooth fullscreen screen magnification &amp; color-filter suite with Apple-style Three-Finger Double-Tap Zoom across Windows, Android &amp; Linux (experimental) | [`blueberry-v0.1.9`](https://github.com/feicong/homebrew-tap/releases/tag/blueberry-v0.1.9) | Windows · Android · Linux (exp.) | Windows / Android direct download<br>`brew install feicong/tap/blueberry` *(Linux)* |

---

## App Details

Click any app below to expand full screenshots, feature highlights, installation commands, and direct release download links.

<details>
<summary><strong>apple (红果通)</strong> — Cross-Platform Short-Drama &amp; Manga Player · <code>apple-v0.5.1</code> · macOS / Windows / Linux / Android Phone &amp; TV</summary>

<br>

<p align="center">
  <img src="docs/images/apple-icon.png" alt="apple (红果通) app icon" width="112" height="112">
</p>

<h3 align="center">apple (红果通)</h3>

<p align="center">
  Cross-platform short-drama &amp; vertical manga player for macOS, Windows, Linux, Android Phone, Tablet, and TV.<br>
  Release: <a href="https://github.com/feicong/homebrew-tap/releases/tag/apple-v0.5.1"><strong><code>apple-v0.5.1</code></strong></a>
</p>

<p align="center">
  <img src="docs/images/apple-hero-showcase.png" alt="apple Discover multi-source aggregation and inline autocomplete showcase" width="820">
</p>

#### Highlights

- **Default `All` Multi-Source Aggregation:** Concurrently aggregates **Hongguo (`红果`)**, **Fanqie (`番茄短剧`)**, **Hema (`河马`)**, and custom **AppleCMS V10 (`苹果CMS`)** catalogs with automatic deduplication, per-card source pills, **4 channels** (`Live Action` / `Comic` / `AI Drama` / `Manga`), hot rankings, 26 drama tags, and hover `Play` pills.
- **15-Genre `Manga`, `Free Full Book` Filter & Vertical Reader:** Built-in smooth vertical-scroll manga reader covering 15 manga genres, `Free Full Book` filter, chapter drawer, keyboard navigation (`←`/`→` chapters, `↑`/`↓` smooth scroll), and library bookmarking.
- **Two-Tier RAM + Disk SWR Pre-Cache & 0ms Autocomplete:** Background stale-while-revalidate caching warms multi-channel feeds locally and indexes the **Top-300** titles for instant **0ms** inline search autocomplete (`↑`/`↓`/`Enter`/`Esc`/click), search history, and direct share-link / 19-digit Drama-ID opening.
- **Resolution-Aware Auto Fill Fullscreen, Multi-Season Switcher & Curated Editor's Picks:**
  - **Smart Resolution-Aware Scaling (`Auto Fill` default):** Automatically analyzes video vs viewport aspect ratio across Desktop and Android to protect heads & subtitles (zero one-sided or top/bottom clipping on vertical dramas on wide screens or landscape videos on portrait phones, while keeping `9:16` portrait full-bleed on phones), plus explicit `Center Crop`, `Aspect Fit`, and `Stretch Fill` modes.
  - **Adaptive Multi-Season & Anthology Switcher:** Automatically discovers complete sibling seasons and `之`-anthology installments with strict deduplication, rendering a low-height 4-column wrap grid (zero horizontal scrollbar) with expand/collapse for numbered series and clean 1-per-row full-width titles for named anthology series across Desktop, Mobile, and Android TV — with seamless next-season handoff.
  - **Curated Editor's Picks (`店长推荐`):** Dedicated Discover channel right next to `Manga` showcasing 36 100%-verified `★★★★` / `★★★★★` dramas with drawn star glyphs across every card & season, review notes in Theater/Episode sheets, upgraded Fanqie & Hongguo search coverage, and direct 1-click playback.
- **1:1 Split-Screen Episode Drawer with Real Next-Episode Frame Previews, Multi-Episode Video Prefetch, Persistent 1,000-Cover LRU Cache, Bottom-Docked Mobile Controls, Instant Watch History Persistence & Lock Binge Mode:** Hardware-accelerated Theater with **1:1 finger-tracking vertical drawer episode pager** displaying **real next/previous episode video frames** while dragging, **multi-episode video prefetch cache** (default 3 episodes ahead, configurable `0–5` in Settings, `200 MiB` local LRU for near-instant auto-next and swipes), **persistent 1,000-cover / 80 MiB disk LRU cache** (with live Settings status & one-tap Clear), **bottom-docked Mobile/Android playback controls** (`Prev · Play/Pause · Next` tucked cleanly along the bottom dock so the center video stage stays unobstructed), **instant real-time Watch History persistence** (every episode switch, swipe, auto-next, pause, exit, and backgrounding saves immediately without stale overwrites across Desktop, Mobile, and TV), **press-and-hold `2.0x`/`3.0x` speed boost**, **horizontal drag-to-seek** preview, **single-finger & two-finger double-tap fullscreen**, optional **left/right edge brightness & volume swipe** (default OFF in Settings so vertical swipe anywhere switches episodes), **right-side Screen Lock Binge Mode** (anti-accidental-touch auto-play through series finale with Toast feedback), and a **Floating PiP Mini-Player**.
- **Downloads Manager (Delete All + Confirmation), LAN DLNA Casting & Cumulative What's New:** One-click **Delete All Downloads** with mandatory confirmation dialog (cancels active tasks & safely clears local files), auto-discovered LAN DLNA TV casting, **Close Confirmation** dialog, and a clean single-textbox bilingual **What's New** dialog preserving full reverse-chronological version history (latest version first, separated by version headers).
- **Compact Unified Android Adaptive APK (`9.36 MiB`, `-55.8%`) & Fixed Release Signing:** Single `arm64-v8a` APK (`apple-android-arm64-0.5.1.apk`, shrunk from `21.18 MiB` to `9.36 MiB` via native ZIP DEFLATE compression with standardized `libapp.so` and fixed release signing for seamless in-place upgrades), adapting across Phone portrait, Phone landscape (single-row compact header, scrollable side rail, cutout-safe insets, adaptive 2–5 col grids), Foldables, Tablets, and 10-Foot dark cinema **Android TV** (`≥900dp × ≥500dp` with D-Pad focus memory), complete with one-tap **Landscape / Portrait** rotation, edge-to-edge zero-bar fullscreen, and smooth 60–120fps animations with haptics.

<p align="center">
  <img src="docs/images/apple-theater-and-manga.png" alt="apple Theater hardware playback, Floating PiP, DLNA Cast, and Native Vertical Manga Reader" width="820">
</p>

<p align="center">
  <img src="docs/images/apple-themes-and-devices.png" alt="apple Dark Mode Settings, 10-Foot Android TV, and Android Phone showcase" width="820">
</p>

#### Install `apple`

```bash
# Homebrew Cask — macOS native /Applications/Apple.app
brew install --cask feicong/tap/apple

# Homebrew Formula — macOS & Linux single-file binary
brew install feicong/tap/apple

# ZeroBrew (zb) — macOS & Linux single-file binary
zb install feicong/tap/apple
```

> **Android Phone / Tablet / TV:** Download [`apple-android-arm64-0.5.1.apk`](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-android-arm64-0.5.1.apk) directly from `apple-v0.5.1`.
>
> **macOS Gatekeeper:** If prompted on first launch, open **System Settings → Privacy & Security → Open Anyway**, or run `xattr -dr com.apple.quarantine /Applications/Apple.app`.

#### Direct Downloads (`apple-v0.5.1`)

All 11 platform artifacts (10 desktop + Android APK) and `SHA256SUMS.txt` are hosted in [`apple-v0.5.1`](https://github.com/feicong/homebrew-tap/releases/tag/apple-v0.5.1):

| Platform | Package Type | Download (`apple-v0.5.1`) |
| :--- | :--- | :--- |
| **macOS Apple Silicon (`arm64`)** | One-click `.pkg` installer | [apple-darwin-arm64.pkg](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-darwin-arm64.pkg) |
| **macOS Intel (`amd64`)** | One-click `.pkg` installer | [apple-darwin-amd64.pkg](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-darwin-amd64.pkg) |
| **macOS Apple Silicon (`arm64`)** | Portable `.app.zip` bundle | [apple-darwin-arm64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-darwin-arm64.app.zip) |
| **macOS Intel (`amd64`)** | Portable `.app.zip` bundle | [apple-darwin-amd64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-darwin-amd64.app.zip) |
| **macOS Apple Silicon (`arm64`)** | Single-file binary | [apple-darwin-arm64](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-darwin-arm64) |
| **macOS Intel (`amd64`)** | Single-file binary | [apple-darwin-amd64](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-darwin-amd64) |
| **Windows x64 (`amd64`)** | Single GUI `.exe` | [apple-windows-amd64.exe](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-windows-amd64.exe) |
| **Windows ARM64 (`arm64`)** | Single GUI `.exe` | [apple-windows-arm64.exe](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-windows-arm64.exe) |
| **Linux x64 (`amd64`)** | Single-file binary | [apple-linux-amd64](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-linux-amd64) |
| **Linux ARM64 (`arm64`)** | Single-file binary | [apple-linux-arm64](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-linux-arm64) |
| **Android Phone / Tablet / TV (`arm64-v8a`)** | Unified `.apk` installer | [apple-android-arm64-0.5.1.apk](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-android-arm64-0.5.1.apk) |
| **Checksums** | SHA-256 manifest | [SHA256SUMS.txt](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/SHA256SUMS.txt) |

```bash
# Verify downloaded apple artifacts against SHA256SUMS.txt
curl -fsSLO https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/SHA256SUMS.txt
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
```

</details>

<details>
<summary><strong>banana &amp; banana-ns (词元通)</strong> — Desktop AI Token Quota &amp; Usage Monitor · <code>banana-v0.1.11</code> · macOS / Windows / Linux</summary>

<br>

<p align="center">
  <img src="docs/images/app-icon.png" alt="banana app icon" width="112" height="112">
</p>

<h3 align="center">banana &amp; banana-ns (词元通)</h3>

<p align="center">
  Cross-platform desktop AI token quota &amp; usage monitor for <strong>Claude</strong>, <strong>Gemini / Antigravity</strong>, <strong>OpenAI Codex</strong>, and <strong>xAI Grok</strong>.<br>
  Release: <a href="https://github.com/feicong/homebrew-tap/releases/tag/banana-v0.1.11"><strong><code>banana-v0.1.11</code></strong></a>
</p>

<p align="center">
  <img src="docs/images/hero-showcase.png" alt="banana menu bar, popover menu, and floating glass panels" width="820">
</p>

> Unofficial. `banana` is not affiliated with Anthropic, Google, OpenAI, or xAI. It reads undocumented provider usage endpoints, so an upstream API change can pause updates until `banana` is updated.

#### Highlights

- **Menu Bar & System Tray:** Crisp 2x Retina macOS menu bar item with golden banana emblem and live bold percentages (`12–20pt` size slider); dynamic quota-ring tray badge on Windows & Linux with instant right-click quick menu.
- **Popover Menu (`b · a · n · a · n · a`):** Displays every quota tier (5-hour session, weekly, per-model scoped, 24-hour pools), remaining/used percentage, inline **mini burn-rate sparklines**, reset countdown, and in-menu What's New.
- **Floating Glass Panel & 6 Built-in Themes:** Non-activating always-on-top glass strip with edge-click vertical/horizontal flip, 44pt single-bar or smart 80pt double-bar mode, interactive HSB/RGB/Hex **Color Picker**, and live switching across **Dark**, **System**, **Light**, **Solarized Light**, **Dracula**, and **Banana Gold**.
- **Pace Forecast, Alerts, Cumulative What's New & Setup Wizard:** 15-minute burn-rate forecast (`empty in X`), configurable Warning (`65%`) & Critical (`85%`) thresholds, Quiet Hours (DND), auto-detection of Homebrew & ZeroBrew AI CLIs, automatic `app_version` config tracking with a clean single-textbox bilingual **What's New** dialog showing full reverse-chronological version history (latest version first, separated by version headers) across both editions, atomic self-updates, and strictly read-only redacted diagnostics.
- **Two Desktop Editions:** Choose **`banana`** (Standard Edition with frosted-glass visual effects) or **`banana-ns`** (Native OS UI Edition using classic system controls) with 100% feature parity.

<p align="center">
  <img src="docs/images/themes-showcase.png" alt="banana 6 built-in themes gallery" width="820">
</p>

<p align="center">
  <img src="docs/images/settings-and-setup.png" alt="banana Preferences window, interactive Color Picker, and Setup Wizard" width="820">
</p>

#### Install `banana` &amp; `banana-ns`

```bash
# Homebrew Cask — macOS .app bundles
brew install --cask feicong/tap/banana       # Standard Edition (/Applications/banana.app)
brew install --cask feicong/tap/banana-ns    # Native OS UI Edition (/Applications/banana-ns.app)

# Homebrew Formula — macOS & Linux single-file binaries
brew install feicong/tap/banana
brew install feicong/tap/banana-ns

# ZeroBrew (zb) — macOS & Linux single-file binaries
zb install feicong/tap/banana
zb install feicong/tap/banana-ns
```

#### Direct Downloads (`banana-v0.1.11`)

All 20 platform artifacts (`banana` + `banana-ns`) and `SHA256SUMS.txt` are hosted in [`banana-v0.1.11`](https://github.com/feicong/homebrew-tap/releases/tag/banana-v0.1.11):

| Platform | Package Type | `banana` (Standard Edition) | `banana-ns` (Native OS UI Edition) |
| :--- | :--- | :--- | :--- |
| **macOS Apple Silicon (`arm64`)** | One-click `.pkg` installer | [banana-darwin-arm64.pkg](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-arm64.pkg) | [banana-ns-darwin-arm64.pkg](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-ns-darwin-arm64.pkg) |
| **macOS Intel (`amd64`)** | One-click `.pkg` installer | [banana-darwin-amd64.pkg](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-amd64.pkg) | [banana-ns-darwin-amd64.pkg](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-ns-darwin-amd64.pkg) |
| **macOS Apple Silicon (`arm64`)** | Portable `.app.zip` bundle | [banana-darwin-arm64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-arm64.app.zip) | [banana-darwin-arm64-ns.app.zip](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-arm64-ns.app.zip) |
| **macOS Intel (`amd64`)** | Portable `.app.zip` bundle | [banana-darwin-amd64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-amd64.app.zip) | [banana-darwin-amd64-ns.app.zip](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-amd64-ns.app.zip) |
| **macOS Apple Silicon (`arm64`)** | Single-file binary | [banana-darwin-arm64](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-arm64) | [banana-darwin-arm64-ns](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-arm64-ns) |
| **macOS Intel (`amd64`)** | Single-file binary | [banana-darwin-amd64](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-amd64) | [banana-darwin-amd64-ns](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-amd64-ns) |
| **Windows x64 (`amd64`)** | Single GUI `.exe` | [banana-windows-amd64.exe](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-windows-amd64.exe) | [banana-windows-amd64-ns.exe](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-windows-amd64-ns.exe) |
| **Windows ARM64 (`arm64`)** | Single GUI `.exe` | [banana-windows-arm64.exe](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-windows-arm64.exe) | [banana-windows-arm64-ns.exe](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-windows-arm64-ns.exe) |
| **Linux x64 (`amd64`)** | Single-file binary | [banana-linux-amd64](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-linux-amd64) | [banana-linux-amd64-ns](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-linux-amd64-ns) |
| **Linux ARM64 (`arm64`)** | Single-file binary | [banana-linux-arm64](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-linux-arm64) | [banana-linux-arm64-ns](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-linux-arm64-ns) |
| **Checksums** | SHA-256 manifest | [SHA256SUMS.txt](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/SHA256SUMS.txt) | [SHA256SUMS.txt](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/SHA256SUMS.txt) |

```bash
# Verify downloaded banana artifacts against SHA256SUMS.txt
curl -fsSLO https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/SHA256SUMS.txt
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
```

</details>

<details>
<summary><strong>kiwi &amp; kiwi-ns (访达通)</strong> — Instant Finder-to-Terminal &amp; Editor Launcher · <code>kiwi-v0.2.14</code> · macOS / Windows / Linux</summary>

<br>

<p align="center">
  <img src="docs/images/kiwi-icon.png" alt="kiwi (访达通) app icon" width="112" height="112">
</p>

<h3 align="center">kiwi &amp; kiwi-ns (访达通)</h3>

<p align="center">
  Instant Finder-to-Terminal &amp; Editor launcher with native Finder right-click menu &amp; toolbar integration.<br>
  Release: <a href="https://github.com/feicong/homebrew-tap/releases/tag/kiwi-v0.2.14"><strong><code>kiwi-v0.2.14</code></strong></a>
</p>

<p align="center">
  <img src="docs/images/kiwi-hero-showcase.png" alt="kiwi Preferences in Light and Dark themes" width="820">
</p>

#### Highlights

- **Finder Top-Level Right-Click Menu (Full-Color Green Kiwi Fruit Icon) + Configurable Folder Terminal Path & Guided Setup:** Built-in macOS Finder extension adds direct **top-level** Finder context menu entries featuring a crisp full-color green kiwi fruit icon (never buried inside Services or Quick Actions): right-click file(s) to open directly in your configured **Editor** (`Open in <Editor>`), or right-click a folder / empty folder background / sidebar folder to choose between **Open in `<Terminal>`** and **Open Folder in `<Editor>`** side by side — with configurable **Folder Right-Click Terminal Path** (defaults to opening directly inside the **selected subfolder**, or optionally keeping the **current Finder window folder**) across Macintosh HD, Home, and external volumes — accompanied by an interactive animated 3-step **Guided Setup** in *Finder & Triggers*.
- **10 Modern Terminals:** Terminal.app, iTerm2, Ghostty, Warp (`new_tab` / `new_window`), Kitty (`--single-instance --instance-group 1`), Alacritty, WezTerm, Tabby, Hyper, and Rio — with New Tab vs New Window & optional clear-on-open.
- **18 Editors & IDEs + Custom `.app` Support:** Independent **Default Terminal** and **Default Editor** with smart file-vs-directory semantics (Terminals resolve files to parent folder; Editors open selected files directly with multi-select). Auto-detects VS Code, VS Code Insiders, VSCodium, Cursor, Zed, Sublime Text, Antigravity, BBEdit, Nova, Xcode, Typora, Obsidian, JetBrains (GoLand, IntelliJ IDEA, PyCharm, WebStorm, CLion, Android Studio), Finder New Tab, plus custom `.app` entries and custom command templates.
- **3 Finder-Frontmost Global Shortcuts & Utilities:** Dedicated shortcuts for **Open in Terminal (`⌘⇧K`)**, **Open in Editor (`⌘⇧E`)**, and **Copy Path (`⌘⇧C`)** with optional Finder-frontmost guard; **Copy Path** (plain POSIX or shell-escaped); and **Quick New File** (`.txt`, `.md`, `.go`, `.sh`, `.json`, `.py` with auto-incrementing names).
- **5 Native macOS Trigger Paths:** **Finder Top-Level Right-Click Menu** (`KiwiFinderSync.appex` with crisp `16×16pt` Retina full-color green kiwi icon), **Single Chevron-Free Finder Toolbar Icon** (`⌘`-drag `/Applications/Kiwi.app` onto Finder's toolbar for 1-click direct Terminal launch in the current active Finder folder by default — configurable to open a selected subfolder — with zero dropdown arrow; double-clicking `/Applications/Kiwi.app` or holding `⌥ Option` opens Preferences), vibrant full-color green kiwi fruit **Menu Bar Quick Switcher** with live version header, native `NSServices` + one-click **Quick Action installer**, and the full `kiwi` CLI (`alias cdf='cd "$(kiwi --finder-path)"'`).
- **3-Step 60fps Animated Setup Guide, Cumulative What's New & Bilingual UI:** Interactive Finder onboarding animation, automatic first-launch-of-version bilingual **What's New** dialog in a clean single scrollable text box preserving full reverse-chronological version history (latest version first, separated by version headers), plus live **English / 简体中文** and **System / Light / Dark** switching.

<p align="center">
  <img src="docs/images/kiwi-onboarding-guide.png" alt="kiwi 3-step Interactive Animated Setup Guide" width="820">
</p>

<p align="center">
  <img src="docs/images/kiwi-themes-showcase.png" alt="kiwi Light/Dark and English/Chinese UI showcase" width="820">
</p>

#### Install `kiwi` &amp; `kiwi-ns`

```bash
# Homebrew Cask — macOS .app bundles
brew install --cask feicong/tap/kiwi       # Standard Edition (/Applications/Kiwi.app)
brew install --cask feicong/tap/kiwi-ns    # Native OS UI Edition (/Applications/Kiwi-ns.app)

# Homebrew Formula — macOS & Linux single-file binaries
brew install feicong/tap/kiwi
brew install feicong/tap/kiwi-ns

# ZeroBrew (zb) — macOS & Linux single-file binaries
zb install feicong/tap/kiwi
zb install feicong/tap/kiwi-ns
```

> **macOS Gatekeeper:** If prompted on first launch, open **System Settings → Privacy & Security → Open Anyway**, or run `xattr -dr com.apple.quarantine /Applications/Kiwi.app`.

#### Direct Downloads (`kiwi-v0.2.14`)

All 20 platform artifacts (`kiwi` + `kiwi-ns`, with embedded & signed Finder extension inside macOS `.app.zip` and `.pkg`) and `SHA256SUMS.txt` are hosted in [`kiwi-v0.2.14`](https://github.com/feicong/homebrew-tap/releases/tag/kiwi-v0.2.14):

| Platform | Package Type | `kiwi` (Standard Edition) | `kiwi-ns` (Native OS UI Edition) |
| :--- | :--- | :--- | :--- |
| **macOS Apple Silicon (`arm64`)** | One-click `.pkg` installer | [kiwi-darwin-arm64.pkg](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-arm64.pkg) | [kiwi-ns-darwin-arm64.pkg](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-ns-darwin-arm64.pkg) |
| **macOS Intel (`amd64`)** | One-click `.pkg` installer | [kiwi-darwin-amd64.pkg](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-amd64.pkg) | [kiwi-ns-darwin-amd64.pkg](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-ns-darwin-amd64.pkg) |
| **macOS Apple Silicon (`arm64`)** | Portable `.app.zip` bundle | [kiwi-darwin-arm64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-arm64.app.zip) | [kiwi-darwin-arm64-ns.app.zip](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-arm64-ns.app.zip) |
| **macOS Intel (`amd64`)** | Portable `.app.zip` bundle | [kiwi-darwin-amd64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-amd64.app.zip) | [kiwi-darwin-amd64-ns.app.zip](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-amd64-ns.app.zip) |
| **macOS Apple Silicon (`arm64`)** | Single-file binary | [kiwi-darwin-arm64](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-arm64) | [kiwi-darwin-arm64-ns](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-arm64-ns) |
| **macOS Intel (`amd64`)** | Single-file binary | [kiwi-darwin-amd64](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-amd64) | [kiwi-darwin-amd64-ns](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-amd64-ns) |
| **Windows x64 (`amd64`)** | Single GUI `.exe` | [kiwi-windows-amd64.exe](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-windows-amd64.exe) | [kiwi-windows-amd64-ns.exe](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-windows-amd64-ns.exe) |
| **Windows ARM64 (`arm64`)** | Single GUI `.exe` | [kiwi-windows-arm64.exe](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-windows-arm64.exe) | [kiwi-windows-arm64-ns.exe](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-windows-arm64-ns.exe) |
| **Linux x64 (`amd64`)** | Single-file binary | [kiwi-linux-amd64](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-linux-amd64) | [kiwi-linux-amd64-ns](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-linux-amd64-ns) |
| **Linux ARM64 (`arm64`)** | Single-file binary | [kiwi-linux-arm64](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-linux-arm64) | [kiwi-linux-arm64-ns](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-linux-arm64-ns) |
| **Checksums** | SHA-256 manifest | [SHA256SUMS.txt](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/SHA256SUMS.txt) | [SHA256SUMS.txt](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/SHA256SUMS.txt) |

```bash
# Verify downloaded kiwi artifacts against SHA256SUMS.txt
curl -fsSLO https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/SHA256SUMS.txt
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
```

</details>

<details>
<summary><strong>blueberry (视窗通)</strong> — Smooth Fullscreen Zoom &amp; Color Filter with 3-Finger Double-Tap Zoom · <code>blueberry-v0.1.9</code> · Windows / Android / Linux (Experimental)</summary>

<br>

<p align="center">
  <img src="docs/images/blueberry-icon.png" alt="blueberry (视窗通) app icon" width="112" height="112">
</p>

<h3 align="center">blueberry (视窗通)</h3>

<p align="center">
  Cross-platform smooth fullscreen magnification &amp; color-filter suite with Apple-style Three-Finger Double-Tap Zoom.<br>
  Release: <a href="https://github.com/feicong/homebrew-tap/releases/tag/blueberry-v0.1.9"><strong><code>blueberry-v0.1.9</code></strong></a>
</p>

<p align="center">
  <img src="docs/images/blueberry-hero-showcase.png" alt="blueberry Settings UI and themes showcase" width="820">
</p>

#### Highlights

- **Windows (`amd64` / `arm64`):** Hardware `Magnification.dll` fullscreen zoom & color-filter matrix, `MagSetInputTransform` + UIAccess, Precision Touchpad / Touchscreen pinch & inertia pan, three-finger double-tap & drag zoom, click-through HUD, and multi-DPI support.
- **Linux (`amd64` / `arm64`, Experimental):** Auto-detects Wayland/DE compositors (Hyprland `cursor:zoom_factor`, GNOME Shell `org.gnome.desktop.a11y.magnifier`, KDE KWin Zoom D-Bus) plus X11 `XRandR` `SetCrtcTransform` & Gamma color filter fallback.
- **Android (`arm64-v8a` APK — 1:1 iOS Global Three-Finger Zoom):** System-wide `AccessibilityService` with `TouchInteractionController` working globally across home screen & all apps: 120Hz Apple ease-out **3-finger double-tap** toggle (`1.0x ↔ targetZoom`, never single-tap), **3-finger double-tap & hold vertical drag** continuous scaling, **3-finger zoomed pan**, accurate zoomed app-icon tapping with zoom persistence, Fullscreen & Window Lens modes, translucent floating Zoom HUD, and adaptive full-bleed blueberry icon.
- **Refined UI, Cumulative What's New & Bilingual Themes:** Modern full-bleed 3D sapphire blueberry fruit icon, ExtraBold hover color-shift **`视窗通` / `Blueberry`** header, clean single-textbox bilingual **What's New** dialog preserving full reverse-chronological version history (latest version first, separated by version headers), 6 WCAG themes, and live **English / 简体中文** switching.

<p align="center">
  <img src="docs/images/blueberry-themes-and-android.png" alt="blueberry themes and live Android 3-finger zoom showcase" width="820">
</p>

#### Install `blueberry`

```bash
# Homebrew Formula — Linux only (experimental; macOS already has native built-in Zoom)
brew install feicong/tap/blueberry

# ZeroBrew (zb) — Linux single-file binary
zb install feicong/tap/blueberry
```

> **Windows & Android:** Download `blueberry-windows-*.exe` or [`blueberry-android-arm64-0.1.9.apk`](https://github.com/feicong/homebrew-tap/releases/download/blueberry-v0.1.9/blueberry-android-arm64-0.1.9.apk) directly from `blueberry-v0.1.9`.
> **macOS Note:** macOS already ships with native Accessibility Zoom, so no macOS binary is published for `blueberry`.

#### Direct Downloads (`blueberry-v0.1.9`)

All 5 platform artifacts and `SHA256SUMS.txt` are hosted in [`blueberry-v0.1.9`](https://github.com/feicong/homebrew-tap/releases/tag/blueberry-v0.1.9):

| Platform | Package Type | Download (`blueberry-v0.1.9`) |
| :--- | :--- | :--- |
| **Windows x64 (`amd64`)** | Single GUI `.exe` | [blueberry-windows-amd64.exe](https://github.com/feicong/homebrew-tap/releases/download/blueberry-v0.1.9/blueberry-windows-amd64.exe) |
| **Windows ARM64 (`arm64`)** | Single GUI `.exe` | [blueberry-windows-arm64.exe](https://github.com/feicong/homebrew-tap/releases/download/blueberry-v0.1.9/blueberry-windows-arm64.exe) |
| **Android Phone & Tablet (`arm64-v8a`)** | Android `.apk` installer | [blueberry-android-arm64-0.1.9.apk](https://github.com/feicong/homebrew-tap/releases/download/blueberry-v0.1.9/blueberry-android-arm64-0.1.9.apk) |
| **Linux x64 (`amd64`, Experimental)** | Single-file binary | [blueberry-linux-amd64](https://github.com/feicong/homebrew-tap/releases/download/blueberry-v0.1.9/blueberry-linux-amd64) |
| **Linux ARM64 (`arm64`, Experimental)** | Single-file binary | [blueberry-linux-arm64](https://github.com/feicong/homebrew-tap/releases/download/blueberry-v0.1.9/blueberry-linux-arm64) |
| **Checksums** | SHA-256 manifest | [SHA256SUMS.txt](https://github.com/feicong/homebrew-tap/releases/download/blueberry-v0.1.9/SHA256SUMS.txt) |

```bash
# Verify downloaded blueberry artifacts against SHA256SUMS.txt
curl -fsSLO https://github.com/feicong/homebrew-tap/releases/download/blueberry-v0.1.9/SHA256SUMS.txt
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
```

</details>

---

## Author

`author: feicong(fei_cong@hotmail.com)`
