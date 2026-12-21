cask "banana-ns" do
  version "0.1.0"

  on_arm do
    sha256 "59a5c23eac235d743005b0e9127c3185a31141f0a58040aaa4807001ca9601bb"
    url "https://github.com/feicong/homebrew-tap/releases/download/v#{version}/banana-darwin-arm64-ns.app.zip"
  end

  on_intel do
    sha256 "8accee68eb461ce56642d8ad3e8938c1020bf01876c26e7de3fe98a8c89a5add"
    url "https://github.com/feicong/homebrew-tap/releases/download/v#{version}/banana-darwin-amd64-ns.app.zip"
  end

  name "banana-ns"
  desc "Cross-platform desktop AI token quota monitor (NSGo native-view backend)"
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
