cask "banana-ns" do
  version "0.1.2"

  on_arm do
    sha256 "e1ad9cb902ab54ab792156e7c7ca00906b19f9b884bde987b6d1f9a8ebb10d8c"
    url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64-ns.app.zip"
  end

  on_intel do
    sha256 "2742bc31bd508f4297ed439a4cae6d21215ac70c7360e0a942c3bf06ca7670b5"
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
