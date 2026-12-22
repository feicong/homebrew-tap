cask "banana-ns" do
  version "0.1.3"

  on_arm do
    sha256 "6786ffc99020b48a8b093130d6905d203b06dc82a0c69ae1db63acbdaf1060df"
    url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64-ns.app.zip"
  end

  on_intel do
    sha256 "10a527b707b7ebabf27e3fcf8ba8535b6a6bf239ee21207972b160eaf99e26a8"
    url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64-ns.app.zip"
  end

  name "banana-ns"
  name "词元通"
  desc "Cross-platform desktop AI token quota monitor (词元通, NSGo native-view backend)"
  homepage "https://github.com/feicong/homebrew-tap"

  depends_on macos: :ventura

  app "banana-ns.app"

  uninstall launchctl: "com.feicong.banana.ns",
            quit:      "com.feicong.banana.ns"

  zap trash: [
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
