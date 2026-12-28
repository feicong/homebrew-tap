class Kiwi < Formula
  desc "Open current Finder folder or files in your favorite Terminal or Editor (访达通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.2.10"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/kiwi-v#{version}/kiwi-darwin-arm64"
      sha256 "e9a0795ce9b44b628fbfddd593ef7fe83da01195b642be0959f4b4369e285765"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/kiwi-v#{version}/kiwi-darwin-amd64"
      sha256 "ebfe56897591b210ee31a0f012f6150405bb76958617ec434f6a076db6305cce"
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
