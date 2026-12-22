class Kiwi < Formula
  desc "Open current Finder folder or files in your favorite Terminal or Editor (访达通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.2.7"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/kiwi-v#{version}/kiwi-darwin-arm64"
      sha256 "ceefb243ab080e38a9a16392ccbd31af8e04090840982b583329d63ca9c02c43"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/kiwi-v#{version}/kiwi-darwin-amd64"
      sha256 "9e1a145498c255200800b34dfc9c92b449eac9bc4779f09d01dc0888ef2a3b29"
    end
  end

  def install
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "kiwi-darwin-#{arch}" => "kiwi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kiwi --version")
  end
end
