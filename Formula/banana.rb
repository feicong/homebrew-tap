require_relative "../lib/github_private_release_download_strategy"

class Banana < Formula
  desc "Cross-platform desktop AI token quota monitor for Claude, Gemini, OpenAI, and Grok"
  homepage "https://github.com/feicong/banana"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-darwin-arm64",
          using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "f05884fc933f5ced883a3ca5510d6d1b207a9df07fd9bc4ec5997218f4397b3c"
    end

    on_intel do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-darwin-amd64",
          using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "e07d66adb3e5e6bc690f19423a948b69e355f94c1db91ea84567c11071322761"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-linux-arm64",
          using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "cf166ce0a46d498f8886926f0344bd4837f8d4883d6b2f26264d2ee71a1cd083"
    end

    on_intel do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-linux-amd64",
          using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "8109af2164416a86723448a5b9ae03924ad239b55393e263df20e4c75b037ac4"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "banana-#{os}-#{arch}" => "banana"
  end

  test do
    assert_match "banana #{version}", shell_output("#{bin}/banana --version")
  end
end
