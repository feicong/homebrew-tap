cask "banana-ns" do
  version "0.1.0"

  on_arm do
    sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    url "https://github.com/feicong/banana/releases/download/v#{version}/banana-darwin-arm64-ns.app.zip"
  end

  on_intel do
    sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    url "https://github.com/feicong/banana/releases/download/v#{version}/banana-darwin-amd64-ns.app.zip"
  end

  name "banana-ns"
  desc "Cross-platform desktop AI token quota monitor (NSGo native-view backend)"
  homepage "https://github.com/feicong/banana"

  depends_on macos: ">= :ventura"

  app "banana-ns.app"

  zap trash: [
    "~/Library/Application Support/banana",
    "~/Library/Caches/com.feicong.banana.ns",
    "~/Library/LaunchAgents/com.feicong.banana.ns.plist",
    "~/Library/Preferences/com.feicong.banana.ns.plist",
  ]

  caveats <<~EOS
    banana-ns is ad-hoc signed and not notarized with an Apple Developer ID.
    If macOS Gatekeeper blocks the first launch, open:
      System Settings -> Privacy & Security -> Open Anyway
    Or run:
      xattr -dr com.apple.quarantine /Applications/banana-ns.app
  EOS
end
