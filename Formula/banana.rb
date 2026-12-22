class Banana < Formula
  desc "Cross-platform desktop AI token quota monitor for Claude, Gemini, OpenAI, and Grok (词元通)"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.5"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64"
      sha256 "34ff7300dfd18dcead59df467a042c02db8fca348bcba2bf3f9bfbeeda5769f5"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64"
      sha256 "0a9a3ec50592303a689e0234f371d168243a3a0e3cdc37b3909e2e185af0a047"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-arm64"
      sha256 "6f7d2f5723269b3afba23afd92ce5fa6d505d0b53f795e1beacdd30a14e43ac7"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-amd64"
      sha256 "6a485a9ce5d64896e1c1abf098c8be955536e6b2933543387f005dd5e2c14a99"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "banana-#{os}-#{arch}" => "banana"
  end

  test do
    assert_match "banana #{version}", shell_output("#{bin}/banana --version")
  end
end
