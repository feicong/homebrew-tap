class Apple < Formula
  desc "Pure-Go cross-platform native GPU short-drama & manga player (红果通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-arm64"
      sha256 "130a616d68c4ea909a8fca10285576264a0a8cf34aef36948127520d8e3dc2ec"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-amd64"
      sha256 "a68c6bb10b109be887add4d7fadff20732f346c4f07f3e9e385554bd5f19632c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-linux-arm64"
      sha256 "17dd2f96869f6c113626cd5036718eb55229df0371945963c5a468524bc3f8d8"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-linux-amd64"
      sha256 "42a6219cd7aae4872354e2e5770354185e10ec6f403a7abe39d9f4d6afbbcde5"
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
