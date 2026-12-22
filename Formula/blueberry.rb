class Blueberry < Formula
  desc "Cross-platform smooth fullscreen zoom & color filter with 3-finger double-tap zoom (视窗通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.2"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/blueberry-v#{version}/blueberry-darwin-arm64"
      sha256 "543cd34b44a4ae2e00ee452eb17c387e8215a270d4004bf9a90d20c55c1399bd"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/blueberry-v#{version}/blueberry-darwin-amd64"
      sha256 "57b1f0e5036a0319311f2676365eecc74dc2145fb79503501040a6a2f80faf0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/blueberry-v#{version}/blueberry-linux-arm64"
      sha256 "19e18b1e160a89f8e7357466ae6a4df3cc33ce42204e830141055711176652f9"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/blueberry-v#{version}/blueberry-linux-amd64"
      sha256 "b59912e34a74ab7422347d51ee70200eaa330e733ec4f19f140cb5c0bad3aac2"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "blueberry-#{os}-#{arch}" => "blueberry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blueberry --version")
  end
end
