cask "banana" do
  version "0.1.0"

  on_arm do
    sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    url "https://github.com/feicong/banana/releases/download/v#{version}/banana-darwin-arm64.app.zip"
  end

  on_intel do
    sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    url "https://github.com/feicong/banana/releases/download/v#{version}/banana-darwin-amd64.app.zip"
  end

  name "banana"
  desc "Cross-platform desktop AI token quota monitor for Claude, Gemini, OpenAI, and Grok"
  homepage "https://github.com/feicong/banana"

  depends_on macos: ">= :ventura"

  app "banana.app"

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
