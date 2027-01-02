<h1 align="center">feicong/homebrew-tap</h1>

<p align="center">
  Feicong 旗下跨平台桌面与移动效率应用统一 <strong>Homebrew</strong> 与 <strong>ZeroBrew (<code>zb</code>)</strong> Tap 分发目录。<br>
  轻量原生桌面与移动应用 · 全平台直链下载 · 无需 GitHub Token。
</p>

<p align="center">
  <a href="README.md">English</a> | <a href="README.zh-CN.md"><strong>简体中文</strong></a>
</p>

<p align="center">
  <a href="https://github.com/feicong/homebrew-tap/releases"><img src="https://img.shields.io/badge/Releases-%E6%8C%89%E5%BA%94%E7%94%A8%E7%8B%AC%E7%AB%8B%20%3Capp%3E--v%3Ca.b.c%3E-2563EB?style=flat-square&logo=github&logoColor=white" alt="按应用独立发布"></a>
  <img src="https://img.shields.io/badge/macOS-arm64%20%7C%20amd64-111827?style=flat-square&logo=apple&logoColor=white" alt="macOS">
  <img src="https://img.shields.io/badge/Windows-amd64%20%7C%20arm64-0078D4?style=flat-square&logo=windows&logoColor=white" alt="Windows">
  <img src="https://img.shields.io/badge/Linux-amd64%20%7C%20arm64-E95420?style=flat-square&logo=linux&logoColor=white" alt="Linux">
  <img src="https://img.shields.io/badge/Android-%E6%89%8B%E6%9C%BA%20%26%20TV-3DDC84?style=flat-square&logo=android&logoColor=white" alt="Android 手机与电视">
</p>

## 快速接入 Tap

```bash
# 可选：先添加 Tap（直接执行 feicong/tap/<app> 安装命令同样生效）
brew tap feicong/tap
```

