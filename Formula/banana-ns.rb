class BananaNs < Formula
  desc "Cross-platform desktop AI token quota monitor (词元通, NSGo native-view backend)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.2"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64-ns"
      sha256 "d35d3209bca852715d21588c5a72ea99463bbf011df9003ba4316cf2565abdc2"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64-ns"
      sha256 "0483793708b201fd96569ac9281521701239a335e4bfa9d9b40518b0b676de37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-arm64-ns"
      sha256 "5d0bcdd90e0663afc481116423d493c99a3562c10c73ba0d77c89c6459b76778"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-amd64-ns"
      sha256 "b64d89805afb371feccfdec5851530e548fedd7a73bbcb72a9132061378a6d46"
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
