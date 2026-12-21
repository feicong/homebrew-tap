class Apple < Formula
  desc "Pure-Go cross-platform native GPU short-drama & manga player (红果通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-arm64"
      sha256 "330a104d4f04eec1e91a399b0a016217f5f3f9d0dc8d026d5b1605b148967590"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-amd64"
      sha256 "19fd4cb88dc9743a70a0ac890e8185106b67b2a58a87f5042995b90bce1db610"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-linux-arm64"
      sha256 "d823466adda0d90510c9b8b3654b9c11e6776815dfff4f8d29f6d27c6d82c76e"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-linux-amd64"
      sha256 "cdb8eafbacf68b33d5bc8abb7816a26e8bcafa6448371bde8edd63dfe2e0fae6"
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
