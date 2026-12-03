class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/fireemu/"
  version "0.78.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.78.1/fireemu-0.78.1-darwin-arm64.tar.gz"
      sha256 "ecc116c455cbe426011674ff722ae677165072003f7bd48b397eb3726f9ba8b2"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.78.1/fireemu-0.78.1-darwin-x64.tar.gz"
      sha256 "1cd3e3ab337d318bee4dd58157f11b34f3736598b5e286fa3c2ca556f0d3b853"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.78.1/fireemu-0.78.1-linux-arm64.tar.gz"
      sha256 "a171d99001374e35dc672ca393caef2ecba70037243445349cfb0ac73cbb1cfb"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.78.1/fireemu-0.78.1-linux-x64.tar.gz"
      sha256 "0853c15b8c1b3c503abe871a00c4691531790b3b1a0250a27c23971945bc8be7"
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
