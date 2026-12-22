class Banana < Formula
  desc "Cross-platform desktop AI token quota monitor for Claude, Gemini, OpenAI, and Grok (词元通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.3"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64"
      sha256 "2c9c6bb428c4c33d25dcc8ac509b684d0e05bf688b380d057eed40d669b18bfd"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64"
      sha256 "94f0bd1fe3a45652b1fe0c8e434c3e643f455fe7477274da706a2e77bfb632ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-arm64"
      sha256 "3fbfc6a3e0e02064aa6f9d688afdaeb1d10bc96dd347c6ab6adcdcaa9668a338"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-amd64"
      sha256 "b30327c0e0514b0c2773772a81075473abc87329c2a6fb093dbed31a92441a41"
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
