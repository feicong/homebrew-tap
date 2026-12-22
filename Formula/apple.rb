class Apple < Formula
  desc "Cross-platform short-drama & manga player (红果通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.4.1"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-arm64"
      sha256 "22ba9ef238232c88a62a3c21c8e5d82ee93c536327eec13e9c68804d6f44eb5d"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-amd64"
      sha256 "f7f6fe254ca094bbf93a7fc2e9abd3ba870904457c6835e8a5d8d745714dcb94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-linux-arm64"
      sha256 "7697faca111922b3117a1ad16f7c7250f3c38190bba7314707c7a155dbfa7602"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-linux-amd64"
      sha256 "1497d37651fb15f8ca6da57bcec6eca553c0ec3095164b95da546f26cbcaa88b"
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
