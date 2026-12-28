class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.4.0/fireemu-1.4.0-darwin-arm64.tar.gz"
      sha256 "e3c0ce1e3ae74296971124868499954c2c471095991cc127cf3ab90ab610d702"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.4.0/fireemu-1.4.0-darwin-x64.tar.gz"
      sha256 "b5c18829108dfcc0f31da3242a6b960c2b525a1dc7e19e8e51858d572031696a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.4.0/fireemu-1.4.0-linux-arm64.tar.gz"
      sha256 "0b3799e35c27af10fbd283a94aa1cb7f07fb0176b2d167fcda035d61579119fb"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.4.0/fireemu-1.4.0-linux-x64.tar.gz"
      sha256 "d1860f75a6aeae96830c632aa45bdbe860ad5f74e1289604ba9135ae910547ef"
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
