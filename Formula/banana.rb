class Banana < Formula
  desc "Cross-platform desktop AI token quota monitor for Claude, Gemini, OpenAI, and Grok"
  homepage "https://github.com/feicong/banana"
  version "0.1.0"

  on_linux do
    on_arm do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-linux-arm64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end

    on_intel do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-linux-amd64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    binary = Hardware::CPU.arm? ? "banana-linux-arm64" : "banana-linux-amd64"
    bin.install binary => "banana"
  end

  test do
    assert_match "banana #{version}", shell_output("#{bin}/banana --version")
  end
end
