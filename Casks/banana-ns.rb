cask "banana-ns" do
  version "0.1.6"

  on_arm do
    sha256 "48964b0201809f41eb91a2f5382c656bf97d67935eb7f6ed462933d6a2f31fcd"

    url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64-ns.app.zip"
  end

  on_intel do
    sha256 "c46273059979d1f9e74955a18b4438621a7a5fc8b9c30d2da4fce3f1108f296f"

    url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64-ns.app.zip"
  end

  name "banana-ns"
  name "词元通"
  desc "Cross-platform desktop AI token quota monitor (词元通, native OS UI edition)"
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
