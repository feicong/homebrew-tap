class BananaNs < Formula
  desc "Cross-platform desktop AI token quota monitor (NSGo native-view backend)"
  homepage "https://github.com/feicong/banana"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-darwin-arm64-ns"
      sha256 "7c823823db9172a719dc8211cc4e0e9d94d9367c419666eb41e210a2caf35690"
    end

    on_intel do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-darwin-amd64-ns"
      sha256 "13c1fa9ce4713b2560e05b1fe40970362ffbb9b549de1dace59dda7b641e0377"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-linux-arm64-ns"
      sha256 "36070acf40f72c79c1dd5b7f0275c8571c9b51e15513858f875126d6adb67205"
    end

    on_intel do
      url "https://github.com/feicong/banana/releases/download/v#{version}/banana-linux-amd64-ns"
      sha256 "22ecb819e903637fba28743ef18ca32c69df4854f6a0cee5e044b8bfd99d9fc9"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "banana-#{os}-#{arch}-ns" => "banana-ns"
  end

  test do
    assert_match "banana-ns", shell_output("#{bin}/banana-ns --version")
  end
end
