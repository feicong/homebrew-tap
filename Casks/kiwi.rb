cask "kiwi" do
  version "0.2.10"
  arch arm: "arm64", intel: "amd64"

  sha256 arm:   "30e5e9e3c6958e1e471dd3b062e181dfca7524c596aaa9690563562b1190c118",
         intel: "91d8bd9fd5006b87e92958ce829858010967ee6688f309240c01f527bc33f1fe"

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
