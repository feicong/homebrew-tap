# feicong/homebrew-tap

Homebrew & [ZeroBrew (`zb`)](https://github.com/lucasgelfond/zerobrew) Tap for [`banana`](https://github.com/feicong/banana) — a pure-Go, zero-CGO cross-platform desktop AI token quota monitor for Claude, Gemini / Antigravity, OpenAI Codex, and xAI Grok.

Available in two equal-parity UI backends:
- **`banana`** *(default)*: MyGo native GPU backend (`mygo/ui`)
- **`banana-ns`**: NSGo native-view backend (`nsgo`)

---

## Install (English)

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

Both `Formula/banana.rb` and `Formula/banana-ns.rb` provide full `on_macos` + `on_linux` (`arm64` / `amd64`) stanzas using standard Ruby Formula DSL, so both **Homebrew** and **ZeroBrew (`zb`)** install cleanly:

```bash
# With Homebrew (macOS or Linux)
brew install feicong/tap/banana
brew install feicong/tap/banana-ns

# With ZeroBrew (macOS or Linux, /opt/zerobrew)
zb install feicong/tap/banana
zb install feicong/tap/banana-ns
```

### Private repository note

While `feicong/homebrew-tap` or `feicong/banana` is private, configure GitHub authentication before running `brew` / `zb`:

```bash
export HOMEBREW_GITHUB_API_TOKEN="<your-github-token>"
brew tap feicong/tap https://github.com/feicong/homebrew-tap.git
```

---

## 安装说明（简体中文）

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

`Formula/banana.rb` 与 `Formula/banana-ns.rb` 同时包含标准 `on_macos` 与 `on_linux`（`arm64`/`amd64`）定义，原生兼容 **Homebrew** 与 **ZeroBrew（`zb`）**：

```bash
# 使用 Homebrew（macOS 或 Linux）
brew install feicong/tap/banana
brew install feicong/tap/banana-ns

# 使用 ZeroBrew（macOS 或 Linux，/opt/zerobrew）
zb install feicong/tap/banana
zb install feicong/tap/banana-ns
```

### 私有仓库鉴权说明

若 `feicong/homebrew-tap` 或 `feicong/banana` 处于私有状态，请先配置 `HOMEBREW_GITHUB_API_TOKEN` 或 git SSH/HTTPS 凭证后再执行 `brew` / `zb`。
