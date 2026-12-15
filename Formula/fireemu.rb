class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/fireemu/"
  version "0.80.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.0/fireemu-0.80.0-darwin-arm64.tar.gz"
      sha256 "ef9bc4f395ae53a9ff2f57cb33afc53815b45cbf95d50711eff74bfccd9b7b14"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.0/fireemu-0.80.0-darwin-x64.tar.gz"
      sha256 "f89b9c4917eba40fd86a175c611e47b652a780d17efbe3a83fddf3af7cd433cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.0/fireemu-0.80.0-linux-arm64.tar.gz"
      sha256 "7d6a82f7fe23600c26bd7bc17ad491254a1658c5b568f9ba5ef0be541cff57c2"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.0/fireemu-0.80.0-linux-x64.tar.gz"
      sha256 "a0b4ab527ff7770d64a5f97163a5c532a0119964a2aa6875ae805e5078be04a2"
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
