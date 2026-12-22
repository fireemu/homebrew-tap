class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/fireemu/"
  version "0.80.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.8/fireemu-0.80.8-darwin-arm64.tar.gz"
      sha256 "034a499ff9e188bac8708e1aadc2b1c1a2a8edde40dd68992cb469a8b168c9c0"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.8/fireemu-0.80.8-darwin-x64.tar.gz"
      sha256 "9c908d507099c6b2a72d5aa36d1e0e8b67a7cfa3d649945ef7cb187ea44c536f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.8/fireemu-0.80.8-linux-arm64.tar.gz"
      sha256 "9267071ca601ce6213b2d3c4af606721b00c8eb0ffeb5cdc1f29f5fea1138d25"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.8/fireemu-0.80.8-linux-x64.tar.gz"
      sha256 "c727580f741933bc6a769caeba9256c28b62b23721108f2cdb15fd9505dd7850"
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
