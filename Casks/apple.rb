cask "apple" do
  version "0.2.1"

  on_arm do
    sha256 "f9c4860c053a32f2726eefb11c43eff537ae8dafa69d089e4372769b5daca399"
    url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-arm64.app.zip"
  end

  on_intel do
    sha256 "0d67a383c25f5769246da3955d2e6b18d48fb2476d8984e7ab2dee55864c1988"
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
