class Banana < Formula
  desc "Cross-platform desktop AI token quota monitor for Claude, Gemini, OpenAI, and Grok (词元通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.7"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64"

      sha256 "7c56274899263fd8e14ca49c4fda689338a86529d06482843fec3933ee71b0e7"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64"

      sha256 "42168969996682aeb67cdb933500f3cad0d2d27fa919d2fad2da35ce21b45f48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-arm64"

      sha256 "f9b089478599e1f5ec78788ef761f58a9a26a1985cfdd4d1e433ba426710d403"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-amd64"

      sha256 "9b9cce180659305fa412af112b37dc6f036ef5024415d26d486f431fa81e5eb7"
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