- **Homebrew Cask（macOS `.app` 应用包）：** 自动将原生 `.app` 安装至 `/Applications/`。
- **Homebrew 与 [ZeroBrew（`zb`）](https://github.com/lucasgelfond/zerobrew) Formula：** 安装独立单文件二进制。
- **按应用独立发布规范（`<app>-v<a.b.c>`）：** 每个应用均使用独立版本化 GitHub Release 标签（`apple-v0.5.1`、`banana-v0.1.11`、`kiwi-v0.2.14`、`blueberry-v0.1.9`）与专属 `SHA256SUMS.txt` 校验清单，托管于公开 [GitHub Releases](https://github.com/feicong/homebrew-tap/releases)——**无需任何 GitHub Token 即可下载安装**。
- **macOS Gatekeeper 说明：** 应用采用 ad-hoc 签名，首次启动如遇系统提示，请前往 **系统设置 → 隐私与安全性 → 仍要打开**，或执行 `xattr -dr com.apple.quarantine /Applications/<App>.app`。

## 应用总览

| 应用 | 一句话简介 | 最新标签 | 支持平台 | 快捷安装 |
| :---: | :--- | :---: | :--- | :--- |
| <img src="docs/images/apple-icon.png" alt="apple 红果通图标" width="40"><br>**`apple`**<br>*（红果通）* | 跨平台短剧与漫画播放器，支持多源聚合、分辨率感知智能全屏、多季联播切换、店长推荐专区、1:1 跟手分屏抽屉切集、防误触锁屏刷剧、下载全部删除与竖屏漫画阅读器 | [`apple-v0.5.1`](https://github.com/feicong/homebrew-tap/releases/tag/apple-v0.5.1) | macOS · Windows · Linux · Android 手机/电视 | `brew install --cask feicong/tap/apple`<br>`brew install feicong/tap/apple`<br>`zb install feicong/tap/apple` |
| <img src="docs/images/app-icon.png" alt="banana 图标" width="40"><br>**`banana`** 与 **`banana-ns`**<br>*（词元通）* | 跨平台桌面端 AI Token 配额与用量实时监控工具，支持 Claude、Gemini / Antigravity、OpenAI Codex 与 xAI Grok，提供菜单栏实时占比、悬浮条与配额告警 | [`banana-v0.1.11`](https://github.com/feicong/homebrew-tap/releases/tag/banana-v0.1.11) | macOS · Windows · Linux | `brew install --cask feicong/tap/banana`<br>`brew install --cask feicong/tap/banana-ns`<br>`zb install feicong/tap/banana` |
| <img src="docs/images/kiwi-icon.png" alt="kiwi 访达通图标" width="40"><br>**`kiwi`** 与 **`kiwi-ns`**<br>*（访达通）* | 极速访达直达终端与编辑器启动器，内置全彩绿色奇异果访达顶部一级右键菜单、原生工具栏按钮与 3 步交互引导动画，支持 10 款终端与 18 款编辑器/IDE | [`kiwi-v0.2.14`](https://github.com/feicong/homebrew-tap/releases/tag/kiwi-v0.2.14) | macOS · Windows · Linux | `brew install --cask feicong/tap/kiwi`<br>`brew install --cask feicong/tap/kiwi-ns`<br>`zb install feicong/tap/kiwi` |
| <img src="docs/images/blueberry-icon.png" alt="blueberry 视窗通图标" width="40"><br>**`blueberry`**<br>*（视窗通）* | 跨平台丝滑全屏缩放与色彩滤镜套件，原生支持苹果同款三指双击放大，覆盖 Windows、Android 与 Linux（实验性） | [`blueberry-v0.1.9`](https://github.com/feicong/homebrew-tap/releases/tag/blueberry-v0.1.9) | Windows · Android · Linux（实验性） | Windows / Android 直链下载<br>`brew install feicong/tap/blueberry` *（Linux）* |

---

## 应用详情

点击下方任意应用标题即可展开查看高清界面预览、完整核心特性、安装方式与全平台直链下载表（默认折叠收起）。

<details>
<summary><strong>apple（红果通）</strong> — 跨平台短剧与漫画播放器 · <code>apple-v0.5.1</code> · macOS / Windows / Linux / Android 手机与电视</summary>

<br>

<p align="center">
  <img src="docs/images/apple-icon.png" alt="apple（红果通）应用图标" width="112" height="112">
</p>

<h3 align="center">apple（红果通）</h3>

<p align="center">
  覆盖 macOS、Windows、Linux 与 Android 手机/平板/电视的跨平台短剧与竖屏漫画播放器。<br>
  当前版本：<a href="https://github.com/feicong/homebrew-tap/releases/tag/apple-v0.5.1"><strong><code>apple-v0.5.1</code></strong></a>
</p>

<p align="center">
  <img src="docs/images/apple-hero-showcase.png" alt="apple 发现页多源聚合与即时自动补全预览" width="820">
</p>

#### 核心特性

- **默认「全部」多源聚合：** 并发聚合**红果短剧**、**番茄短剧**、**河马短剧**与自定义 **AppleCMS V10（苹果CMS）**片源，自动去重并展示卡片左上角来源徽章；涵盖**真人剧 / 漫剧 / AI剧 / 漫画** 4 大频道、热门榜单与 26 个动态题材标签。
- **15 类「漫画」、「只看全本免费」与竖屏漫画阅读器：** 内置丝滑竖屏条漫阅读器，支持 15 个漫画分类、「只看全本免费」筛选、章节抽屉、键盘翻页与**剧库**收藏。
- **内存 + 磁盘二级 SWR 预缓存与 0ms 搜索补全：** 后台静默刷新多频道片单并本地索引 Top-300 热门标题，实现 **0ms** 行内搜索自动补全、可删除搜索历史，以及粘贴分享链接或 19 位剧集 ID 直达播放。
- **分辨率感知智能全屏、多季短剧跨季切换与「店长推荐」专区：**
  - **智能全屏（`Auto Fill` 默认）：** 自动分析视频与窗口/屏幕分辨率及横竖屏比例，严格居中显示并重点保护上下人物头部与底部字幕（桌面宽屏看竖屏剧、竖屏手机看横屏剧零单侧/上下裁切，手机竖屏看 `9:16` 短剧无黑边满屏），同时提供`居中裁剪`/`完整适配`/`拉伸铺满`手动切换。
  - **自适应多季与系列合集切换：** 自动聚合完整分季与「之」字系列作品并严格去重，数字分季以紧凑低高度 4 列网格展示（零横向滚动条，多季可折叠展开），命名系列自动切换为每行一条完整展示全称，在桌面端剧场、手机端选集抽屉与 Android TV 中一键跨季连播。
  - **「店长推荐」专区与全站星级徽章：** 紧邻「漫画」右侧新增「店长推荐」分类，精选 36 部 100% 实测直达播放的 `★★★★` / `★★★★★` 口碑好剧，全站卡片与多季列表绘制完整星标并展示店长评语，同步升级番茄与红果搜索命中率。
- **1:1 真实画面分屏抽屉切集、多集预缓存、1000 封面本地 LRU 缓存、底栏播放控制、实时观看记录与锁屏刷剧：** 硬件加速剧场支持 **1:1 跟手上下分屏抽屉切集**（滑动时直接呈现下一集/上一集的真实视频画面截图）、**多集视频预缓存**（默认预缓存 3 集，设置页可调 `0–5` 集，本地 `200 MiB` LRU 保障自动下一集与切集丝滑秒开）、**1000 张 / 80 MiB 封面本地持久化 LRU 缓存**（支持设置页查看与一键清理）、**移动端底部控制栏**（将上一集/播放暂停/下一集移至最底部工具行，不再遮挡画面正中）、**全平台实时精确观看记录持久化**（每次切集、滑动、自动连播、暂停、退出剧场与切后台均立即落盘并防旧集回调覆盖，重开精准续播当前集）、**长按画面 `2.0x`/`3.0x` 倍速播放**（松手即恢复）、**左右滑动平滑拖进度**、**单指/双指双击切换全屏**、可选**左右边缘滑动调亮度/音量**（设置默认关闭，关闭时画面任意区域上下滑直接切集）、**右侧锁头防误触刷剧模式**（锁定全屏自动连播至全剧完结并带 Toast 提示）以及**悬浮画中画（PiP）小窗**。
- **下载管理全部删除、局域网 DLNA 投屏与累计更新日志：** 桌面与手机端下载管理新增「全部删除」与确认弹窗（安全终止进行中任务并清理本地文件）；支持局域网智能电视 DLNA 投屏与关闭确认弹窗，新版本首次打开以单一简洁可滚动文本框呈现中英文**完整倒序历史更新日志**（最新版本置顶，按版本号清晰分段）。
- **轻量 Android 全屏自适应安装包（`9.36 MiB`，减小 `55.8%`）与固定正式签名：** 单一 `arm64-v8a` 安装包（`apple-android-arm64-0.5.1.apk`，通过原生 ZIP DEFLATE 压缩与标准化 `libapp.so` 打包将安装包从 `21.18 MiB` 缩减至 `9.36 MiB`，采用固定正式签名支持原地覆盖升级），自动适配手机竖屏、手机横屏（单行紧凑顶栏、可滚动侧边导航栏、挖孔/刘海安全区避让与 2–5 列自适应网格）、折叠屏、平板与大屏 **Android TV**（`≥900dp × ≥500dp` + 遥控器方向键焦点记忆），支持真全屏无白边黑边、一键横竖屏旋转与 60–120fps 丝滑动效。

<p align="center">
  <img src="docs/images/apple-theater-and-manga.png" alt="apple 剧场硬件播放、悬浮小窗、DLNA 投屏与竖屏漫画阅读器预览" width="820">
</p>

<p align="center">
  <img src="docs/images/apple-themes-and-devices.png" alt="apple 深色设置中心、10-Foot Android TV 与 Android 手机端预览" width="820">
</p>

#### 安装 `apple`（红果通）

```bash
# Homebrew Cask — macOS 原生应用包（安装至 /Applications/Apple.app）
brew install --cask feicong/tap/apple

# Homebrew Formula — macOS / Linux 单文件二进制
brew install feicong/tap/apple

# ZeroBrew（zb）— macOS / Linux 单文件二进制
zb install feicong/tap/apple
```

> **Android 手机 / 平板 / 电视：** 直接下载 [`apple-android-arm64-0.5.1.apk`](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-android-arm64-0.5.1.apk) 安装。
>
> **macOS Gatekeeper 说明：** 首次启动如遇提示，请前往 **系统设置 → 隐私与安全性 → 仍要打开**，或执行 `xattr -dr com.apple.quarantine /Applications/Apple.app`。

#### 全平台直接下载（`apple-v0.5.1`）

全部 11 个平台产物（10 个桌面端 + Android APK）与独立 `SHA256SUMS.txt` 托管于 [`apple-v0.5.1`](https://github.com/feicong/homebrew-tap/releases/tag/apple-v0.5.1)：

| 平台与架构 | 产物格式 | 直链下载（`apple-v0.5.1`） |
| :--- | :--- | :--- |
| **macOS Apple Silicon (`arm64`)** | 一键 `.pkg` 安装包 | [apple-darwin-arm64.pkg](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-darwin-arm64.pkg) |
| **macOS Intel (`amd64`)** | 一键 `.pkg` 安装包 | [apple-darwin-amd64.pkg](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-darwin-amd64.pkg) |
| **macOS Apple Silicon (`arm64`)** | 便携 `.app.zip` 应用包 | [apple-darwin-arm64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-darwin-arm64.app.zip) |
| **macOS Intel (`amd64`)** | 便携 `.app.zip` 应用包 | [apple-darwin-amd64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-darwin-amd64.app.zip) |
| **macOS Apple Silicon (`arm64`)** | 单文件二进制 | [apple-darwin-arm64](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-darwin-arm64) |
| **macOS Intel (`amd64`)** | 单文件二进制 | [apple-darwin-amd64](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-darwin-amd64) |
| **Windows x64 (`amd64`)** | 单文件 GUI `.exe` | [apple-windows-amd64.exe](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-windows-amd64.exe) |
| **Windows ARM64 (`arm64`)** | 单文件 GUI `.exe` | [apple-windows-arm64.exe](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-windows-arm64.exe) |
| **Linux x64 (`amd64`)** | 单文件二进制 | [apple-linux-amd64](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-linux-amd64) |
| **Linux ARM64 (`arm64`)** | 单文件二进制 | [apple-linux-arm64](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-linux-arm64) |
| **Android 手机 / 平板 / 电视 (`arm64-v8a`)** | 统一 `.apk` 安装包 | [apple-android-arm64-0.5.1.apk](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/apple-android-arm64-0.5.1.apk) |
| **校验和清单** | SHA-256 校验文件 | [SHA256SUMS.txt](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/SHA256SUMS.txt) |

```bash
# 下载 apple-v0.5.1 校验和清单并校验文件完整性
curl -fsSLO https://github.com/feicong/homebrew-tap/releases/download/apple-v0.5.1/SHA256SUMS.txt
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
```

</details>

<details>
<summary><strong>banana 与 banana-ns（词元通）</strong> — 跨平台桌面端 AI Token 配额与用量监控工具 · <code>banana-v0.1.11</code> · macOS / Windows / Linux</summary>

<br>

<p align="center">
  <img src="docs/images/app-icon.png" alt="banana 应用图标" width="112" height="112">
</p>

<h3 align="center">banana 与 banana-ns（词元通）</h3>

<p align="center">
  跨平台桌面端 AI Token 配额与用量实时监控工具，支持 <strong>Claude</strong>、<strong>Gemini / Antigravity</strong>、<strong>OpenAI Codex</strong> 与 <strong>xAI Grok</strong>。<br>
  当前版本：<a href="https://github.com/feicong/homebrew-tap/releases/tag/banana-v0.1.11"><strong><code>banana-v0.1.11</code></strong></a>
</p>

<p align="center">
  <img src="docs/images/hero-showcase.png" alt="banana 菜单栏、弹窗菜单与毛玻璃悬浮条预览" width="820">
</p>

> 非官方工具。`banana` 与 Anthropic、Google、OpenAI 或 xAI 无任何关联。应用通过读取非公开用量接口展示配额，上游接口变更可能导致暂时无法刷新，直至 `banana` 更新适配。

#### 核心特性

- **菜单栏与系统托盘：** macOS 顶部菜单栏 2x Retina 绘制醒目金色香蕉图标与全部已启用服务的粗体实时百分比（支持 `12–20pt` 字号调节）；Windows / Linux 托盘动态绘制香蕉电量环徽章，右键一键呼出快捷菜单。
- **共享弹窗菜单（`b · a · n · a · n · a`）：** 完整呈现 5 小时会话、周限额、按模型分级限额与 24 小时池，提供剩余/已用切换、**迷你消耗趋势微图（Sparkline）**与重置倒计时。
- **通透毛玻璃悬浮条与 6 套主题：** 置顶不抢占焦点，单击边缘即可横竖排翻转，支持 `44pt` 单柱 / `80pt` 智能双柱、原生 HSB/RGB/Hex **调色盘**，以及 **Dark / System / Light / Solarized Light / Dracula / Banana Gold** 六套主题实时热切换。
- **配速耗尽预测、告警、累计更新日志与配置向导：** 15 分钟滑动窗口预测耗尽时间（`empty in X`）、可自定义警告/严重告警阈值与免打扰时段（DND）、自动识别 Homebrew 与 ZeroBrew 安装的 AI CLI、升级自动同步 `app_version` 并在新版本首次启动双版本以单一简洁可滚动文本框呈现中英文**完整倒序历史更新日志**（最新版本置顶，按版本号清晰分段）、原子单文件自更新与只读脱敏诊断报告。
- **双界面版本可选：** 默认提供 **`banana`**（标准版，带毛玻璃视觉效果），同时提供功能完全对等的 **`banana-ns`**（macOS 系统原生界面版）。

<p align="center">
  <img src="docs/images/themes-showcase.png" alt="banana 六套内置多主题预览" width="820">
</p>

<p align="center">
  <img src="docs/images/settings-and-setup.png" alt="banana 设置窗口、调色盘与配置向导预览" width="820">
</p>

#### 安装 `banana` 与 `banana-ns`

```bash
# Homebrew Cask — macOS 原生 .app 应用包
brew install --cask feicong/tap/banana       # 标准版（/Applications/banana.app）
brew install --cask feicong/tap/banana-ns    # macOS 系统原生界面版（/Applications/banana-ns.app）

# Homebrew Formula — macOS / Linux 单文件二进制
brew install feicong/tap/banana
brew install feicong/tap/banana-ns

# ZeroBrew（zb）— macOS / Linux 单文件二进制
zb install feicong/tap/banana
zb install feicong/tap/banana-ns
```

#### 全平台直接下载（`banana-v0.1.11`）

全部 20 个平台产物（`banana` + `banana-ns`）与独立 `SHA256SUMS.txt` 托管于 [`banana-v0.1.11`](https://github.com/feicong/homebrew-tap/releases/tag/banana-v0.1.11)：

| 平台与架构 | 产物格式 | `banana`（标准版） | `banana-ns`（系统原生界面版） |
| :--- | :--- | :--- | :--- |
| **macOS Apple Silicon (`arm64`)** | 一键 `.pkg` 安装包 | [banana-darwin-arm64.pkg](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-arm64.pkg) | [banana-ns-darwin-arm64.pkg](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-ns-darwin-arm64.pkg) |
| **macOS Intel (`amd64`)** | 一键 `.pkg` 安装包 | [banana-darwin-amd64.pkg](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-amd64.pkg) | [banana-ns-darwin-amd64.pkg](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-ns-darwin-amd64.pkg) |
| **macOS Apple Silicon (`arm64`)** | 便携 `.app.zip` 应用包 | [banana-darwin-arm64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-arm64.app.zip) | [banana-darwin-arm64-ns.app.zip](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-arm64-ns.app.zip) |
| **macOS Intel (`amd64`)** | 便携 `.app.zip` 应用包 | [banana-darwin-amd64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-amd64.app.zip) | [banana-darwin-amd64-ns.app.zip](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-amd64-ns.app.zip) |
| **macOS Apple Silicon (`arm64`)** | 单文件二进制 | [banana-darwin-arm64](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-arm64) | [banana-darwin-arm64-ns](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-arm64-ns) |
| **macOS Intel (`amd64`)** | 单文件二进制 | [banana-darwin-amd64](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-amd64) | [banana-darwin-amd64-ns](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-darwin-amd64-ns) |
| **Windows x64 (`amd64`)** | 单文件 GUI `.exe` | [banana-windows-amd64.exe](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-windows-amd64.exe) | [banana-windows-amd64-ns.exe](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-windows-amd64-ns.exe) |
| **Windows ARM64 (`arm64`)** | 单文件 GUI `.exe` | [banana-windows-arm64.exe](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-windows-arm64.exe) | [banana-windows-arm64-ns.exe](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-windows-arm64-ns.exe) |
| **Linux x64 (`amd64`)** | 单文件二进制 | [banana-linux-amd64](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-linux-amd64) | [banana-linux-amd64-ns](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-linux-amd64-ns) |
| **Linux ARM64 (`arm64`)** | 单文件二进制 | [banana-linux-arm64](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-linux-arm64) | [banana-linux-arm64-ns](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/banana-linux-arm64-ns) |
| **校验和清单** | SHA-256 校验文件 | [SHA256SUMS.txt](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/SHA256SUMS.txt) | [SHA256SUMS.txt](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/SHA256SUMS.txt) |

```bash
# 下载 banana-v0.1.11 校验和清单并校验文件完整性
curl -fsSLO https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.11/SHA256SUMS.txt
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
```

</details>

<details>
<summary><strong>kiwi 与 kiwi-ns（访达通）</strong> — 极速访达直达终端与编辑器启动器 · <code>kiwi-v0.2.14</code> · macOS / Windows / Linux</summary>

<br>

<p align="center">
  <img src="docs/images/kiwi-icon.png" alt="kiwi（访达通）应用图标" width="112" height="112">
</p>

<h3 align="center">kiwi 与 kiwi-ns（访达通）</h3>

<p align="center">
  极速访达直达终端与编辑器启动器，支持访达一级右键菜单与工具栏一键打开。<br>
  当前版本：<a href="https://github.com/feicong/homebrew-tap/releases/tag/kiwi-v0.2.14"><strong><code>kiwi-v0.2.14</code></strong></a>
</p>

<p align="center">
  <img src="docs/images/kiwi-hero-showcase.png" alt="kiwi 浅色与深色偏好设置预览" width="820">
</p>

#### 核心特性

- **访达顶部一级右键菜单（全彩绿色奇异果图标）+ 目录右键双入口与引导教程：** 内置原生 macOS 访达扩展，直接在访达右键菜单**顶层**展示带醒目全彩绿色奇异果图标的操作入口（无需展开「快速操作」或「服务」）：右键文件直接以已配置的**编辑器**打开（`用 <编辑器> 打开`，支持多选），右键文件夹、空白处或侧边栏目录时同时并存**在 `<终端>` 中打开**与**用 `<编辑器>` 打开目录**，并可在偏好设置中自由配置**目录右键打开终端位置**（默认直接进入**选中子目录**，也可选保持**当前窗口目录**），覆盖系统盘、主目录与全部外接卷；偏好设置「访达与触发」内置交互式 3 步**引导教程**。
- **10 款现代终端：** 全面支持 Terminal.app、iTerm2、Ghostty、Warp（`new_tab` / `new_window`）、Kitty（`--single-instance --instance-group 1`）、Alacritty、WezTerm、Tabby、Hyper、Rio，支持新标签页/新窗口与可选打开后自动清屏。
- **18 款编辑器 / IDE 与自定义 `.app`：** 区分**默认终端**与**默认编辑器**，精准处理「文件 vs 目录」语义（终端打开文件夹或文件父目录；编辑器直接打开多选文件）。自动探测 VS Code、VS Code Insiders、VSCodium、Cursor、Zed、Sublime Text、Antigravity、BBEdit、Nova、Xcode、Typora、Obsidian、JetBrains 全家桶（GoLand / IntelliJ IDEA / PyCharm / WebStorm / CLion / Android Studio）、Finder 新标签页，并支持自定义 `.app` 与命令模板。
- **3 组访达前台全局快捷键与实用工具：** 独立配置**在终端打开（`⌘⇧K`）**、**在编辑器打开（`⌘⇧E`）**与**复制路径（`⌘⇧C`）**，可选仅在访达前台生效；支持**复制路径**（纯 POSIX 或 Shell 转义格式）与**快速新建文件**（`.txt`、`.md`、`.go`、`.sh`、`.json`、`.py` 自动递增命名）。
- **5 大原生 macOS 触发入口：** **访达顶部一级右键菜单**（`KiwiFinderSync.appex`，清晰 `16×16pt` Retina 全彩绿色奇异果图标）、**无下拉箭头单图标访达工具栏**（按住 `⌘` 将 `/Applications/Kiwi.app` 拖至访达工具栏，单击默认直开当前访达窗口目录终端，支持配置打开选中的子目录；双击应用或按住 `⌥ Option` 打开偏好设置）、带当前版本号的鲜绿全彩访达通**菜单栏快捷切换器**、原生 `NSServices` + 一键**访达快速操作安装器**，以及完整 `kiwi` CLI（`alias cdf='cd "$(kiwi --finder-path)"'`）。
- **3 步 60fps 交互引导动画、累计更新日志与双语多主题：** 首次启动展示 3 步访达交互引导动画，新版本首次打开以单一简洁可滚动文本框呈现中英文**完整倒序历史更新日志**（最新版本置顶，按版本号清晰分段），并支持 **English / 简体中文** 与 **跟随系统 / 浅色 / 深色** 实时切换。

<p align="center">
  <img src="docs/images/kiwi-onboarding-guide.png" alt="kiwi 三步交互式动画设置引导预览" width="820">
</p>

<p align="center">
  <img src="docs/images/kiwi-themes-showcase.png" alt="kiwi 浅色/深色与中/英文界面预览" width="820">
</p>

#### 安装 `kiwi` 与 `kiwi-ns`（访达通）

```bash
# Homebrew Cask — macOS 原生 .app 应用包
brew install --cask feicong/tap/kiwi       # 标准版（/Applications/Kiwi.app）
brew install --cask feicong/tap/kiwi-ns    # macOS 系统原生界面版（/Applications/Kiwi-ns.app）

# Homebrew Formula — macOS / Linux 单文件二进制
brew install feicong/tap/kiwi
brew install feicong/tap/kiwi-ns

# ZeroBrew（zb）— macOS / Linux 单文件二进制
zb install feicong/tap/kiwi
zb install feicong/tap/kiwi-ns
```

> **macOS Gatekeeper 说明：** 首次启动如遇提示，请前往 **系统设置 → 隐私与安全性 → 仍要打开**，或执行 `xattr -dr com.apple.quarantine /Applications/Kiwi.app`。

#### 全平台直接下载（`kiwi-v0.2.14`）

全部 20 个平台产物（`kiwi` + `kiwi-ns`，macOS `.app.zip` 与 `.pkg` 内嵌并独立签名访达右键扩展）与独立 `SHA256SUMS.txt` 托管于 [`kiwi-v0.2.14`](https://github.com/feicong/homebrew-tap/releases/tag/kiwi-v0.2.14)：

| 平台与架构 | 产物格式 | `kiwi`（标准版） | `kiwi-ns`（系统原生界面版） |
| :--- | :--- | :--- | :--- |
| **macOS Apple Silicon (`arm64`)** | 一键 `.pkg` 安装包 | [kiwi-darwin-arm64.pkg](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-arm64.pkg) | [kiwi-ns-darwin-arm64.pkg](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-ns-darwin-arm64.pkg) |
| **macOS Intel (`amd64`)** | 一键 `.pkg` 安装包 | [kiwi-darwin-amd64.pkg](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-amd64.pkg) | [kiwi-ns-darwin-amd64.pkg](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-ns-darwin-amd64.pkg) |
| **macOS Apple Silicon (`arm64`)** | 便携 `.app.zip` 应用包 | [kiwi-darwin-arm64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-arm64.app.zip) | [kiwi-darwin-arm64-ns.app.zip](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-arm64-ns.app.zip) |
| **macOS Intel (`amd64`)** | 便携 `.app.zip` 应用包 | [kiwi-darwin-amd64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-amd64.app.zip) | [kiwi-darwin-amd64-ns.app.zip](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-amd64-ns.app.zip) |
| **macOS Apple Silicon (`arm64`)** | 单文件二进制 | [kiwi-darwin-arm64](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-arm64) | [kiwi-darwin-arm64-ns](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-arm64-ns) |
| **macOS Intel (`amd64`)** | 单文件二进制 | [kiwi-darwin-amd64](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-amd64) | [kiwi-darwin-amd64-ns](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-darwin-amd64-ns) |
| **Windows x64 (`amd64`)** | 单文件 GUI `.exe` | [kiwi-windows-amd64.exe](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-windows-amd64.exe) | [kiwi-windows-amd64-ns.exe](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-windows-amd64-ns.exe) |
| **Windows ARM64 (`arm64`)** | 单文件 GUI `.exe` | [kiwi-windows-arm64.exe](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-windows-arm64.exe) | [kiwi-windows-arm64-ns.exe](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-windows-arm64-ns.exe) |
| **Linux x64 (`amd64`)** | 单文件二进制 | [kiwi-linux-amd64](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-linux-amd64) | [kiwi-linux-amd64-ns](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-linux-amd64-ns) |
| **Linux ARM64 (`arm64`)** | 单文件二进制 | [kiwi-linux-arm64](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-linux-arm64) | [kiwi-linux-arm64-ns](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/kiwi-linux-arm64-ns) |
| **校验和清单** | SHA-256 校验文件 | [SHA256SUMS.txt](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/SHA256SUMS.txt) | [SHA256SUMS.txt](https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/SHA256SUMS.txt) |

```bash
# 下载 kiwi-v0.2.14 校验和清单并校验文件完整性
curl -fsSLO https://github.com/feicong/homebrew-tap/releases/download/kiwi-v0.2.14/SHA256SUMS.txt
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
```

</details>

<details>
<summary><strong>blueberry（视窗通）</strong> — 跨平台丝滑全屏放大与色彩滤镜（三指双击放大） · <code>blueberry-v0.1.9</code> · Windows / Android / Linux（实验性）</summary>

<br>

<p align="center">
  <img src="docs/images/blueberry-icon.png" alt="blueberry（视窗通）应用图标" width="112" height="112">
</p>

<h3 align="center">blueberry（视窗通）</h3>

<p align="center">
  跨平台丝滑全屏缩放与色彩滤镜套件，原生支持苹果同款三指双击放大。<br>
  当前版本：<a href="https://github.com/feicong/homebrew-tap/releases/tag/blueberry-v0.1.9"><strong><code>blueberry-v0.1.9</code></strong></a>
</p>

<p align="center">
  <img src="docs/images/blueberry-hero-showcase.png" alt="blueberry 设置界面与多主题预览" width="820">
</p>

#### 核心特性

- **Windows（`amd64` / `arm64`）：** 硬件 `Magnification.dll` 全屏缩放与色彩滤镜矩阵、`MagSetInputTransform` + UIAccess、精确触控板/触屏双指缩放与惯性平移、三指双击拖动放大、穿透式悬浮 HUD 与多 DPI 适配。
- **Linux（`amd64` / `arm64`，实验性）：** 自动探测 Wayland/桌面合成器缩放（Hyprland `cursor:zoom_factor`、GNOME Shell `org.gnome.desktop.a11y.magnifier`、KDE KWin Zoom D-Bus），并内置 X11 `XRandR` `SetCrtcTransform` 与 Gamma 色彩滤镜回退。
- **Android（`arm64-v8a` APK — 1:1 苹果同款全局三指双击放大）：** 基于 `TouchInteractionController` 的系统级无障碍服务，在桌面与任意第三方 App 内全局生效：120Hz Apple 缓出对数曲线**三指双击**丝滑切换 `1.0x ↔ 目标倍率`（绝不误触三指单击）、**三指双击不松手上下拖移**无级连续调倍、**放大态三指平滑漫游**、放大态精准点按打开应用且无缝保持缩放、全屏/窗镜双模式、悬浮倍率胶囊与原生满屏自适应图标。
- **精致界面、累计更新日志与多主题：** 满屏深邃宝石蓝莓现代 3D 水果图标、加粗悬停变色 **`视窗通` / `Blueberry`** 品牌标题、新版本首次启动以单一简洁可滚动文本框呈现中英文**完整倒序历史更新日志**（最新版本置顶，按版本号清晰分段）、6 套 WCAG 高对比主题与中/英文实时切换。

<p align="center">
  <img src="docs/images/blueberry-themes-and-android.png" alt="blueberry 多主题与 Android 真机三指双击放大预览" width="820">
</p>

#### 安装 `blueberry`（视窗通）

```bash
# Homebrew Formula — 仅限 Linux（实验性；macOS 已原生自带系统缩放）
brew install feicong/tap/blueberry

# ZeroBrew（zb）— Linux 单文件二进制
zb install feicong/tap/blueberry
```

> **Windows 与 Android：** 直接从 `blueberry-v0.1.9` 下载 `blueberry-windows-*.exe` 或 [`blueberry-android-arm64-0.1.9.apk`](https://github.com/feicong/homebrew-tap/releases/download/blueberry-v0.1.9/blueberry-android-arm64-0.1.9.apk) 安装。
> **关于 macOS：** macOS 系统已原生内置完善的全屏缩放与触控板放大功能，因此 `blueberry` 不再提供 macOS 产物。

#### 全平台直接下载（`blueberry-v0.1.9`）

全部 5 个平台产物与独立 `SHA256SUMS.txt` 托管于 [`blueberry-v0.1.9`](https://github.com/feicong/homebrew-tap/releases/tag/blueberry-v0.1.9)：

| 平台与架构 | 产物格式 | 直链下载（`blueberry-v0.1.9`） |
| :--- | :--- | :--- |
| **Windows x64 (`amd64`)** | 单文件 GUI `.exe` | [blueberry-windows-amd64.exe](https://github.com/feicong/homebrew-tap/releases/download/blueberry-v0.1.9/blueberry-windows-amd64.exe) |
| **Windows ARM64 (`arm64`)** | 单文件 GUI `.exe` | [blueberry-windows-arm64.exe](https://github.com/feicong/homebrew-tap/releases/download/blueberry-v0.1.9/blueberry-windows-arm64.exe) |
| **Android 手机与平板 (`arm64-v8a`)** | Android `.apk` 安装包 | [blueberry-android-arm64-0.1.9.apk](https://github.com/feicong/homebrew-tap/releases/download/blueberry-v0.1.9/blueberry-android-arm64-0.1.9.apk) |
| **Linux x64 (`amd64`，实验性)** | 单文件二进制 | [blueberry-linux-amd64](https://github.com/feicong/homebrew-tap/releases/download/blueberry-v0.1.9/blueberry-linux-amd64) |
| **Linux ARM64 (`arm64`，实验性)** | 单文件二进制 | [blueberry-linux-arm64](https://github.com/feicong/homebrew-tap/releases/download/blueberry-v0.1.9/blueberry-linux-arm64) |
| **校验和清单** | SHA-256 校验文件 | [SHA256SUMS.txt](https://github.com/feicong/homebrew-tap/releases/download/blueberry-v0.1.9/SHA256SUMS.txt) |

```bash
# 下载 blueberry-v0.1.9 校验和清单并校验文件完整性
curl -fsSLO https://github.com/feicong/homebrew-tap/releases/download/blueberry-v0.1.9/SHA256SUMS.txt
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
```

</details>

---

## 作者

`作者：非虫(fei_cong@hotmail.com)`
