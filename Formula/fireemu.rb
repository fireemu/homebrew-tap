class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.0/fireemu-1.1.0-darwin-arm64.tar.gz"
      sha256 "ba8a51946c96b727a179270e0314431ddcc4a3f2a220ae53410e6c828fa888ff"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.0/fireemu-1.1.0-darwin-x64.tar.gz"
      sha256 "c0cbb2038c941c2832dee165069e9d873b12d91c1bcc581a32c7a300e609733a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.0/fireemu-1.1.0-linux-arm64.tar.gz"
      sha256 "437873ceb566fc08a279bbba0c6ce3f920680510141b77a15edd4606705a9e6f"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.0/fireemu-1.1.0-linux-x64.tar.gz"
      sha256 "82e05e3f508d985b75a031d94cc83c31353017fb73c9e946835b2cccfa560714"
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
