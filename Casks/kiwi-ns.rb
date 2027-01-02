cask "kiwi-ns" do
  version "0.2.14"
  arch arm: "arm64", intel: "amd64"

  sha256 arm:   "2cafe8a00247671d9f0e807b7715cae664101ab4da444b72fdd6b3ebc7ea9f96",
         intel: "9e41b6f3899184caf2eb91d09e49782770fc9fd60952ef949f29704c9566f17c"

  url "https://github.com/feicong/homebrew-tap/releases/download/kiwi-v#{version}/kiwi-darwin-#{arch}-ns.app.zip"
  name "Kiwi-ns"
  name "访达通（原生版）"
  desc "Open current Finder folder or files in your favorite Terminal or Editor (native OS UI edition)"
  homepage "https://github.com/feicong/homebrew-tap"

  depends_on macos: :ventura

  app "Kiwi-ns.app"

  uninstall quit: "com.feicong.kiwi.ns"

  zap trash: [
    "~/Library/Application Support/kiwi",
    "~/Library/Caches/com.feicong.kiwi.ns",
    "~/Library/Preferences/com.feicong.kiwi.ns.plist",
    "~/Library/Services/Open in Terminal with Kiwi.workflow",
  ]

  caveats <<~EOS
    Kiwi-ns (访达通原生版) is ad-hoc signed and not notarized with an Apple Developer ID.
    If macOS Gatekeeper blocks the first launch, open:
      System Settings -> Privacy & Security -> Open Anyway
    Or run:
      xattr -dr com.apple.quarantine /Applications/Kiwi-ns.app

    To enable the top-level Finder right-click menu (KiwiFinderSync.appex), open
    Kiwi Preferences -> Finder & Triggers -> Enable Extension, or enable Kiwi in:
      System Settings -> Login Items & Extensions -> Finder Extensions
  EOS
end
