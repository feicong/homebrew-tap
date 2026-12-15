class Banana < Formula
  desc "Cross-platform desktop AI token quota monitor for Claude, Gemini, OpenAI, and Grok"
  homepage "https://github.com/feicong/banana"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-darwin-arm64"
      sha256 "8f26392ba4ab0d8f8cf5e65bf48a235e4fa2d853c62e38903ce83cfd89fcd279"
    end

    on_intel do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-darwin-amd64"
      sha256 "31710c02813c3741a19b2ae40f18b9c2d2ebd512f3e0e7e082e8c15e3ffa4679"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-linux-arm64"
      sha256 "110b6498332703892793cdad7c5ba33c9fa01143fbf982b7affec6acf9422774"
    end

    on_intel do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-linux-amd64"
      sha256 "36a4cbe039c5e9422de86f90f1153b97aa9bc00aae407f9d879b6881015f420a"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "banana-#{os}-#{arch}" => "banana"
  end

  test do
    assert_match "banana", shell_output("#{bin}/banana --version")
  end
end
