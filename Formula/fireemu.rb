class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.2.0/fireemu-1.2.0-darwin-arm64.tar.gz"
      sha256 "39a9b92a49987f234616ddadb7b49587d018822fa41cba19ae73737ab79c800e"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.2.0/fireemu-1.2.0-darwin-x64.tar.gz"
      sha256 "d598821bbbd3ab22982452558e364dd8bcea15565341ec1cae558c18bd0e529f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.2.0/fireemu-1.2.0-linux-arm64.tar.gz"
      sha256 "de218ad29e0b296661e9db4a64e3872d2e1ea7a67d82b620c160ca9569d05533"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.2.0/fireemu-1.2.0-linux-x64.tar.gz"
      sha256 "67ecb95910ec6b4564e33a92aea544ff49a145204eea15623a02655563c85395"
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
