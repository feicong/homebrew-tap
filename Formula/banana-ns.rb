class BananaNs < Formula
  desc "Cross-platform desktop AI token quota monitor (词元通, NSGo native-view backend)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.3"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64-ns"
      sha256 "62668f2d120579caf9287e5e445ebf5a4c3aa10bb8f620879f92ebe93178a3c0"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64-ns"
      sha256 "4b0e4223b03eb021e4ac2c30fbc33213eb2dbfdc83f79d1472f26f9ebde0bb54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-arm64-ns"
      sha256 "f4928b487011510a6867b918e5e51c9ab151d62150effb9a8062284dd5d1aead"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-amd64-ns"
      sha256 "2323c73c989cbb342f6dfad120458b2afd6d60457587a45fbc36d62623391e83"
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
