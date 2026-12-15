class BananaNs < Formula
  desc "Cross-platform desktop AI token quota monitor (NSGo native-view backend)"
  homepage "https://github.com/feicong/banana"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-darwin-arm64-ns"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end

    on_intel do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-darwin-amd64-ns"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-linux-arm64-ns"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end

    on_intel do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-linux-amd64-ns"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "banana-#{os}-#{arch}-ns" => "banana-ns"
  end

  test do
    assert_match "banana-ns", shell_output("#{bin}/banana-ns --version")
  end
end
