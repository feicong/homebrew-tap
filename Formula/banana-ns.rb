class BananaNs < Formula
  desc "Cross-platform desktop AI token quota monitor (NSGo native-view backend)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64-ns"
      sha256 "85600fd58f8f26fe45053e2b357ae5d80ce4de60f58d1a863a14d9d89a5ea103"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64-ns"
      sha256 "de2734a38fdf633ad0336652db8cd423e049bc9164b8aca742c19ec3ee19b3bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-arm64-ns"
      sha256 "6c47501db1411d0f08886f53982194cbfaa267727fe1f4dc668f5d73a893b63e"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-amd64-ns"
      sha256 "20b55360f408f0767fe842a8b8f52a996c35d94e630c41c4f27b09f57d1794ba"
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
