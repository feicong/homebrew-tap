class Apple < Formula
  desc "Cross-platform short-drama & manga player (红果通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.5.1"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-arm64"
      sha256 "264af3aac0dd9a33a6ffbc11ebe2bf871f11ba55db59894fda8aafb09612d088"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-darwin-amd64"
      sha256 "ad5ff3aa5f3ac9bd5bf606262ac117cd7a9a20311be7f95152308ec34d023d83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-linux-arm64"
      sha256 "9d4b6b7583f116f8f914f6144ef316947dfef72c5f9664483fc0c77712b783f5"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/apple-v#{version}/apple-linux-amd64"
      sha256 "b5427e0f1be827343648f1db571f9d98db9712eb06eb6ad6e12b4f3ab313ac19"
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
