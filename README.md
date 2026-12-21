# feicong/homebrew-tap

Public Homebrew & [ZeroBrew (`zb`)](https://github.com/lucasgelfond/zerobrew) Tap and direct release distribution for `banana` — a pure-Go, zero-CGO cross-platform desktop AI token quota monitor for Claude, Gemini / Antigravity, OpenAI Codex, and xAI Grok.

Available in two equal-parity UI backends:
- **`banana`** *(default)*: MyGo native GPU backend (`mygo/ui`)
- **`banana-ns`**: NSGo native-view backend (`nsgo`)

---

## Install (English)

### Direct Download (Latest Release)

All prebuilt binaries (`macOS`, `Windows`, `Linux` — `arm64` / `amd64`), macOS `.app.zip` bundles, macOS `.pkg` installers, and `SHA256SUMS.txt` are published directly on the public [Latest Release](https://github.com/feicong/homebrew-tap/releases/latest) (no GitHub token required):

```bash
# Verify checksums
curl -fsSLO https://github.com/feicong/homebrew-tap/releases/latest/download/SHA256SUMS.txt
```

### Homebrew — macOS `.app` Bundle (Cask)

```bash
# Default (MyGo GPU backend -> banana.app)
brew install --cask feicong/tap/banana

# Optional NSGo native-view backend (-> banana-ns.app)
brew install --cask feicong/tap/banana-ns
```

> Both apps are ad-hoc signed. If macOS Gatekeeper prompts on first launch, open **System Settings → Privacy & Security → Open Anyway**, or run:
> ```bash
> xattr -dr com.apple.quarantine /Applications/banana.app
> ```

### Homebrew & ZeroBrew (`zb`) — macOS & Linux Single-File Binary (Formula)

Both `Formula/banana.rb` and `Formula/banana-ns.rb` provide full `on_macos` + `on_linux` (`arm64` / `amd64`) stanzas using standard Ruby Formula DSL, so both **Homebrew** and **ZeroBrew (`zb`)** install cleanly without any authentication:

```bash
# With Homebrew (macOS or Linux)
brew install feicong/tap/banana
brew install feicong/tap/banana-ns

# With ZeroBrew (macOS or Linux, /opt/zerobrew)
zb install feicong/tap/banana
zb install feicong/tap/banana-ns
```

---

## 安装说明（简体中文）

### 直接下载（Latest Release）

全部跨平台预编译二进制（`macOS`、`Windows`、`Linux` 的 `arm64` / `amd64`）、macOS `.app.zip` 应用包、macOS `.pkg` 安装包及 `SHA256SUMS.txt` 均直接托管在本公开仓库的 [Latest Release](https://github.com/feicong/homebrew-tap/releases/latest)，无需任何 GitHub Token 即可直接下载：

```bash
# 下载校验和清单
curl -fsSLO https://github.com/feicong/homebrew-tap/releases/latest/download/SHA256SUMS.txt
```

### Homebrew — macOS 原生 `.app` 应用包（Cask）

```bash
# 默认版（MyGo 原生 GPU 渲染后端 -> banana.app）
brew install --cask feicong/tap/banana

# 可选 NSGo 原生视图后端（-> banana-ns.app）
brew install --cask feicong/tap/banana-ns
```

> 应用采用 ad-hoc 签名，首次启动如遇 Gatekeeper 提示，请前往 **系统设置 → 隐私与安全性 → 仍要打开**，或执行：
> ```bash
> xattr -dr com.apple.quarantine /Applications/banana.app
> ```

### Homebrew 与 ZeroBrew（`zb`）— macOS / Linux 单文件二进制（Formula）

`Formula/banana.rb` 与 `Formula/banana-ns.rb` 同时包含标准 `on_macos` 与 `on_linux`（`arm64`/`amd64`）定义，原生兼容 **Homebrew** 与 **ZeroBrew（`zb`）**，且直接从本公开仓库的 Release 下载，无需配置鉴权：

```bash
# 使用 Homebrew（macOS 或 Linux）
brew install feicong/tap/banana
brew install feicong/tap/banana-ns

# 使用 ZeroBrew（macOS 或 Linux，/opt/zerobrew）
zb install feicong/tap/banana
zb install feicong/tap/banana-ns
```
