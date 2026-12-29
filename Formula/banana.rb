class Banana < Formula
  desc "Cross-platform desktop AI token quota monitor for Claude, Gemini, OpenAI, and Grok (词元通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.9"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64"

      sha256 "270c9fde3a25b90c816f6b0aea7e7b956c3e0c8100fa18cb7b9b5edd6b5ca6cd"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64"

      sha256 "ce1db3cb96e47b89bcb3ee49e825ec32467506f0b6bcadc4318aa28d3c071abf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-arm64"

      sha256 "d0c790fe5d625aadfa9124bc15d3a2b2b01827b3daabd87cfa641a75248de54b"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-amd64"

      sha256 "2f797441ceb794f032cfbe8c045acd5e4a9d8fe53444a34eae667de4d15cfa6c"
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
