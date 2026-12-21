<h1 align="center">feicong/homebrew-tap</h1>

<p align="center">
  Official public <strong>Homebrew</strong> &amp; <strong>ZeroBrew (<code>zb</code>)</strong> Tap and direct release catalog for Feicong's pure-Go, zero-CGO native desktop apps.<br>
  Zero WebView · Single Native Binary · No GitHub Token Required.
</p>

<p align="center">
  <a href="README.md"><strong>English</strong></a> | <a href="README.zh-CN.md">简体中文</a>
</p>

<p align="center">
  <a href="https://github.com/feicong/homebrew-tap/releases"><img src="https://img.shields.io/badge/Releases-Per--App%20%3Capp%3E--v%3Ca.b.c%3E-2563EB?style=flat-square&logo=github&logoColor=white" alt="Per-App Releases"></a>
  <img src="https://img.shields.io/badge/macOS-arm64%20%7C%20amd64-111827?style=flat-square&logo=apple&logoColor=white" alt="macOS">
  <img src="https://img.shields.io/badge/Windows-amd64%20%7C%20arm64-0078D4?style=flat-square&logo=windows&logoColor=white" alt="Windows">
  <img src="https://img.shields.io/badge/Linux-amd64%20%7C%20arm64-E95420?style=flat-square&logo=linux&logoColor=white" alt="Linux">
  <img src="https://img.shields.io/badge/CGO-0%20%7C%20Pure%20Go-F59F00?style=flat-square&logo=go&logoColor=white" alt="Zero CGO Pure Go">
</p>

## Apps Directory

