cask "apple" do
  version "0.5.0"

  on_arm do
    sha256 "a41c650c0cfe9ca480865f388d3ac3126541729c6d4524591050d049e0c53add"
    url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-arm64.app.zip"
  end

  on_intel do
    sha256 "021ec23cb57d34427999a5550fa4af694ad5cdff191715e6b4f01d1dc3083cbe"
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
