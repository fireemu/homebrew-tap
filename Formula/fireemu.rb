class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/fireemu/"
  version "0.79.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.0/fireemu-0.79.0-darwin-arm64.tar.gz"
      sha256 "6879d71295b2de2d8ea2a612f97efc809fd24cbb9d42fe4c4c547c9f75bc30cd"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.0/fireemu-0.79.0-darwin-x64.tar.gz"
      sha256 "d06b7ace0d4a1f1f8fd4a7505913713be6c8cac5c2b06c2b29d9bcb82cbe128d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.0/fireemu-0.79.0-linux-arm64.tar.gz"
      sha256 "ca775e6c815c013361c47901da433b00cc7c13b8954efd25bf37190d1fa3e992"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.0/fireemu-0.79.0-linux-x64.tar.gz"
      sha256 "29740d0d4492eb82b1229f4c5a88eb166bad9b77bc975c971d436ee7ee88fcef"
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
