class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/fireemu/"
  version "0.79.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.1/fireemu-0.79.1-darwin-arm64.tar.gz"
      sha256 "6fe8c0b2bc1ad4a5f7e29a310ebe13d77f341e3a0e021f6957b0e4088f53b431"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.1/fireemu-0.79.1-darwin-x64.tar.gz"
      sha256 "bd314f41214d23d4e647bbca6f4be6abf55b838ab25d67a8bb55c68b93ce8718"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.1/fireemu-0.79.1-linux-arm64.tar.gz"
      sha256 "5e0c3257204405cf1e248e331190c71fa5981214588e3b1d5ddaedea5e4cae5d"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.1/fireemu-0.79.1-linux-x64.tar.gz"
      sha256 "d97d857a3486fbf12ace96dd3bf8761be9a3cd6a8f3d7f4675ab28b57aa94f61"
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
