require_relative "../lib/github_private_release_download_strategy"

cask "banana" do
  version "0.1.0"

  on_arm do
    sha256 "590efd42c7f78077ff6b3bccadf23507ef014c8eec66a61fd1308d99a7ee5600"
    url "https://github.com/feicong/banana/releases/download/v#{version}/banana-darwin-arm64.app.zip",
        using: GitHubPrivateRepositoryReleaseDownloadStrategy
  end

  on_intel do
    sha256 "ceb0330148ce5cae024122a08effd10d40f4737f4623b0777c0d07c39a57287d"
    url "https://github.com/feicong/banana/releases/download/v#{version}/banana-darwin-amd64.app.zip",
        using: GitHubPrivateRepositoryReleaseDownloadStrategy
  end

  name "banana"
  desc "Cross-platform desktop AI token quota monitor for Claude, Gemini, OpenAI, and Grok"
  homepage "https://github.com/feicong/banana"

  depends_on macos: :ventura

  app "banana.app"

  uninstall launchctl: "com.feicong.banana",
            quit:      "com.feicong.banana"

  zap trash: [
    "~/Library/Application Support/banana",
    "~/Library/Caches/com.feicong.banana",
    "~/Library/LaunchAgents/com.feicong.banana.plist",
    "~/Library/Preferences/com.feicong.banana.plist",
  ]

  caveats <<~EOS
    banana is ad-hoc signed and not notarized with an Apple Developer ID.
    If macOS Gatekeeper blocks the first launch, open:
      System Settings -> Privacy & Security -> Open Anyway
    Or run:
      xattr -dr com.apple.quarantine /Applications/banana.app
  EOS
end
