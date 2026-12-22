cask "apple" do
  version "0.3.0"

  on_arm do
    sha256 "55ccffc67f2c73c3174d0cadaad29bb477908f66f4d1d45e69f46e8a136b5062"
    url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-arm64.app.zip"
  end

  on_intel do
    sha256 "cf0d22da5995accaeda8ebb57f1021d2b4c3db1b1803ef1086033bc48af9b4ce"
    url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-amd64.app.zip"
  end

  name "Apple"
  name "红果通"
  desc "Cross-platform short-drama & manga player (红果通)"
  homepage "https://github.com/feicong/homebrew-tap"

  depends_on macos: :ventura

  app "Apple.app"

  uninstall quit: "com.feicong.apple"

  zap trash: [
    "~/Library/Application Support/apple",
    "~/Library/Caches/com.feicong.apple",
    "~/Library/Preferences/com.feicong.apple.plist",
  ]

  caveats <<~EOS
    Apple (红果通) is ad-hoc signed and not notarized with an Apple Developer ID.
    If macOS Gatekeeper blocks the first launch, open:
      System Settings -> Privacy & Security -> Open Anyway
    Or run:
      xattr -dr com.apple.quarantine /Applications/Apple.app
  EOS
end
