class Apple < Formula
  desc "Cross-platform short-drama & manga player (红果通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-arm64"
      sha256 "72fce14a2764bb9c7389c85fc7aeb9d199c40cf8708a3d7961ce121fca520d8c"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-amd64"
      sha256 "da04bd5aed61704a7fb2cbb85ccb09f258e29b600b435041650c0b5d5d9c5812"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-linux-arm64"
      sha256 "db124946460137aa9d01d3cf1e307ae36e8a5105dd392938a3918d033a3b45e8"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-linux-amd64"
      sha256 "1611a285a67c28593ca7d47c64f6361ef32aeafa7a86f2ff78f9e55297e74f9f"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "apple-#{os}-#{arch}" => "apple"
  end

  test do
    assert_match "apple #{version}", shell_output("#{bin}/apple --version")
  end
end
