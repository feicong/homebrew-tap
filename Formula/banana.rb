class Banana < Formula
  desc "Cross-platform desktop AI token quota monitor for Claude, Gemini, OpenAI, and Grok"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/v#{version}/banana-darwin-arm64"
      sha256 "a58fdd3d220761d17b47984882ff49b9a1ce0163fc78c6a111f95976e926f5fb"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/v#{version}/banana-darwin-amd64"
      sha256 "6c6e5ce08b3498c885111f42f505d02c98009d94b121326eb92983a14f375dd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/v#{version}/banana-linux-arm64"
      sha256 "ce199ff1c511d43d3390d7d075aab28f8deea431d53e103a854f4422b603d062"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/v#{version}/banana-linux-amd64"
      sha256 "e07607430718acdba400a5249127239b3998201102eb4a79985b124ef2593a51"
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
