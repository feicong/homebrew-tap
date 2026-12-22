class Kiwi < Formula
  desc "Open current Finder folder or files in your favorite Terminal or Editor (访达通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.2.6"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/kiwi-v#{version}/kiwi-darwin-arm64"
      sha256 "ba862c59410b92126d5dd712b0e2e72c95e6d0201ea40b6c72901b7a0c416d70"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/kiwi-v#{version}/kiwi-darwin-amd64"
      sha256 "d6a05f83fca07703abb205c4a7d08130e84dfa29811840e12604831349c7abdf"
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
