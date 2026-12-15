require_relative "../lib/github_private_release_download_strategy"

cask "banana-ns" do
  version "0.1.0"

  on_arm do
    sha256 "7ffb4cbcc78697868b28ae4b401db942223f5982a7281c125ba33831bd797cb5"
    url "https://github.com/feicong/banana/releases/download/v#{version}/banana-darwin-arm64-ns.app.zip",
        using: GitHubPrivateRepositoryReleaseDownloadStrategy
  end

  on_intel do
    sha256 "9fa8ff430e8fc626af93d220914521c22b9e6fc2f5d3b9702c497d9cf45cf01f"
    url "https://github.com/feicong/banana/releases/download/v#{version}/banana-darwin-amd64-ns.app.zip",
        using: GitHubPrivateRepositoryReleaseDownloadStrategy
  end

  name "banana-ns"
  desc "Cross-platform desktop AI token quota monitor (NSGo native-view backend)"
  homepage "https://github.com/feicong/banana"

  depends_on macos: :ventura

  app "banana-ns.app"

  uninstall launchctl: "com.feicong.banana.ns",
            quit:      "com.feicong.banana.ns"

  zap trash: [
    "~/Library/Caches/com.feicong.banana.ns",
    "~/Library/LaunchAgents/com.feicong.banana.ns.plist",
    "~/Library/Preferences/com.feicong.banana.ns.plist",
  ]

  caveats <<~EOS
    banana-ns is ad-hoc signed and not notarized with an Apple Developer ID.
    If macOS Gatekeeper blocks the first launch, open:
      System Settings -> Privacy & Security -> Open Anyway
    Or run:
      xattr -dr com.apple.quarantine /Applications/banana-ns.app
  EOS
end
