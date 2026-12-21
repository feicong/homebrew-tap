class BananaNs < Formula
  desc "Cross-platform desktop AI token quota monitor (NSGo native-view backend)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/v#{version}/banana-darwin-arm64-ns"
      sha256 "a3ca24d24ff90419e5df5a0eb0b907480c1b4893ca45d4231a72d74fc8a51f9d"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/v#{version}/banana-darwin-amd64-ns"
      sha256 "433b247fc27258fab6ca21a72de2682f2d95d71e98411ab4b5b3f068c9ef8931"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/v#{version}/banana-linux-arm64-ns"
      sha256 "e1772aa11d75d4771dc7c760df2c87ea7289ac64745ee536fbfc875f9f3cc77c"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/v#{version}/banana-linux-amd64-ns"
      sha256 "84e5b0342cd28f21d01a41ed82413d66afb37275a7be1786bcf1ef3b0c693d9f"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "banana-#{os}-#{arch}-ns" => "banana-ns"
  end

  test do
    assert_match "backend: nsgo", shell_output("#{bin}/banana-ns --version")
  end
end