All binaries, macOS `.app.zip` bundles, macOS `.pkg` installers, and per-app `SHA256SUMS.txt` manifests are hosted publicly on [`feicong/homebrew-tap` Releases](https://github.com/feicong/homebrew-tap/releases) — **no authentication required**.

| App | Overview | Latest Tag | Quick Install | Details |
| :---: | :--- | :---: | :--- | :---: |
| <img src="docs/images/apple-icon.png" alt="apple icon" width="40"><br>**`apple`**<br>*(红果通)* | Pure-Go, zero-CGO native GPU cross-platform short-drama player with hardware playback, CENC decryption proxy, 1:1 Theater & floating PiP | [`apple-v0.1.1`](https://github.com/feicong/homebrew-tap/releases/tag/apple-v0.1.1) | `brew install --cask feicong/tap/apple`<br>`brew install feicong/tap/apple`<br>`zb install feicong/tap/apple` | [Jump ↓](#app-apple) |
| <img src="docs/images/app-icon.png" alt="banana icon" width="40"><br>**`banana`**<br>&amp; **`banana-ns`** | Pure-Go, zero-CGO desktop AI token quota monitor for Claude, Gemini / Antigravity, OpenAI Codex, and xAI Grok (MyGo GPU &amp; NSGo backends) | [`banana-v0.1.1`](https://github.com/feicong/homebrew-tap/releases/tag/banana-v0.1.1) | `brew install --cask feicong/tap/banana`<br>`brew install --cask feicong/tap/banana-ns`<br>`zb install feicong/tap/banana` | [Jump ↓](#app-banana) |

### Quick Tap Setup

```bash
# Add the tap once (optional — direct feicong/tap/<app> commands also work)
brew tap feicong/tap
```

- **Homebrew Cask (macOS `.app`):** Installs native `.app` bundles into `/Applications/`.
- **Homebrew & [ZeroBrew (`zb`)](https://github.com/lucasgelfond/zerobrew) Formula (macOS & Linux):** Installs standalone single-file binaries across `darwin`/`linux` (`arm64`/`amd64`).
- **Gatekeeper Note (macOS):** Apps are ad-hoc signed. If macOS Gatekeeper prompts on first launch, open **System Settings → Privacy & Security → Open Anyway**, or run `xattr -dr com.apple.quarantine /Applications/<App>.app`.

### Per-App Release Convention (`<app>-v<a.b.c>`)

As this tap grows to distribute more apps, every app ships on its own independent versioned GitHub Release tag using the `<app>-v<a.b.c>` convention — for example:

- **`apple-v0.1.1`** → 10 `apple` platform artifacts + dedicated [`SHA256SUMS.txt`](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/SHA256SUMS.txt)
- **`banana-v0.1.1`** → 20 `banana` / `banana-ns` platform artifacts + dedicated [`SHA256SUMS.txt`](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/SHA256SUMS.txt)

Each Cask and Formula pins to its app's own `<app>-v#{version}` tag and checksums, so upgrading one app never breaks or interferes with another.

---

<a id="app-apple"></a>
<p align="center">
  <img src="docs/images/apple-icon.png" alt="apple (红果通) app icon" width="112" height="112">
</p>

<h2 align="center">apple (红果通)</h2>

<p align="center">
  A pure-Go, zero-CGO cross-platform native GPU short-drama player built with MyGo.<br>
  Release: <a href="https://github.com/feicong/homebrew-tap/releases/tag/apple-v0.1.1"><strong><code>apple-v0.1.1</code></strong></a>
</p>

### Highlights

- **Pure-Go, Zero-CGO Native GPU Architecture:** Single standalone binary with zero WebView overhead, rendered natively on the GPU via MyGo across macOS, Windows, and Linux.
- **Hardware-Accelerated Playback & Pure-Go CENC Decryption Proxy:** Smooth hardware-decoded video playback backed by an integrated pure-Go CENC decryption proxy — zero external player runtime dependencies.
- **Rich Discovery & Browsing:** Explore **4 channels**, **4 hot rankings**, and **26 dynamic genre tags**, paired with responsive **inline search & autocomplete** and instant **hover `Play` / `播放` overlays** on drama cards.
- **1:1 Theater & Floating PiP Mini-Player:** Distraction-free 1:1 Theater playback with an **auto-hide HUD**, plus a **draggable full-desktop floating Picture-in-Picture (PiP) mini-player** — **double-click** anywhere on the floating mini-player to return seamlessly to Theater view.
- **Complete Personal Workspace:** Built-in **My Library**, **Watch History**, **Downloads**, and **Settings** with instant switching between **English** and **简体中文**, plus **Light** and **Dark** themes.

### Install `apple`

```bash
# Homebrew Cask — macOS native /Applications/Apple.app
brew install --cask feicong/tap/apple

# Homebrew Formula — macOS & Linux single-file binary
brew install feicong/tap/apple

# ZeroBrew (zb) — macOS & Linux single-file binary
zb install feicong/tap/apple
```

> If macOS Gatekeeper prompts on first launch, open **System Settings → Privacy & Security → Open Anyway**, or run:
> ```bash
> xattr -dr com.apple.quarantine /Applications/Apple.app
> ```

### Direct Downloads (`apple-v0.1.1`)

All 10 platform artifacts and `SHA256SUMS.txt` are hosted in [`apple-v0.1.1`](https://github.com/feicong/homebrew-tap/releases/tag/apple-v0.1.1):

| Platform | Package Type | Download (`apple-v0.1.1`) |
| :--- | :--- | :--- |
| **macOS Apple Silicon (`arm64`)** | One-click `.pkg` installer | [apple-darwin-arm64.pkg](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-darwin-arm64.pkg) |
| **macOS Intel (`amd64`)** | One-click `.pkg` installer | [apple-darwin-amd64.pkg](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-darwin-amd64.pkg) |
| **macOS Apple Silicon (`arm64`)** | Portable `.app.zip` bundle | [apple-darwin-arm64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-darwin-arm64.app.zip) |
| **macOS Intel (`amd64`)** | Portable `.app.zip` bundle | [apple-darwin-amd64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-darwin-amd64.app.zip) |
| **macOS Apple Silicon (`arm64`)** | Single-file binary | [apple-darwin-arm64](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-darwin-arm64) |
| **macOS Intel (`amd64`)** | Single-file binary | [apple-darwin-amd64](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-darwin-amd64) |
| **Windows x64 (`amd64`)** | Single GUI `.exe` | [apple-windows-amd64.exe](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-windows-amd64.exe) |
| **Windows ARM64 (`arm64`)** | Single GUI `.exe` | [apple-windows-arm64.exe](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-windows-arm64.exe) |
| **Linux x64 (`amd64`)** | Single-file binary | [apple-linux-amd64](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-linux-amd64) |
| **Linux ARM64 (`arm64`)** | Single-file binary | [apple-linux-arm64](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/apple-linux-arm64) |
| **Checksums** | SHA-256 manifest | [SHA256SUMS.txt](https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/SHA256SUMS.txt) |

```bash
# Verify downloaded apple artifacts against SHA256SUMS.txt
curl -fsSLO https://github.com/feicong/homebrew-tap/releases/download/apple-v0.1.1/SHA256SUMS.txt
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
```

- **macOS:** Double-click `.pkg` to install into `/Applications/Apple.app`, or unzip `.app.zip` and drag `Apple.app` to `/Applications/`.
- **Windows:** Double-click `.exe` to run immediately — no runtime or WebView2 required.
- **Linux:** Run `chmod +x apple-linux-*` and launch directly.

---

<a id="app-banana"></a>
<p align="center">
  <img src="docs/images/app-icon.png" alt="banana app icon" width="112" height="112">
</p>

<h2 align="center">banana &amp; banana-ns</h2>

<p align="center">
  A pure-Go, zero-CGO cross-platform desktop AI token quota monitor for <strong>Claude</strong>, <strong>Gemini / Antigravity</strong>, <strong>OpenAI Codex</strong>, and <strong>xAI Grok</strong>.<br>
  Release: <a href="https://github.com/feicong/homebrew-tap/releases/tag/banana-v0.1.1"><strong><code>banana-v0.1.1</code></strong></a>
</p>

<p align="center">
  <img src="docs/images/hero-showcase.png" alt="banana menu bar, popover menu, and floating glass panels" width="820">
</p>

> Unofficial. `banana` is not affiliated with Anthropic, Google, OpenAI, or xAI. It reads undocumented provider usage endpoints, so an upstream API change can pause updates until `banana` is updated.

### Install `banana` &amp; `banana-ns`

```bash
# Homebrew Cask — macOS .app bundles
brew install --cask feicong/tap/banana       # Default — MyGo native GPU backend (/Applications/banana.app)
brew install --cask feicong/tap/banana-ns    # Optional — NSGo native-view backend (/Applications/banana-ns.app)

# Homebrew Formula — macOS & Linux single-file binaries
brew install feicong/tap/banana
brew install feicong/tap/banana-ns

# ZeroBrew (zb) — macOS & Linux single-file binaries (/opt/zerobrew)
zb install feicong/tap/banana
zb install feicong/tap/banana-ns
```

> The First-Time Setup Wizard automatically discovers AI CLIs installed via both Homebrew and ZeroBrew (`/opt/zerobrew/prefix/bin`, `$ZEROBREW_PREFIX/bin`, `~/.zerobrew/bin`).
>
> If macOS Gatekeeper prompts on first launch, run:
> ```bash
> xattr -dr com.apple.quarantine /Applications/banana.app
> # or for banana-ns:
> xattr -dr com.apple.quarantine /Applications/banana-ns.app
> ```

### Direct Downloads (`banana-v0.1.1`)

All 20 platform artifacts (`banana` + `banana-ns`) and `SHA256SUMS.txt` are hosted in [`banana-v0.1.1`](https://github.com/feicong/homebrew-tap/releases/tag/banana-v0.1.1):

| Platform | Package Type | `banana` (MyGo GPU) | `banana-ns` (NSGo Native-View) |
| :--- | :--- | :--- | :--- |
| **macOS Apple Silicon (`arm64`)** | One-click `.pkg` installer | [banana-darwin-arm64.pkg](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-arm64.pkg) | [banana-ns-darwin-arm64.pkg](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-ns-darwin-arm64.pkg) |
| **macOS Intel (`amd64`)** | One-click `.pkg` installer | [banana-darwin-amd64.pkg](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-amd64.pkg) | [banana-ns-darwin-amd64.pkg](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-ns-darwin-amd64.pkg) |
| **macOS Apple Silicon (`arm64`)** | Portable `.app.zip` bundle | [banana-darwin-arm64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-arm64.app.zip) | [banana-darwin-arm64-ns.app.zip](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-arm64-ns.app.zip) |
| **macOS Intel (`amd64`)** | Portable `.app.zip` bundle | [banana-darwin-amd64.app.zip](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-amd64.app.zip) | [banana-darwin-amd64-ns.app.zip](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-amd64-ns.app.zip) |
| **macOS Apple Silicon (`arm64`)** | Single-file binary | [banana-darwin-arm64](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-arm64) | [banana-darwin-arm64-ns](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-arm64-ns) |
| **macOS Intel (`amd64`)** | Single-file binary | [banana-darwin-amd64](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-amd64) | [banana-darwin-amd64-ns](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-darwin-amd64-ns) |
| **Windows x64 (`amd64`)** | Single GUI `.exe` | [banana-windows-amd64.exe](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-windows-amd64.exe) | [banana-windows-amd64-ns.exe](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-windows-amd64-ns.exe) |
| **Windows ARM64 (`arm64`)** | Single GUI `.exe` | [banana-windows-arm64.exe](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-windows-arm64.exe) | [banana-windows-arm64-ns.exe](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-windows-arm64-ns.exe) |
| **Linux x64 (`amd64`)** | Single-file binary | [banana-linux-amd64](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-linux-amd64) | [banana-linux-amd64-ns](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-linux-amd64-ns) |
| **Linux ARM64 (`arm64`)** | Single-file binary | [banana-linux-arm64](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-linux-arm64) | [banana-linux-arm64-ns](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/banana-linux-arm64-ns) |
| **Checksums** | SHA-256 manifest | [SHA256SUMS.txt](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/SHA256SUMS.txt) | [SHA256SUMS.txt](https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/SHA256SUMS.txt) |

```bash
# Verify downloaded banana artifacts against SHA256SUMS.txt
curl -fsSLO https://github.com/feicong/homebrew-tap/releases/download/banana-v0.1.1/SHA256SUMS.txt
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
```

- **macOS:** Double-click a `.pkg` to install directly into `/Applications/`, or unzip `.app.zip` and drag `banana.app` / `banana-ns.app` to `/Applications/`.
- **Windows:** Double-click `.exe` to run immediately — no runtime or WebView2 installation required.
- **Linux:** Run `chmod +x banana-linux-*` and launch directly.

### Dual-Backend Comparison (`banana` vs `banana-ns`)

`banana` is published in two equal-parity, pure-Go, zero-CGO desktop builds that share 100% of the core engine, provider adapters, platform bridges, themes, assets, and English/Chinese localization:

| | `banana` *(Default)* | `banana-ns` |
| :--- | :--- | :--- |
| **UI Backend** | **MyGo** (`egoist/mygo`) — native GPU-accelerated renderer with OS vibrancy | **NSGo** (`nsgo-dev/nsgo`) — pure-Go native OS view backend |
| **CGO / WebView** | Zero CGO, Zero WebView, single native binary | Zero CGO, Zero WebView, single native binary |
| **Feature Parity** | Full: menu bar/tray, popover, floating glass panel, 6 themes, color picker, setup wizard, auto-update | Equal parity: menu bar/tray, popover, floating glass panel, 6 themes, color picker, setup wizard, auto-update |
| **Homebrew Cask** | [`Casks/banana.rb`](Casks/banana.rb) → `/Applications/banana.app` | [`Casks/banana-ns.rb`](Casks/banana-ns.rb) → `/Applications/banana-ns.app` |
| **Homebrew / ZeroBrew Formula** | [`Formula/banana.rb`](Formula/banana.rb) → `banana` | [`Formula/banana-ns.rb`](Formula/banana-ns.rb) → `banana-ns` |
| **Recommended For** | Most users seeking smooth GPU-rendered glass aesthetics | Users preferring native OS view controls or testing the NSGo backend |

### Features

- **Menu Bar & System Tray:** On macOS, a crisp 2x Retina menu bar item leads with a golden banana emblem followed by live bold percentages for every enabled provider (`12–20pt` size slider, `17pt` default, utilizing the full `22pt` menu bar height). On Windows and Linux, a dynamic banana quota-ring tray badge reflects your tightest limit with a full multi-line tooltip. **Right-click the tray icon** for an instant quick menu (Refresh Now, Pause/Resume Refresh, Floating Panel toggle, Flip Vertical/Horizontal, Bar Color, 6-Theme submenu, Preferences, Quit).
- **Popover Menu (`b · a · n · a · n · a`):** Click the tray icon or floating panel to view every quota tier (5-hour session, weekly, per-model scoped, and 24-hour pools), remaining or used percentage, inline **mini burn-rate sparklines**, live reset countdown or date, next refresh countdown, hover hints, update banner, and in-menu What's New.
- **Bilingual UI, Global Hotkey & Low-Power Pause:** Live **English / 简体中文** UI switching (`Auto` follows OS locale), global shortcut (`CmdOrCtrl+Shift+B`) to toggle the floating panel/menu, and one-click **Pause refreshing** low-power mode.
- **Floating Glass Panel:** A lightweight native glass strip that stays on top without stealing focus.
  - Hover the edge band to reveal the drag pill and edge glow; click the edge to flip between **vertical** and **horizontal** layouts while keeping the top-right corner anchored.
  - **44pt slim single-bar** default; **Double bars** in **Settings → Display** smartly expands to **80pt** only when a visible provider has both session and weekly limits.
  - Configure **Show on** (`All screens & full-screen` by default, or `Main screen only`), **Transparency** (`0–100%`), optional **Show signed-in username** (off by default), and custom **Bar color** — **right-click anywhere on the Floating Panel** or click **Choose…** in **Settings → Floating panel → Bar color** to open the interactive **Color Picker** (curated swatches + live HSB/RGB/Hex palette + one-click Reset; automatically derives a harmonious deeper back-layer shade while preserving Warning/Critical alert colors).
- **6 Built-in Themes:** Hot-switch themes live in **Settings → Display → Theme** or launch with `--theme <name>` across all windows: **Dark** (default), **System** (follows OS appearance live), **Light**, **Solarized Light**, **Dracula**, and **Banana Gold**.

<p align="center">
  <img src="docs/images/themes-showcase.png" alt="banana 6 built-in themes gallery" width="820">
</p>

- **Pace Forecast & Low-Quota Alerts:** Tracks a 15-minute burn-rate window and displays `empty in X` whenever a quota will run out before its reset time. Below **30 minutes** remaining, `banana` flashes an orange banana lightning badge on the menu bar and floating panel (configurable in **Settings → Display**).
- **Threshold Alerts, Quota-Reset Recovery & Quiet Hours:** Customizable **Warning** (`65%`) and **Critical** (`85%`) thresholds with blinking panel badges, native OS notifications, and a non-activating critical alert card if system notifications are unavailable. Optionally notifies you when a heavily used quota resets back to full (`Notify when quota resets`), respects **Quiet Hours (DND)** (`23:00–08:00` configurable), and auto-refreshes smoothly after system wake from sleep.
- **First-Time Setup Wizard & Settings:** Detects installed CLIs, automatically recognizes active logins (including Antigravity `agy` immediately with zero terminal hang), and guides setup via official vendor installers (or official install guides when no vendor script exists) and one-click sign-in.

<p align="center">
  <img src="docs/images/settings-and-setup.png" alt="banana Preferences window, interactive Color Picker, and Setup Wizard" width="820">
</p>

- **Auto-Updates:** Checks GitHub Releases, verifies `SHA256SUMS.txt`, and performs atomic single-file updates directly from the popover or Settings.
- **Copy Diagnostics:** **Settings → Troubleshooting** copies a redacted diagnostics report (never containing tokens, emails, or raw server error bodies).

### Requirements & Providers

- **OS (64-bit only):**
  - **macOS 13+** (`arm64` / `amd64`) — native `.app` bundle, `.pkg` installer, or single binary
  - **Windows 10 / 11** (`amd64` / `arm64`) — single GUI `.exe` with embedded icon & PerMonitorV2 DPI manifest
  - **Linux** (`amd64` / `arm64`) — single standalone binary
- **Providers (toggle anytime in Settings → Providers):**
  - **Claude Code** *(enabled by default)*: [Claude Code](https://claude.com/claude-code), signed in with a Claude subscription.
  - **Gemini / Antigravity** *(enabled by default)*: Antigravity CLI (`agy`) or [Gemini CLI](https://github.com/google-gemini/gemini-cli), signed in with Google OAuth.
  - **OpenAI Codex** *(off by default)*: [Codex CLI](https://github.com/openai/codex), signed in with ChatGPT.
  - **xAI Grok** *(off by default)*: [Grok CLI](https://x.ai/cli), signed in.

### How `banana` Works

| | Claude | Gemini / Antigravity | OpenAI Codex | xAI Grok |
| :--- | :--- | :--- | :--- | :--- |
| **Default** | On | On | Off | Off |
| **Sign-in it reads** | `~/.claude/.credentials.json` (`$CLAUDE_CONFIG_DIR`) or OS Keyring fallback (`Claude Code-credentials`) | `~/.gemini/antigravity-cli/antigravity-oauth-token` / `~/.gemini/oauth_creds.json`, or OS Keyring fallback (`gemini`/`antigravity-unified`, `gemini`/`antigravity`, `gemini-cli-oauth`) | `$CODEX_HOME/auth.json` or `~/.codex/auth.json` | `$GROK_HOME/auth.json` or `~/.grok/auth.json` |
| **Usage endpoint** | `api.anthropic.com/api/oauth/usage` | `{daily-,}cloudcode-pa.googleapis.com/v1internal:retrieveUserQuotaSummary` / `retrieveUserQuota` | `chatgpt.com/backend-api/wham/usage` | `cli-chat-proxy.grok.com/v1/billing?format=credits` |

- **Refresh cadence:** Refreshes every **5 minutes** (manual refresh debounced to 60s for Claude/OpenAI, 270s for Grok/Gemini). Providers nearing depletion refresh every **2 minutes** so low-quota warnings arrive on time.
- **Read-only credentials:** `banana` only reads local sign-ins and never reads `refresh_token` or modifies other CLIs' auth files.
- **Optional Claude token renewal:** When the Claude token expires, `banana` can run `claude` once in the background (at most once per hour) so Claude Code refreshes its own token. Toggle this in **Settings → Providers**.
- **Rate-limit backoff:** On HTTP 429, `banana` respects `Retry-After` (up to 24h) or applies exponential backoff (`15m → 30m → 60m → 120m`) bound to the account fingerprint, and automatically resumes across network drops.

### Privacy, Security & CLI Flags (`banana`)

- **Zero telemetry by default:** `banana` sends no analytics or check-in pings to any third-party server.
- **Hardened HTTP clients:** Strict method and host/path allowlists, redirects disabled, cookies disabled, and a 256 KB response cap.
- **Redacted diagnostics & logs:** Tokens, JWTs, account emails, and raw server error bodies are never written to logs or copied in diagnostics.
- **Local storage paths:**
  - **macOS:** `~/Library/Application Support/banana/` & `~/Library/Caches/com.feicong.banana/updates/`
  - **Windows:** `%AppData%\banana\` & `%LocalAppData%\banana\updates\`
  - **Linux:** `$XDG_CONFIG_HOME/banana/` (`~/.config/banana/`) & `$XDG_CACHE_HOME/banana/updates/`

| Flag | Description |
| :--- | :--- |
| `--version` | Print version, commit, build time, and platform metadata. |
| `--diagnostics` | Print a redacted diagnostics report to stdout and exit. |
| `--theme <name>` | Override UI theme (`system`, `dark`, `light`, `solarized-light`, `dracula`, `banana`). |
| `--hidden` | Start minimized to the tray without showing the floating panel. |
| `--reset-panel` | Reset the saved floating panel position to default. |

### `banana` Credits

- Inspired by [`gilador/gas`](https://github.com/gilador/gas) for the original AI quota monitoring UX, visual craft, and security architecture.
- Built with [`egoist/mygo`](https://github.com/egoist/mygo) for the default pure-Go native GPU UI, tray, flyout, and OS vibrancy backend.
- Built with [`nsgo-dev/nsgo`](https://github.com/nsgo-dev/nsgo) for the equal-parity pure-Go native-view (`-ns`) UI backend.
- Powered by [`ebitengine/purego`](https://github.com/ebitengine/purego) for zero-CGO native OS integration.
