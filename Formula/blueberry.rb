class Blueberry < Formula
  desc "Cross-platform smooth fullscreen zoom & color filter with 3-finger double-tap zoom (视窗通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.8"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/blueberry-v#{version}/blueberry-linux-arm64"
      sha256 "5dc09d5af1a817f2553f15b774b5592d930187bf23e0c395715b6bc54dd02813"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/blueberry-v#{version}/blueberry-linux-amd64"
      sha256 "0e246201f279b0470ea9ed9d7d5b0c3dcefd58fe5cbdb967a6c08d15224ca8c0"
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
