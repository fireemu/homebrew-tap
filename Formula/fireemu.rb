class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/fireemu/"
  version "0.78.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.78.2/fireemu-0.78.2-darwin-arm64.tar.gz"
      sha256 "235668bb1875f49017dd393cdb40df6887b0a658032374977a5f9683eb781bbb"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.78.2/fireemu-0.78.2-darwin-x64.tar.gz"
      sha256 "5bff7e41905b047f62413a31de1de4f790528eda648569a69c5198a8a6c06315"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.78.2/fireemu-0.78.2-linux-arm64.tar.gz"
      sha256 "06afb2a93bd6870af2a9522a667a6b4e851adb05ce6f69c566a35761a14bb99e"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.78.2/fireemu-0.78.2-linux-x64.tar.gz"
      sha256 "8cec2a49b59c9d02ff87611c558a49fdd844035ba1a485e01173eb240382997d"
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
