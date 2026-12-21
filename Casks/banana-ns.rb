cask "banana-ns" do
  version "0.1.0"

  on_arm do
    sha256 "14c76a93e75d588ce5a0f87f723f758ae3684fd1d5390243296d347d155ae0bd"
    url "https://github.com/feicong/homebrew-tap/releases/download/v#{version}/banana-darwin-arm64-ns.app.zip"
  end

  on_intel do
    sha256 "9910dff4531279f3a6947c687b54c0c655a2a596e4a6488e42e1b07ce2d0afb3"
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
