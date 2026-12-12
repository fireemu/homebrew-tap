class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/fireemu/"
  version "0.79.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.3/fireemu-0.79.3-darwin-arm64.tar.gz"
      sha256 "04ad2b69649a855235abe244f0eb90436646b64505273b31f24f4be1791ad6e2"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.3/fireemu-0.79.3-darwin-x64.tar.gz"
      sha256 "59805726f4d5a4b406dbd66d2dded06b3d86ccbce8cb2061c2afa3359ff76f7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.3/fireemu-0.79.3-linux-arm64.tar.gz"
      sha256 "f4923cd28b96ba0e4692ca85b368b9299c46a3848639ecbe881ae64e7243d85a"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.3/fireemu-0.79.3-linux-x64.tar.gz"
      sha256 "8a5d5cd3494a70e0ab7f712166b3068ca4ede806a62b4aa4cb6fce596c15d665"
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
