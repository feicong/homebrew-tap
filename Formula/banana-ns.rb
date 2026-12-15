require_relative "../lib/github_private_release_download_strategy"

class BananaNs < Formula
  desc "Cross-platform desktop AI token quota monitor (NSGo native-view backend)"
  homepage "https://github.com/feicong/banana"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-darwin-arm64-ns",
          using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "dc7b97b86571c52a09a2a85ff50cf24b13aaeb44c9b7d62a0af38b9ffa2c02f6"
    end

    on_intel do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-darwin-amd64-ns",
          using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "fca5197878645726125e1a08e2dbb4c4e3ca6a44f73ff778615ade893d38bdb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-linux-arm64-ns",
          using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "57906843f7b4948f98978f5cc34125a0aea8b8a696e16cca03b850d1b213b19d"
    end

    on_intel do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-linux-amd64-ns",
          using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "a14ffc768cbd77f63d458b24b3aa550dea519afdce1c4e163824b8f7ee49f473"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "banana-#{os}-#{arch}-ns" => "banana-ns"
  end

  test do
    assert_match "backend: nsgo", shell_output("#{bin}/banana-ns --version")
  end
end
