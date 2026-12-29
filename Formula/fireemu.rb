class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.4.1/fireemu-1.4.1-darwin-arm64.tar.gz"
      sha256 "cd96fe97e0b4d3d5afdfb03ca0644d16e1a8e18b8c5adf67b51390b2c8ce63b4"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.4.1/fireemu-1.4.1-darwin-x64.tar.gz"
      sha256 "e012b5da74708d7fcfa2cc47010776a51268b5a5bac7cff339b2cf03eb7d3659"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.4.1/fireemu-1.4.1-linux-arm64.tar.gz"
      sha256 "50aa0f995c6a3fd2d9f011ff0b0a9b7d6580cf182a161c5b9aab937cf33b7f16"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.4.1/fireemu-1.4.1-linux-x64.tar.gz"
      sha256 "6796a4d42586b1c743e30c0e72c118481b5670a51f5134f286d1b9c85cde1b5c"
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
