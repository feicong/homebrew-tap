class KiwiNs < Formula
  desc "Open current Finder folder or files in your favorite Terminal or Editor (访达通, native OS UI edition)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.2.14"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/kiwi-v#{version}/kiwi-darwin-arm64-ns"
      sha256 "104158f1b31a08eb084bf48b70c3125a6bfef8d71b15b503a8fe66151777db6c"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/kiwi-v#{version}/kiwi-darwin-amd64-ns"
      sha256 "52f8f99f3e7cfca48ccee7cf52cc23f9bdc67655ffdef8f031acdc53cf029784"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/kiwi-v#{version}/kiwi-linux-arm64-ns"
      sha256 "eeab355bba4fe5b40ff8b82f77990a9f6027265624034e36d00bce346775f388"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/kiwi-v#{version}/kiwi-linux-amd64-ns"
      sha256 "966285009c8148a82ae3fba3d6ec11c4e68d43adcff2766e77716ed613485366"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "kiwi-#{os}-#{arch}-ns" => "kiwi-ns"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kiwi-ns --version")
  end
end
