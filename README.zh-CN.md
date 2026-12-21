<h1 align="center">feicong/homebrew-tap</h1>

<p align="center">
  Feicong 旗下纯 Go、零 CGO 原生跨平台桌面应用统一 <strong>Homebrew</strong> 与 <strong>ZeroBrew (<code>zb</code>)</strong> Tap 分发目录。<br>
  零 WebView · 独立单文件原生渲染 · 公开直链免鉴权安装。
</p>

<p align="center">
  <a href="README.md">English</a> | <a href="README.zh-CN.md"><strong>简体中文</strong></a>
</p>

<p align="center">
  <a href="https://github.com/feicong/homebrew-tap/releases"><img src="https://img.shields.io/badge/Releases-%E6%8C%89%E5%BA%94%E7%94%A8%E7%8B%AC%E7%AB%8B%20%3Capp%3E--v%3Ca.b.c%3E-2563EB?style=flat-square&logo=github&logoColor=white" alt="按应用独立发布"></a>
  <img src="https://img.shields.io/badge/macOS-arm64%20%7C%20amd64-111827?style=flat-square&logo=apple&logoColor=white" alt="macOS">
  <img src="https://img.shields.io/badge/Windows-amd64%20%7C%20arm64-0078D4?style=flat-square&logo=windows&logoColor=white" alt="Windows">
  <img src="https://img.shields.io/badge/Linux-amd64%20%7C%20arm64-E95420?style=flat-square&logo=linux&logoColor=white" alt="Linux">
  <img src="https://img.shields.io/badge/CGO-0%20%7C%20%E7%BA%AF%20Go%20%E5%8D%95%E6%96%87%E4%BB%B6-F59F00?style=flat-square&logo=go&logoColor=white" alt="零 CGO 纯 Go">
</p>

## 应用总览

