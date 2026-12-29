class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.5.0/fireemu-1.5.0-darwin-arm64.tar.gz"
      sha256 "7218d5aee6a0328a33ca610d9a3d66dc5ae70e232f57e4d620e50abcbd9a43c9"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.5.0/fireemu-1.5.0-darwin-x64.tar.gz"
      sha256 "6659358bf80372b1555dbb4f27a4898bb67e6ebad74e38712f3cd1c284cb3b00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.5.0/fireemu-1.5.0-linux-arm64.tar.gz"
      sha256 "a2edd2df3f71c4fbc8873aca0d35819527ed224ca81907966e51830715320e29"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.5.0/fireemu-1.5.0-linux-x64.tar.gz"
      sha256 "d8d8310456883cd19c49651f6f3af8a2d9ef810be6b759ebe420b0964f62270d"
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
