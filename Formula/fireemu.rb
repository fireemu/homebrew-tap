class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.1.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.5/fireemu-1.1.5-darwin-arm64.tar.gz"
      sha256 "b3d1757697454d187f6e40ff0bf7fbf11fe1332f3b17893fc4d279c433d9ab88"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.5/fireemu-1.1.5-darwin-x64.tar.gz"
      sha256 "19a6b8ff3a69979cf934665979b7235ac6a3e1fe001be8b4f3484648259c2bbd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.5/fireemu-1.1.5-linux-arm64.tar.gz"
      sha256 "18e4cd13ae1cd5b11c92aada2646f6eabb296b90df5a3efc5a25475734eb2bc3"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.5/fireemu-1.1.5-linux-x64.tar.gz"
      sha256 "93d59b2eaa55d5e9f8712bb23a0719a1e753b1408496d0b91c67f93e5efe3ca9"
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
