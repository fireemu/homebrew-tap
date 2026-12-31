class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.7.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.7.1/fireemu-1.7.1-darwin-arm64.tar.gz"
      sha256 "d86e9c4b16836195ae4ecf48393515646bcee947108b9285e83dcb00eef18d4c"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.7.1/fireemu-1.7.1-darwin-x64.tar.gz"
      sha256 "8e097d39cefd236ad26806929122ab8d84dba9469b945a2251d53beea7024bd8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.7.1/fireemu-1.7.1-linux-arm64.tar.gz"
      sha256 "b15a244f1f2dff88d6482261142e68603b0d678736c1bdfad9ec4ee6830dbdc5"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.7.1/fireemu-1.7.1-linux-x64.tar.gz"
      sha256 "f61df34f7c73aafe5a90292bcc3058578af8bdcf3df2c32827a0f1f3ed02e6c1"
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
