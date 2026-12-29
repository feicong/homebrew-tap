class BananaNs < Formula
  desc "Cross-platform desktop AI token quota monitor (词元通, native OS UI edition)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.8"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64-ns"

      sha256 "546c04e5efe6fbf1b7c6e3b2c82dcb3c49e6b0b22ea6966a24ae6d1010227150"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64-ns"

      sha256 "ca69e55a8882509983a725e6979e12be6c31c6225c45239a729dd79152489bb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-arm64-ns"

      sha256 "3e20306708e1b23a0b7a0949fc7a4060dd24e789facc27a1551ef4a6ab69a7bb"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-amd64-ns"

      sha256 "84eedbc97be37c2e2204f8f15526a7fd5e5e6fa66277a2dd2f17e2914181366e"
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
