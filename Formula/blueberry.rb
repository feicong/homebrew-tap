class Blueberry < Formula
  desc "Cross-platform smooth fullscreen zoom & color filter with 3-finger double-tap zoom (视窗通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.9"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/blueberry-v#{version}/blueberry-linux-arm64"
      sha256 "b1a267fa388cfd4e362e400969c4ca2c8e7b4aa8c66c992265ce87df6b71afd6"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/blueberry-v#{version}/blueberry-linux-amd64"
      sha256 "a833b0de8c72d77243505256e79783f9ad8a39ba9c513984f6973d3bfd0693ab"
    end
  end

  def install
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "blueberry-linux-#{arch}" => "blueberry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blueberry --version")
  end
end
