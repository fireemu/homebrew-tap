class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.8.0/fireemu-1.8.0-darwin-arm64.tar.gz"
      sha256 "586c253d0b1815e7fa20c18d67e9f2a9b363f019c1a775186346a8a9aa71b4ba"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.8.0/fireemu-1.8.0-darwin-x64.tar.gz"
      sha256 "fcfa17567c6cf3179a9abd5b19d18e5a73f9d9d74f7ebe81dd9e73c61cbd1a8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.8.0/fireemu-1.8.0-linux-arm64.tar.gz"
      sha256 "c2dd57b6fc16b8b0210f816975d83b290b16e0b791d0e1a4f5ea3f38c4ad105d"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.8.0/fireemu-1.8.0-linux-x64.tar.gz"
      sha256 "c87585bc7ebe82e3a11358a33c691f4ba57c0ac559320a8a177bed3e23647476"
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
