class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.1.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.10/fireemu-1.1.10-darwin-arm64.tar.gz"
      sha256 "4f316463b2c3285fcd35306dbf706ab73c2e518aebfa0129adb23c36d73e5c94"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.10/fireemu-1.1.10-darwin-x64.tar.gz"
      sha256 "706817e57e5e965290acb8a381267cdaf745775729abf9975d31bfda3ff14fbe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.10/fireemu-1.1.10-linux-arm64.tar.gz"
      sha256 "0f41767b93f83e0c180be9a38c72fcf38e986edb7de231e48ab56502d366fef8"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.10/fireemu-1.1.10-linux-x64.tar.gz"
      sha256 "c2f23409f2122abb8ca2e8b6dbb700f63e888e1ba566658eadc87fb2f5dd4804"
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
