cask "kiwi" do
  version "0.2.9"
  arch arm: "arm64", intel: "amd64"

  sha256 arm:   "f0d096811505a19a0a5a8d77b9c6111a253782e01864a2a6bdad4b7c70c0380e",
         intel: "e7ee008b1323b7729453cf0891e8bebaf4bf7f1b3cf19db524bb56197db56e6a"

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
