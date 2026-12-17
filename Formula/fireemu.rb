class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/fireemu/"
  version "0.80.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.5/fireemu-0.80.5-darwin-arm64.tar.gz"
      sha256 "bec1b877ae76abb3e3efe63e1f68f6ce308b470306cc5caa610a8e87ab019b8b"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.5/fireemu-0.80.5-darwin-x64.tar.gz"
      sha256 "730e0384a6573c410832205016d944a0cdb504aad075afafb84c7408e6422128"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.5/fireemu-0.80.5-linux-arm64.tar.gz"
      sha256 "a5bc1f0a2915e8f9190d268003d4cdacd19c6a5b46b8814fb0d449a46776994d"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.5/fireemu-0.80.5-linux-x64.tar.gz"
      sha256 "eeab7c9cd7819f4d7f436f049b4dfaa8647ca2211a4a79a83c3bd5e4747b12f5"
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
