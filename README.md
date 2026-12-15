# feicong/homebrew-tap

Homebrew Tap for [`banana`](https://github.com/feicong/banana) — a pure-Go, zero-CGO cross-platform desktop AI token quota monitor for Claude, Gemini / Antigravity, OpenAI Codex, and xAI Grok.

Available in two equal-parity UI backends:
- **`banana`** *(default)*: MyGo native GPU backend (`mygo/ui`)
- **`banana-ns`**: NSGo native-view backend (`nsgo`)

---

## Install (English)

### Tap this repository

```bash
brew tap feicong/tap
```

### macOS (Cask — installs `banana.app` or `banana-ns.app`)

```bash
# Default (MyGo GPU backend)
brew install --cask feicong/tap/banana

# Optional NSGo native-view backend
brew install --cask feicong/tap/banana-ns
```

> Both apps are ad-hoc signed. If macOS Gatekeeper prompts on first launch, open **System Settings → Privacy & Security → Open Anyway**, or run:
> ```bash
> xattr -dr com.apple.quarantine /Applications/banana.app
> ```

### Linux (Formula — installs standalone `banana` or `banana-ns` binary)

```bash
# Default (MyGo GPU backend)
brew install feicong/tap/banana

# Optional NSGo native-view backend
brew install feicong/tap/banana-ns
```

### Private repository note

While `feicong/homebrew-tap` or `feicong/banana` is private, configure GitHub authentication before running `brew`:

```bash
export HOMEBREW_GITHUB_API_TOKEN="<your-github-token>"
brew tap feicong/tap https://github.com/feicong/homebrew-tap.git
```

---

## 安装说明（简体中文）

### 添加 Tap 仓库

```bash
brew tap feicong/tap
```

### macOS（通过 Cask 安装原生 `banana.app` 或 `banana-ns.app`）

```bash
# 默认版（MyGo 原生 GPU 渲染后端）
brew install --cask feicong/tap/banana

# 可选 NSGo 原生视图后端
brew install --cask feicong/tap/banana-ns
```

> 应用采用 ad-hoc 签名，首次启动如遇 Gatekeeper 提示，请前往 **系统设置 → 隐私与安全性 → 仍要打开**，或执行：
> ```bash
> xattr -dr com.apple.quarantine /Applications/banana.app
> ```

### Linux（通过 Formula 安装独立单文件 `banana` 或 `banana-ns`）

```bash
# 默认版（MyGo 原生 GPU 渲染后端）
brew install feicong/tap/banana

# 可选 NSGo 原生视图后端
brew install feicong/tap/banana-ns
```

### 私有仓库鉴权说明

若 `feicong/homebrew-tap` 或 `feicong/banana` 处于私有状态，请先配置 `HOMEBREW_GITHUB_API_TOKEN` 或 git SSH/HTTPS 凭证后再执行 `brew`。
