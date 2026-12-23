class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.0.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.3/fireemu-1.0.3-darwin-arm64.tar.gz"
      sha256 "05146ddadea84730d2c705517b0905b389fbb648fd2f158588757238aca025ba"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.3/fireemu-1.0.3-darwin-x64.tar.gz"
      sha256 "7fd69cd7762d748ed0cdfd999adc9d1d59e267cd7db806a4524625720adc465a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.3/fireemu-1.0.3-linux-arm64.tar.gz"
      sha256 "ad9bbd163cb143dcedf2eecd92e2e32dda37ae6246630d58b602838c171e518c"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.3/fireemu-1.0.3-linux-x64.tar.gz"
      sha256 "f4de797946b0a098a011115f04a6c91593bbb400a8cc8cd3230ae2df13ddcf38"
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
