cask "banana" do
  version "0.1.0"

  on_arm do
    sha256 "23d856e6353762145c4aa8e99a78a547be0723a2de901c8a63327ea3a2ca8515"
    url "https://github.com/feicong/homebrew-tap/releases/download/v#{version}/banana-darwin-arm64.app.zip"
  end

  on_intel do
    sha256 "b75c9e88c9ce12c9b8c59691d848714acd5bbdf984554b32f3dda044ad37c83f"
    url "https://github.com/feicong/homebrew-tap/releases/download/v#{version}/banana-darwin-amd64.app.zip"
  end

  name "banana"
  desc "Cross-platform desktop AI token quota monitor for Claude, Gemini, OpenAI, and Grok"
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
