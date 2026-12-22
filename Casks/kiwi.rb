cask "kiwi" do
  version "0.2.6"
  arch arm: "arm64", intel: "amd64"

  sha256 arm:   "f8d321842c0dd5270b792c43dd27c6b909b5d276f7ee150d07bd992e6a4f8d56",
         intel: "f92d14bdfa05edc3f9610e688c86a495b6f3f4b26f3fc786131eefd98799b8f9"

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
