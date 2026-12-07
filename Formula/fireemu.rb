class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/fireemu/"
  version "0.79.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.2/fireemu-0.79.2-darwin-arm64.tar.gz"
      sha256 "410d403c6aa5b489dfbb96083836a54b2ee2a029da98e6976f9bf8dda7b640c3"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.2/fireemu-0.79.2-darwin-x64.tar.gz"
      sha256 "f5b8f950adbd5cb86be1427a05949e4e74cf280bf5e50d998e57ffc549513089"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.2/fireemu-0.79.2-linux-arm64.tar.gz"
      sha256 "91ab4bbeed1f8f24be32816ea85c75954dc6100f6985a529d98beaf6f7bd71f2"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.2/fireemu-0.79.2-linux-x64.tar.gz"
      sha256 "2fa7790bbd89ee2ff4a5b2e82e6a26b27884f09586538426c89ef1ca3d2d2902"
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
