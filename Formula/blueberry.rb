class Blueberry < Formula
  desc "Cross-platform smooth fullscreen zoom & color filter with 3-finger double-tap zoom (视窗通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.7"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/blueberry-v#{version}/blueberry-linux-arm64"
      sha256 "7e80a24287927574c3acbdd8374576220bc4366fddd27dd5cb6287e8be424c8b"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/blueberry-v#{version}/blueberry-linux-amd64"
      sha256 "4307f1b760cbbd03fb260f1253d8337b5e5e357975449d3bb8d3b1d371a5d7ab"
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
