class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.1/fireemu-1.1.1-darwin-arm64.tar.gz"
      sha256 "d756087afb0e3153f1d434587d95b2d26dfaa7069dea8e9c77b66145b84f03fc"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.1/fireemu-1.1.1-darwin-x64.tar.gz"
      sha256 "4dd2f97f597025c2faaed0ae3b72bea5bbe664f1f396b6b2ee0543259003958a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.1/fireemu-1.1.1-linux-arm64.tar.gz"
      sha256 "3a73e0e2b9d217d6452633d1580cca7ec40558a93ec2d56c5c68f75dbb8d9871"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.1/fireemu-1.1.1-linux-x64.tar.gz"
      sha256 "321391a69c3b41b62bcb33c434b79028df47c5e118b5ace0a32ab54a994b79de"
    end
  end

  def install
    libexec.install "bin/fireemu", "bin/runner-node", "bin/runner-python"
    bin.install_symlink libexec/"fireemu"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fireemu --version")
    system bin/"fireemu", "doctor"
  end
end
