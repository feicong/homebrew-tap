class Blueberry < Formula
  desc "Cross-platform smooth fullscreen zoom & color filter with 3-finger double-tap zoom (视窗通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.3"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/blueberry-v#{version}/blueberry-linux-arm64"
      sha256 "7dd2b97e52401a4e4da72834f0ce2a00c7f34979f7e39ed1292b4f4f2c626f03"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/blueberry-v#{version}/blueberry-linux-amd64"
      sha256 "16b98e19929d4a0cb2f41fc48782c99229fb82dd056487da130a0f693e19a3bc"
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
