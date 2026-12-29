cask "kiwi" do
  version "0.2.11"
  arch arm: "arm64", intel: "amd64"

  sha256 arm:   "11cf9fcc6bf44651118ae8075a55b9caebad35b4d4fdf04d0f22a4344184a7ad",
         intel: "5a7f08ab614b2a8ca38ace35228fb9e0418724b9ae206811e387b4a5bf9a4473"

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
