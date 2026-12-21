cask "apple" do
  version "0.2.0"

  on_arm do
    sha256 "aab379186942ad20d2405547c2546a4f93b756f0e98190417ab032a3c1003bc1"
    url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-arm64.app.zip"
  end

  on_intel do
    sha256 "c0d8337d94a121f5194c8f6fd0c456ed6971b3498d653bbdda6e32c3709f84d0"
    url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-amd64.app.zip"
  end

  name "Apple"
  name "红果通"
  desc "Pure-Go cross-platform native GPU short-drama & manga player (红果通)"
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
