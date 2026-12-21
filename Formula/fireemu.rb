class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/fireemu/"
  version "0.80.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.7/fireemu-0.80.7-darwin-arm64.tar.gz"
      sha256 "14cfd7d4e591c05b50716c5c82eb758a53c6dcaf54f2bfdde7e441c11963716b"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.7/fireemu-0.80.7-darwin-x64.tar.gz"
      sha256 "f446ae8011cb90b6049257a0c83785a091909a2a8945f254d41f3329b2f2a793"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.7/fireemu-0.80.7-linux-arm64.tar.gz"
      sha256 "c7987a734a266fc4e5155773797b21f405c55003eb63d34dbfff3b1e4e7fcd27"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.7/fireemu-0.80.7-linux-x64.tar.gz"
      sha256 "21e78a9a3827260ba8b641a87b85d812e0a77e753a62731a1f872187af3abfd6"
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
