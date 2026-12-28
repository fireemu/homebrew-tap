class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.3.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.3.2/fireemu-1.3.2-darwin-arm64.tar.gz"
      sha256 "65ade1f8c1972d19140698c89b0424acd29f5650332cd52ef8fef39dde6778b7"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.3.2/fireemu-1.3.2-darwin-x64.tar.gz"
      sha256 "916fdbe24d009f58ded8e307a16382e91aeff681374acf6f340cb6a8481e3b59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.3.2/fireemu-1.3.2-linux-arm64.tar.gz"
      sha256 "b08db86ced74517fc192186cd16f41011093e2ed3268de8891890d5a2b7ca148"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.3.2/fireemu-1.3.2-linux-x64.tar.gz"
      sha256 "48a854b0cd12b142040cf2f1a7d0514868bca6a809af199c548939f1df22ffcc"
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
