cask "banana" do
  version "0.1.0"

  on_arm do
    sha256 "4c0b3e73fc662f85258d3f63399e53e5df0b46687d42f0fe37ef993cbc239357"
    url "https://github.com/feicong/homebrew-tap/releases/download/v#{version}/banana-darwin-arm64.app.zip"
  end

  on_intel do
    sha256 "5cf3709ab4ff0c32f5b743917be668493cb6900d27acaa8cf5f17a2ffcf7fbd0"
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
