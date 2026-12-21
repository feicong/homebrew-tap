cask "banana" do
  version "0.1.1"

  on_arm do
    sha256 "4bb412626b8916a11acbc3f1f9dce9692284bbae2be0725b94a71f8bde9b26ea"
    url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64.app.zip"
  end

  on_intel do
    sha256 "0773df68deefaece4a4af2609d29c6b97aeab91a42640c27b49e369780f68381"
    url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64.app.zip"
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
