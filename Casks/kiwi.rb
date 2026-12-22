cask "kiwi" do
  version "0.2.7"
  arch arm: "arm64", intel: "amd64"

  sha256 arm:   "d22842e37a6a0cc002bb727f64f9adb750c87437683cde0ba8ebc289bc638c1d",
         intel: "834a1969b06a429e1fb0ba80c0b8dee5dfc4224a16574ffb56addb8e4bb27dfe"

  url "https://github.com/feicong/homebrew-tap/releases/download/kiwi-v#{version}/kiwi-darwin-#{arch}.app.zip"
  name "Kiwi"
  name "访达通"
  desc "Open current Finder folder or files in your favorite Terminal or Editor"
  homepage "https://github.com/feicong/homebrew-tap"

  depends_on macos: :ventura

  app "Kiwi.app"

  uninstall quit: "com.feicong.kiwi"

  zap trash: [
    "~/Library/Application Support/kiwi",
    "~/Library/Caches/com.feicong.kiwi",
    "~/Library/Preferences/com.feicong.kiwi.plist",
    "~/Library/Services/Open in Terminal with Kiwi.workflow",
  ]

  caveats <<~EOS
    Kiwi (访达通) is ad-hoc signed and not notarized with an Apple Developer ID.
    If macOS Gatekeeper blocks the first launch, open:
      System Settings -> Privacy & Security -> Open Anyway
    Or run:
      xattr -dr com.apple.quarantine /Applications/Kiwi.app

    To enable the top-level Finder right-click menu (KiwiFinderSync.appex), open
    Kiwi Preferences -> Finder & Triggers -> Enable Extension, or enable Kiwi in:
      System Settings -> Login Items & Extensions -> Finder Extensions
  EOS
end
