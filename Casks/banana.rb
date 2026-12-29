cask "banana" do
  version "0.1.8"

  on_arm do
    sha256 "32506ce2e7864923d39f19457170b5ce670eb86736a629cb3c2338667b6a4269"

    url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64.app.zip"
  end

  on_intel do
    sha256 "f2d7141dd7e01760df80dfa59589f728d43659cb721061bf1c2a7b6f29816272"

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
