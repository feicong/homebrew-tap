class Banana < Formula
  desc "Cross-platform desktop AI token quota monitor for Claude, Gemini, OpenAI, and Grok (词元通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.8"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64"

      sha256 "9a68fefd6d3d62a514d0b5ad3b53ca39184cd80df005bde688af638b85530350"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64"

      sha256 "9ca0852180cc4b7d8bf8804671a8f1e2a86ee78f432f8a8afb8a113c46ec75ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-arm64"

      sha256 "754ae057f54b27d3703f75cceabed1f5a3116cc0c3a3597aa19ab4377eec1ed1"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-amd64"

      sha256 "2ea37a27863c6a3fef9ea2a43cdb9f82e6091afef38c2a019de8d935b5314603"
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
