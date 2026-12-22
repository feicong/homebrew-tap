class BananaNs < Formula
  desc "Cross-platform desktop AI token quota monitor (词元通, native OS UI edition)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.4"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64-ns"
      sha256 "e7b8738bb0e5cc23aea3b88bd7097b3a4a9a663632072cc3451cf7401821bc5a"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64-ns"
      sha256 "2464168e431873fd1dfc52132527ed2634ad39c50dc26c60fab6e3e1bf1629bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-arm64-ns"
      sha256 "3e3ca76fd568f7c1ae4c7c28c67380e38a0360a2e6630d4a74ef2895cf343eed"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-amd64-ns"
      sha256 "692c176b5178ca347e1d9dd2dbce8e45860d90a50deb3fe8ae09b27256a3eb91"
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
