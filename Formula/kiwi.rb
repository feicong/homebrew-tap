class Kiwi < Formula
  desc "Open current Finder folder or files in your favorite Terminal or Editor (访达通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.2.14"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/kiwi-v#{version}/kiwi-darwin-arm64"
      sha256 "d6054992bd82a225c39452ec474268e4beaca02580d8dc1ccdcd15d887e2c66f"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/kiwi-v#{version}/kiwi-darwin-amd64"
      sha256 "dff903b5f4e9903a3391cf5e72ba34952f788b2648d7b2c8e3aa8db397047c79"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/kiwi-v#{version}/kiwi-linux-arm64"
      sha256 "1cdec4759b371386c32528798f749d4e6dd38dae02b92bd9936464a57d6b1be8"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/kiwi-v#{version}/kiwi-linux-amd64"
      sha256 "e6546784192938d40f60c290e5d58ac0d1003fc85f0ea1cd65fc35eda2ee5f7e"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "kiwi-#{os}-#{arch}" => "kiwi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kiwi --version")
  end
end
