cask "apple" do
  version "0.4.0"

  on_arm do
    sha256 "d050c223a1d5ccf6510707c831e7c9bc9bc162dff7f72bfa4c8d16b6c15073ea"
    url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-arm64.app.zip"
  end

  on_intel do
    sha256 "66764711775f5e2b47be8291418aa44b107603e91a1505834bcc356e5eb56f62"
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
