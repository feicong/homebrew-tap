class Blueberry < Formula
  desc "Cross-platform smooth fullscreen zoom & color filter with 3-finger double-tap zoom (视界通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/blueberry-v#{version}/blueberry-darwin-arm64"
      sha256 "ff9798e307e3eee8f370a9d49a505ac41c3486d04d543a37cc9c54236c3ca481"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/blueberry-v#{version}/blueberry-darwin-amd64"
      sha256 "110d25f2ddf32487097924630dc734ffa36ba632ba335ad29e2e5d8c8163e924"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/blueberry-v#{version}/blueberry-linux-arm64"
      sha256 "6c120e2c1be4819f3a165a75ffb90857aaa58a831b5f4fb3d38efde288bc4429"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/blueberry-v#{version}/blueberry-linux-amd64"
      sha256 "8a371191a8e95319155de0a7b071427b2d7b5b0195f2adde96e1f58c00e1a591"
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
