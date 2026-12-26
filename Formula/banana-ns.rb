class BananaNs < Formula
  desc "Cross-platform desktop AI token quota monitor (词元通, native OS UI edition)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.7"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64-ns"

      sha256 "dda4ae1cc563cd998f6f8948d1d0e14ec0c73d9230680750ad79243df7aad72b"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64-ns"

      sha256 "97359419e6475c507623c410b789df10f70ada3d3dc0585341ec7431573b46ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-arm64-ns"

      sha256 "8ac756f515b7289c96e5e005844b65502a7a2be8c6ee21115a1ee935c49d1568"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-amd64-ns"

      sha256 "49dc373dd9fac2663522adc4440c559768eee4665d3753acb084e24d7cc526ca"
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
