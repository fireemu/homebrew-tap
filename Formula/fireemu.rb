class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.0.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.2/fireemu-1.0.2-darwin-arm64.tar.gz"
      sha256 "da6b4e6768eec08e81c93821991201b4cb7713c652a31693c27d2f811a37bdb2"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.2/fireemu-1.0.2-darwin-x64.tar.gz"
      sha256 "656174c726482b83bb97222ab9aa1d6f01eac41d698c61297103b27e066673b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.2/fireemu-1.0.2-linux-arm64.tar.gz"
      sha256 "07172d8f3342565404d2626274b54ce0edfec80358ef70be6cc643fd96f536d3"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.2/fireemu-1.0.2-linux-x64.tar.gz"
      sha256 "01b23e16d6675b4bc04e697fa218d0e168bcb713177f4a3224a6c60743dec759"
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
