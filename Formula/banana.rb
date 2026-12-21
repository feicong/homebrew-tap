class Banana < Formula
  desc "Cross-platform desktop AI token quota monitor for Claude, Gemini, OpenAI, and Grok"
  homepage "https://github.com/feicong/homebrew-tap"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-arm64"
      sha256 "3999c358d93bde29841a375ece133314c6673cd67ce5ba2461ed0ce37624c9f5"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-darwin-amd64"
      sha256 "335f7a57bfab1930fb1a06e5845655d0ed7eb2dad7376c8544312bc1e0c32c03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-arm64"
      sha256 "1e6a3b2907087d99c8f667988e2283108b0573a4b1fa817d7a7d110ccddc76d7"
    end

    on_intel do
      url "https://github.com/feicong/homebrew-tap/releases/download/banana-v#{version}/banana-linux-amd64"
      sha256 "c1a3012eae56821917c0f5d57cc1d04832f59b76995990a9c1af0d1085598638"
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
