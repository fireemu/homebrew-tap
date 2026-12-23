class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.1/fireemu-1.0.1-darwin-arm64.tar.gz"
      sha256 "98de2b9b1de30d8179339cd5329b418c59387518d585a1cc33e745787f1695ac"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.1/fireemu-1.0.1-darwin-x64.tar.gz"
      sha256 "f58eb6d3583cf03d4031a7e0d3ed91cfe81d44a3f60d8b1f40599e6182548732"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.1/fireemu-1.0.1-linux-arm64.tar.gz"
      sha256 "a079f86754990862dacef4c75bb7ada94bb54a1f2d6b9b1b254857e97505b889"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.1/fireemu-1.0.1-linux-x64.tar.gz"
      sha256 "fe8dd8d861c97b84dac5f90db82be8bc9c3bf622080f6577be13afde66fa859d"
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
