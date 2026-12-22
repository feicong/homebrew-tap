class BananaNs < Formula
  desc "Cross-platform desktop AI token quota monitor (词元通, NSGo native-view backend)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.3"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64-ns"
      sha256 "8543dd3e5bab8d4afdce95f72aaea83fe81f1c1466ea332a403ae5b11034c105"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64-ns"
      sha256 "a80fc0cc9349229fce59b1a87cdb8aab384ba9426d8ea730e7b8debb020bba2f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-arm64-ns"
      sha256 "8e7c8e439d734e2badb21fff24675120b0901e1a0b32b2264ff428f4a333948c"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-amd64-ns"
      sha256 "9467ea5eecf70f3ae2248add1b274b4e4f76ca0534f033cf44b42df17181573f"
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