全部跨平台预编译二进制、macOS `.app.zip` 应用包、macOS `.pkg` 一键安装包与独立 `SHA256SUMS.txt` 均直接托管在本公开仓库的 [GitHub Releases](https://github.com/feicong/homebrew-tap/releases)——**无需任何 GitHub Token 或鉴权即可下载安装**。

| 应用 | 一句话简介 | 最新标签 | 快捷安装 | 详情 |
| :---: | :--- | :---: | :--- | :---: |
| <img src="docs/images/apple-icon.png" alt="apple 红果通图标" width="40"><br>**`apple`**<br>*（红果通）* | 纯 Go 零 CGO + MyGo 原生 GPU 跨平台短剧播放器，硬件加速播放 + 纯 Go CENC 解密代理、1:1 剧场与全桌面悬浮小窗 PiP | [`apple-v0.1.1`](https://github.com/feicong/homebrew-tap/releases/tag/apple-v0.1.1) | `brew install --cask feicong/tap/apple`<br>`brew install feicong/tap/apple`<br>`zb install feicong/tap/apple` | [直达 ↓](#app-apple) |
| <img src="docs/images/app-icon.png" alt="banana 图标" width="40"><br>**`banana`**<br>与 **`banana-ns`** | 纯 Go 零 CGO 跨平台桌面端 AI Token 配额实时监控工具，支持 Claude、Gemini / Antigravity、OpenAI Codex 与 xAI Grok（MyGo GPU / NSGo 双后端） | [`banana-v0.1.1`](https://github.com/feicong/homebrew-tap/releases/tag/banana-v0.1.1) | `brew install --cask feicong/tap/banana`<br>`brew install --cask feicong/tap/banana-ns`<br>`zb install feicong/tap/banana` | [直达 ↓](#app-banana) |

### 快速接入 Tap

```bash
# 可选：先添加 Tap（直接执行 feicong/tap/<app> 安装命令同样生效）
brew tap feicong/tap
```

- **Homebrew Cask（macOS `.app` 应用包）：** 自动将原生 `.app` 安装至 `/Applications/`。
- **Homebrew 与 [ZeroBrew（`zb`）](https://github.com/lucasgelfond/zerobrew) Formula（macOS / Linux）：** 覆盖 `darwin`/`linux`（`arm64`/`amd64`）独立单文件二进制。
- **macOS Gatekeeper 说明：** 应用采用 ad-hoc 签名，首次启动如遇系统提示，请前往 **系统设置 → 隐私与安全性 → 仍要打开**，或执行 `xattr -dr com.apple.quarantine /Applications/<App>.app`。

### 按应用独立发布规范（`<app>-v<a.b.c>`）

随着更多桌面应用陆续加入本 Tap，每个应用均使用独立的 `<app>-v<a.b.c>` 版本化 GitHub Release 标签与专属 `SHA256SUMS.txt` 校验清单，彼此互不干扰：

- **`apple-v0.1.1`** → 10 个 `apple` 全平台产物 + 独立 [`SHA256SUMS.txt`](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/SHA256SUMS.txt)
- **`banana-v0.1.1`** → 20 个 `banana` / `banana-ns` 全平台产物 + 独立 [`SHA256SUMS.txt`](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/SHA256SUMS.txt)

每个 Cask 与 Formula 精确绑定各自应用的 `<app>-v#{version}` 下载地址与 SHA-256 校验和，单应用迭代发版完全独立可控。

---

<a id="app-apple"></a>
<p align="center">
  <img src="docs/images/apple-icon.png" alt="apple（红果通）应用图标" width="112" height="112">
</p>

<h2 align="center">apple（红果通）</h2>

<p align="center">
  纯 Go、零 CGO + MyGo 原生 GPU 渲染跨平台短剧播放器。<br>
  当前版本：<a href="https://github.com/feicong/homebrew-tap/releases/tag/apple-v0.1.1"><strong><code>apple-v0.1.1</code></strong></a>
</p>

### 核心特性

- **纯 Go 零 CGO 原生 GPU 架构：** 基于 MyGo 原生 GPU 渲染，零 WebView、独立单文件，跨 macOS、Windows 与 Linux 一致流畅运行。
- **硬件加速播放与纯 Go CENC 解密代理：** 原生硬件视频解码搭配内置纯 Go CENC 解密代理，无需安装任何外部播放器或运行库。
- **全维度内容发现：** 内置 **4 大频道**、**4 大热榜**与 **26 个动态题材标签**；支持**行内即时搜索与自动补全**，鼠标悬停剧集卡片即可显现 **`播放` / `Play`** 浮层一键直播。
- **1:1 沉浸剧场与全桌面悬浮小窗（PiP）：** 1:1 剧场模式提供**自动隐藏 HUD 控条**，并支持切换至**全桌面自由拖拽悬浮画中画（PiP）小窗**——**双击小窗**即可瞬时回到剧场播放视图。
- **完整个人片库与双语多主题：** 涵盖**我的片库（My Library）**、**观看历史（Watch History）**、**离线下载（Downloads）**与**设置中心（Settings）**；支持 **English / 简体中文** 实时切换及**浅色 / 深色**双主题。

### 安装 `apple`（红果通）

```bash
# Homebrew Cask — macOS 原生应用包（安装至 /Applications/Apple.app）
brew install --cask feicong/tap/apple

# Homebrew Formula — macOS / Linux 单文件二进制
brew install feicong/tap/apple

# ZeroBrew（zb）— macOS / Linux 单文件二进制
zb install feicong/tap/apple
```

> macOS 首次启动如遇 Gatekeeper 提示，请前往 **系统设置 → 隐私与安全性 → 仍要打开**，或执行：
> ```bash
> xattr -dr com.apple.quarantine /Applications/Apple.app
> ```

### 全平台直接下载（`apple-v0.1.1`）

全部 10 个平台产物与独立 `SHA256SUMS.txt` 托管于 [`apple-v0.1.1`](https://github.com/feicong/homebrew-tap/releases/tag/apple-v0.1.1)：

| 平台与架构 | 产物格式 | 直链下载（`apple-v0.1.1`） |
| :--- | :--- | :--- |
| **macOS Apple Silicon (`arm64`)** | 一键 `.pkg` 安装包 | [apple-darwin-arm64.pkg](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-darwin-arm64.pkg) |
| **macOS Intel (`amd64`)** | 一键 `.pkg` 安装包 | [apple-darwin-amd64.pkg](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-darwin-amd64.pkg) |
| **macOS Apple Silicon (`arm64`)** | 便携 `.app.zip` 应用包 | [apple-darwin-arm64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-darwin-arm64.app.zip) |
| **macOS Intel (`amd64`)** | 便携 `.app.zip` 应用包 | [apple-darwin-amd64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-darwin-amd64.app.zip) |
| **macOS Apple Silicon (`arm64`)** | 单文件二进制 | [apple-darwin-arm64](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-darwin-arm64) |
| **macOS Intel (`amd64`)** | 单文件二进制 | [apple-darwin-amd64](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-darwin-amd64) |
| **Windows x64 (`amd64`)** | 单文件 GUI `.exe` | [apple-windows-amd64.exe](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-windows-amd64.exe) |
| **Windows ARM64 (`arm64`)** | 单文件 GUI `.exe` | [apple-windows-arm64.exe](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-windows-arm64.exe) |
| **Linux x64 (`amd64`)** | 单文件二进制 | [apple-linux-amd64](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-linux-amd64) |
| **Linux ARM64 (`arm64`)** | 单文件二进制 | [apple-linux-arm64](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-linux-arm64) |
| **校验和清单** | SHA-256 校验文件 | [SHA256SUMS.txt](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/SHA256SUMS.txt) |

```bash
# 下载 apple-v0.1.1 校验和清单并校验文件完整性
curl -fsSLO https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/SHA256SUMS.txt
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
```

- **macOS：** 双击 `.pkg` 一键安装至 `/Applications/Apple.app`；或解压 `.app.zip` 后拖入 `/Applications/`。
- **Windows：** 下载 `.exe` 直接双击运行，无需安装任何运行库或 WebView2。
- **Linux：** 下载后执行 `chmod +x apple-linux-*` 即可直接运行。

---

<a id="app-banana"></a>
<p align="center">
  <img src="docs/images/app-icon.png" alt="banana 应用图标" width="112" height="112">
</p>

<h2 align="center">banana 与 banana-ns</h2>

<p align="center">
  100% 纯 Go、零 CGO 跨平台桌面端 AI Token 配额实时监控工具，支持 <strong>Claude</strong>、<strong>Gemini / Antigravity</strong>、<strong>OpenAI Codex</strong> 与 <strong>xAI Grok</strong>。<br>
  当前版本：<a href="https://github.com/feicong/homebrew-tap/releases/tag/banana-v0.1.1"><strong><code>banana-v0.1.1</code></strong></a>
</p>

<p align="center">
  <img src="docs/images/hero-showcase.png" alt="banana 菜单栏、弹窗菜单与毛玻璃悬浮条预览" width="820">
</p>

> 非官方工具。`banana` 与 Anthropic、Google、OpenAI 或 xAI 无任何关联。应用通过读取非公开用量接口展示配额，上游接口变更可能导致暂时无法刷新，直至 `banana` 更新适配。

### 安装 `banana` 与 `banana-ns`

```bash
# Homebrew Cask — macOS 原生 .app 应用包
brew install --cask feicong/tap/banana       # 默认版 — MyGo 原生 GPU 渲染后端（/Applications/banana.app）
brew install --cask feicong/tap/banana-ns    # 可选版 — NSGo 原生视图后端（/Applications/banana-ns.app）

# Homebrew Formula — macOS / Linux 单文件二进制
brew install feicong/tap/banana
brew install feicong/tap/banana-ns

# ZeroBrew（zb）— macOS / Linux 单文件二进制（/opt/zerobrew）
zb install feicong/tap/banana
zb install feicong/tap/banana-ns
```

> 首次配置向导同时自动探测 Homebrew 与 ZeroBrew（`/opt/zerobrew/prefix/bin`、`$ZEROBREW_PREFIX/bin`、`~/.zerobrew/bin`）安装的 AI CLI。
>
> macOS 首次启动如遇 Gatekeeper 提示，可执行：
> ```bash
> xattr -dr com.apple.quarantine /Applications/banana.app
> # 若安装的是 banana-ns：
> xattr -dr com.apple.quarantine /Applications/banana-ns.app
> ```

### 全平台直接下载（`banana-v0.1.1`）

全部 20 个平台产物（`banana` + `banana-ns`）与独立 `SHA256SUMS.txt` 托管于 [`banana-v0.1.1`](https://github.com/feicong/homebrew-tap/releases/tag/banana-v0.1.1)：

| 平台与架构 | 产物格式 | `banana`（MyGo GPU） | `banana-ns`（NSGo 原生视图） |
| :--- | :--- | :--- | :--- |
| **macOS Apple Silicon (`arm64`)** | 一键 `.pkg` 安装包 | [banana-darwin-arm64.pkg](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-arm64.pkg) | [banana-ns-darwin-arm64.pkg](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-ns-darwin-arm64.pkg) |
| **macOS Intel (`amd64`)** | 一键 `.pkg` 安装包 | [banana-darwin-amd64.pkg](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-amd64.pkg) | [banana-ns-darwin-amd64.pkg](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-ns-darwin-amd64.pkg) |
| **macOS Apple Silicon (`arm64`)** | 便携 `.app.zip` 应用包 | [banana-darwin-arm64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-arm64.app.zip) | [banana-darwin-arm64-ns.app.zip](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-arm64-ns.app.zip) |
| **macOS Intel (`amd64`)** | 便携 `.app.zip` 应用包 | [banana-darwin-amd64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-amd64.app.zip) | [banana-darwin-amd64-ns.app.zip](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-amd64-ns.app.zip) |
| **macOS Apple Silicon (`arm64`)** | 单文件二进制 | [banana-darwin-arm64](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-arm64) | [banana-darwin-arm64-ns](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-arm64-ns) |
| **macOS Intel (`amd64`)** | 单文件二进制 | [banana-darwin-amd64](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-amd64) | [banana-darwin-amd64-ns](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-amd64-ns) |
| **Windows x64 (`amd64`)** | 单文件 GUI `.exe` | [banana-windows-amd64.exe](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-windows-amd64.exe) | [banana-windows-amd64-ns.exe](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-windows-amd64-ns.exe) |
| **Windows ARM64 (`arm64`)** | 单文件 GUI `.exe` | [banana-windows-arm64.exe](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-windows-arm64.exe) | [banana-windows-arm64-ns.exe](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-windows-arm64-ns.exe) |
| **Linux x64 (`amd64`)** | 单文件二进制 | [banana-linux-amd64](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-linux-amd64) | [banana-linux-amd64-ns](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-linux-amd64-ns) |
| **Linux ARM64 (`arm64`)** | 单文件二进制 | [banana-linux-arm64](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-linux-arm64) | [banana-linux-arm64-ns](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-linux-arm64-ns) |
| **校验和清单** | SHA-256 校验文件 | [SHA256SUMS.txt](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/SHA256SUMS.txt) | [SHA256SUMS.txt](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/SHA256SUMS.txt) |

```bash
# 下载 banana-v0.1.1 校验和清单并校验文件完整性
curl -fsSLO https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/SHA256SUMS.txt
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
```

- **macOS：** 双击 `.pkg` 一键安装至 `/Applications/`；或下载 `.app.zip` 解压后将 `banana.app` / `banana-ns.app` 拖入 `/Applications/`。
- **Windows：** 下载 `.exe` 直接双击运行，无需安装任何运行库或 WebView2。
- **Linux：** 下载后执行 `chmod +x banana-linux-*` 即可直接运行。

### 双后端对比（`banana` vs `banana-ns`）

`banana` 同步提供两套功能完全对等的纯 Go、零 CGO 桌面渲染后端，100% 共享核心逻辑、AI 服务适配器、系统桥接、主题色板、图标资产与中英双语词典：

| | `banana` *（默认）* | `banana-ns` |
| :--- | :--- | :--- |
| **UI 渲染后端** | **MyGo**（`egoist/mygo`）— 原生 GPU 渲染与系统毛玻璃材质 | **NSGo**（`nsgo-dev/nsgo`）— 纯 Go 原生系统视图后端 |
| **CGO / WebView** | 零 CGO、零 WebView、独立单文件 | 零 CGO、零 WebView、独立单文件 |
| **功能对等性** | 完整覆盖：菜单栏/托盘、弹窗、毛玻璃悬浮条、6 套主题、调色盘、配置向导、自更新 | 完全对等：菜单栏/托盘、弹窗、毛玻璃悬浮条、6 套主题、调色盘、配置向导、自更新 |
| **Homebrew Cask** | [`Casks/banana.rb`](Casks/banana.rb) → `/Applications/banana.app` | [`Casks/banana-ns.rb`](Casks/banana-ns.rb) → `/Applications/banana-ns.app` |
| **Homebrew / ZeroBrew Formula** | [`Formula/banana.rb`](Formula/banana.rb) → `banana` | [`Formula/banana-ns.rb`](Formula/banana-ns.rb) → `banana-ns` |
| **适用人群** | 绝大多数用户，追求通透流畅的 GPU 毛玻璃质感 | 偏好原生系统视图控件或体验 NSGo 后端的用户 |

### 核心特性

- **菜单栏与系统托盘：** 在 macOS 顶部菜单栏以 2x Retina 清晰绘制醒目的金色香蕉图标与全部已启用服务的粗体实时百分比（支持 `12–20pt` 字号滑块，默认 `17pt`，充分利用完整 `22pt` 菜单栏高度）；在 Windows 与 Linux 系统托盘动态绘制香蕉电量环徽章与多行悬浮提示。**右键点击托盘图标**即可呼出快捷菜单（立即刷新、暂停/恢复刷新、显隐悬浮条、翻转横竖排、主柱调色盘、6 套主题子菜单、设置、退出）。
- **共享弹窗菜单（`b · a · n · a · n · a`）：** 点击托盘图标或悬浮条即可展开全部限额明细（5 小时会话、周限额、按模型分级限额与 24 小时池），支持剩余/已用百分比切换、**迷你消耗趋势微图（Sparkline）**、重置倒计时或具体时刻、下次刷新倒计时、悬停提示、更新横幅与内嵌 What's New。
- **中/英双语界面、全局快捷键与低功耗暂停：** 支持 **Auto（自动跟随系统语言）/ English / 简体中文** 实时切换、全局快捷键（`CmdOrCtrl+Shift+B`）一键呼出面板/菜单，以及一键**暂停刷新**低功耗模式。
- **通透毛玻璃悬浮条：** 纯原生渲染、不抢占焦点的桌面置顶悬浮条。
  - 鼠标移至边缘控制带显现拖拽胶囊与高光边，单击即可在**竖排 / 横排**间无缝翻转并锁定右上角位置；任意位置拖拽即可自由停靠。
  - 默认 **`44pt` 纤细单柱**；在 **Settings → Display** 开启 **Double bars** 后，仅在可见服务同时具备会话与周限额时智能展开为 **`80pt`** 双柱。
  - 支持多屏与全屏显示范围切换（默认 `All screens & full-screen`，可切 `Main screen only`）、透明度滑块（`0–100%`）、可选已登录用户名显示（默认关闭），以及自定义**主柱调色盘（Bar color）**——**右键点击悬浮条任意位置**或在 **Settings → Floating panel → Bar color** 点击 **Choose…** 即可呼出原生交互式调色盘（精选色板 + 实时 HSB/RGB/Hex 取色 + 一键恢复默认；自动派生协调的加深底层色，并保留警告/严重告警色彩覆盖）。
- **6 套内置多主题实时热切换：** 在 **Settings → Display → Theme** 或通过 `--theme <name>` 实时切换并同步作用于全部窗口：**Dark**（默认）、**System**（实时跟随系统深/浅色）、**Light**、**Solarized Light**、**Dracula**、**Banana Gold**。

<p align="center">
  <img src="docs/images/themes-showcase.png" alt="banana 六套内置多主题预览" width="820">
</p>

- **配速耗尽预测与低余量告警：** 基于 15 分钟滑动窗口预测消耗速度，当额度将在重置前耗尽时展示 `empty in X`；剩余不足 **30 分钟** 时，菜单栏与悬浮条闪烁橙色香蕉闪电警示微标（可在设置中开关）。
- **阈值告警、满血重置提醒与免打扰时段：** 自定义 **Warning**（默认 `65%`）与 **Critical**（默认 `85%`）阈值，支持悬浮条闪烁角标、原生系统通知及无焦点置顶严重告警卡片；支持配额耗尽后重置回满时的**满血恢复通知**、可配置**免打扰时段（Quiet Hours）**（默认 `23:00–08:00`），以及系统休眠唤醒后自动补刷。
- **首次引导配置向导与设置中心：** 自动探测各 AI CLI 安装与登录态（已登录 Antigravity `agy` 时即刻识别为 `Ready`、无终端阻塞），缺失或未登录时支持通过官方安装脚本（或官方安装指南）配置并一键拉起登录。

<p align="center">
  <img src="docs/images/settings-and-setup.png" alt="banana 设置窗口、调色盘与配置向导预览" width="820">
</p>

- **单文件自更新：** 自动检查 GitHub Releases、校验 `SHA256SUMS.txt` 并执行原子替换升级。
- **一键复制脱敏诊断：** 在 **Settings → Troubleshooting** 复制不含任何 Token、邮箱或服务器错误正文的诊断报告。

### 环境要求与支持服务

- **操作系统（仅 64 位）：**
  - **macOS 13+**（`arm64` / `amd64`）— 原生 `.app` 应用包、`.pkg` 安装包或单文件二进制
  - **Windows 10 / 11**（`amd64` / `arm64`）— 单文件 GUI `.exe`（内嵌图标与 PerMonitorV2 高 DPI 清单）
  - **Linux**（`amd64` / `arm64`）— 独立单文件二进制
- **支持的 AI 服务（均可在 Settings → Providers 随时开关）：**
  - **Claude Code** *（默认开启）*：已订阅并登录的 [Claude Code](https://claude.com/claude-code)。
  - **Gemini / Antigravity** *（默认开启）*：已通过 Google OAuth 登录的 Antigravity CLI（`agy`）或 [Gemini CLI](https://github.com/google-gemini/gemini-cli)。
  - **OpenAI Codex** *（默认关闭）*：已登录 ChatGPT 的 [Codex CLI](https://github.com/openai/codex)。
  - **xAI Grok** *（默认关闭）*：已登录的 [Grok CLI](https://x.ai/cli)。

### 工作原理

| | Claude | Gemini / Antigravity | OpenAI Codex | xAI Grok |
| :--- | :--- | :--- | :--- | :--- |
| **默认启用** | 开启 | 开启 | 关闭 | 关闭 |
| **只读凭证来源** | `~/.claude/.credentials.json`（`$CLAUDE_CONFIG_DIR`）或系统凭据库回退（`Claude Code-credentials`） | `~/.gemini/antigravity-cli/antigravity-oauth-token`、`~/.gemini/oauth_creds.json`，或系统凭据库回退（`gemini`/`antigravity-unified`、`gemini`/`antigravity`、`gemini-cli-oauth`） | `$CODEX_HOME/auth.json` 或 `~/.codex/auth.json` | `$GROK_HOME/auth.json` 或 `~/.grok/auth.json` |
| **用量查询端点** | `api.anthropic.com/api/oauth/usage` | `{daily-,}cloudcode-pa.googleapis.com/v1internal:retrieveUserQuotaSummary` / `retrieveUserQuota` | `chatgpt.com/backend-api/wham/usage` | `cli-chat-proxy.grok.com/v1/billing?format=credits` |

- **刷新策略：** 每 **5 分钟**自动刷新一次（手动刷新防抖：Claude/OpenAI 为 60 秒，Grok/Gemini 为 270 秒）；配额临近耗尽时提升至每 **2 分钟**采样以确保低余量提醒及时触达。
- **严格只读凭证：** `banana` 仅读取本地已有登录凭证，绝不读取 `refresh_token`，也绝不改写任何 CLI 凭证文件。
- **可选 Claude 自动续期：** 当 Claude 令牌过期时，可在 **Settings → Providers** 中启用后台单次调用 `claude` 自动续期（每小时最多触发一次）。
- **限流与断网恢复：** 遇 HTTP 429 时严格遵守 `Retry-After`（封顶 24 小时）或按 `15m → 30m → 60m → 120m` 指数退避，且与账号指纹绑定；断网重连后自动分批补刷。

### 隐私、安全与命令行参数（`banana`）

- **默认零遥测：** `banana` 不向任何第三方服务器发送统计或心跳数据。
- **硬化网络客户端：** 严格方法与固定端点白名单、禁用重定向、禁用 Cookie、256 KB 响应体上限。
- **全链路日志脱敏：** Token、JWT、账号邮箱及服务器原始错误正文绝不写入日志或诊断报告。
- **本地数据存储目录：**
  - **macOS：** `~/Library/Application Support/banana/` 与 `~/Library/Caches/com.feicong.banana/updates/`
  - **Windows：** `%AppData%\banana\` 与 `%LocalAppData%\banana\updates\`
  - **Linux：** `$XDG_CONFIG_HOME/banana/`（`~/.config/banana/`）与 `$XDG_CACHE_HOME/banana/updates/`

| 参数 | 说明 |
| :--- | :--- |
| `--version` | 输出版本号、提交号、构建时间与平台信息。 |
| `--diagnostics` | 在终端打印脱敏诊断报告并退出。 |
| `--theme <name>` | 覆盖界面主题（`system`、`dark`、`light`、`solarized-light`、`dracula`、`banana`）。 |
| `--hidden` | 静默启动至托盘，不立即显示悬浮条。 |
| `--reset-panel` | 重置已保存的悬浮条屏幕坐标。 |

### `banana` 致谢

- 感谢 [`gilador/gas`](https://github.com/gilador/gas) 带来的原始 AI Token 配额监控设计灵感、交互打磨与安全架构范式。
- 感谢 [`egoist/mygo`](https://github.com/egoist/mygo) 提供的默认纯 Go 原生 GPU 界面、托盘、弹窗与系统毛玻璃渲染后端。
- 感谢 [`nsgo-dev/nsgo`](https://github.com/nsgo-dev/nsgo) 提供的对等纯 Go 原生视图（`-ns`）渲染后端。
- 感谢 [`ebitengine/purego`](https://github.com/ebitengine/purego) 提供的零 CGO 跨平台原生系统桥接能力。
