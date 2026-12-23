class BananaNs < Formula
  desc "Cross-platform desktop AI token quota monitor (词元通, native OS UI edition)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.6"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64-ns"

      sha256 "af5707cd36df0b0419533b38af7a0935fcc582e12e17a39308c8cb72881fd27d"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64-ns"

      sha256 "573591c309b3bdabbcf11de5eb328ba3904c0d83458cf84fd98a26a059fc9258"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-arm64-ns"

      sha256 "10026c8e48e60ebcea5d6f690bb927812e7f5032c3326e5d454d1d6d46e1855e"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-amd64-ns"

      sha256 "60bcb485c2e11a7ea01f9f7299552318a1604db62d733a7542a295ffc1d765af"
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
