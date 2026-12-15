class BananaNs < Formula
  desc "Cross-platform desktop AI token quota monitor (NSGo native-view backend)"
  homepage "https://github.com/feicong/banana"
  version "0.1.0"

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
    binary = Hardware::CPU.arm? ? "banana-linux-arm64-ns" : "banana-linux-amd64-ns"
    bin.install binary => "banana-ns"
  end

  test do
    assert_match "banana-ns", shell_output("#{bin}/banana-ns --version")
  end
end
