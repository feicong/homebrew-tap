cask "banana-ns" do
  version "0.1.9"

  on_arm do
    sha256 "59aadf845a79df73f21c8ae9b791e671d59a973ed4f7710e15527a8f63b422da"

    url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64-ns.app.zip"
  end

  on_intel do
    sha256 "5554d4e685c4c159c09672c218d903b372e4633cc3fd2774d1d8e2209ba4ca3b"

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
