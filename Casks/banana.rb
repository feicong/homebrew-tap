cask "banana" do
  version "0.1.3"

  on_arm do
    sha256 "b618f0f7754cbcb72eede222a90b0803b1cb1a27cfc22539f31a59bb8c85c514"
    url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64.app.zip"
  end

  on_intel do
    sha256 "b643519e16e3d0fc8de549a5b6177d8cad9db31782e0ff334d0d46de374a9080"
    url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64.app.zip"
  end

  name "banana"
  name "词元通"
  desc "Cross-platform desktop AI token quota monitor for Claude, Gemini, OpenAI, and Grok (词元通)"
  homepage "https://github.com/feicong/homebrew-tap"

  depends_on macos: :ventura

  app "banana.app"

  uninstall launchctl: "com.feicong.banana",
            quit:      "com.feicong.banana"

  zap trash: [
    "~/Library/Application Support/banana",
    "~/Library/Caches/com.feicong.banana",
    "~/Library/LaunchAgents/com.feicong.banana.plist",
    "~/Library/Preferences/com.feicong.banana.plist",
  ]

  caveats <<~EOS
    banana is ad-hoc signed and not notarized with an Apple Developer ID.
    If macOS Gatekeeper blocks the first launch, open:
      System Settings -> Privacy & Security -> Open Anyway
    Or run:
      xattr -dr com.apple.quarantine /Applications/banana.app
  EOS
end
