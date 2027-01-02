class BananaNs < Formula
  desc "Cross-platform desktop AI token quota monitor (词元通, native OS UI edition)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.11"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64-ns"

      sha256 "f1edcdcf09f8a247155dd5d5462d1d07fe0d99e4062da595a7df813dcb92929e"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64-ns"

      sha256 "2ac5559395a9d9687c5141e12d0f91183bbc2296218946fd9c34daba35c31385"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-arm64-ns"

      sha256 "0774a188eb8444acd767035978b37688d6df77f8ab6a40d3a9cb38891a9157f4"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-amd64-ns"

      sha256 "5a8ab8d6c86677335d7e1c01c1bea3f390736b3f2468af476a019ff96e7aa53e"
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
