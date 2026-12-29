class Kiwi < Formula
  desc "Open current Finder folder or files in your favorite Terminal or Editor (访达通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.2.11"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/kiwi-v#{version}/kiwi-darwin-arm64"
      sha256 "23a98558b3da303f1c9eb7f9deb9c230783c0d4994f0b3486cc7a4a261f3f40c"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/kiwi-v#{version}/kiwi-darwin-amd64"
      sha256 "d72cbf66b757fad598278e7aed757d86ef919c727f732071d8983c1d4d2758a6"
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
