class Apple < Formula
  desc "Pure-Go cross-platform native GPU short-drama player (红果通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-arm64"
      sha256 "ef1f7ce9d8cf16059d6da742d9afe0fff6f54867fb7fb9002f674b71193c7cdf"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-amd64"
      sha256 "a8003b35818b754e6daa0f6dab153b166cc00d3efc890a59df4f59b513bfffb9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-linux-arm64"
      sha256 "66eb520e904ce3136f8938e135506889a947cd40766520d1a78ff4fed96f924a"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-linux-amd64"
      sha256 "a8b87085bd29a9dcd8eb6d6b2d8f7548e48ba93ba647054d76e31ea2e1c3d0e6"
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
