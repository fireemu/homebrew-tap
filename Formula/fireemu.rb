class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/fireemu/"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.0/fireemu-1.0.0-darwin-arm64.tar.gz"
      sha256 "edf0bdf3fceca3a91695425c3cff6c5296944c3a64029f83f950d4b2928a2e96"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.0/fireemu-1.0.0-darwin-x64.tar.gz"
      sha256 "51d1cc50fc2010b37092aae151f89ec103e87643e52c5a926bef28bf2fea26a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.0/fireemu-1.0.0-linux-arm64.tar.gz"
      sha256 "abe8c26def897cad8e8c860f2ca9fe79a43d5fa29a90cd0637fb9d14d8071c66"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.0/fireemu-1.0.0-linux-x64.tar.gz"
      sha256 "134424afbd2cf510c061e61a984db45c2bf7c743d034dbbc1289c4ed0fb6e6ee"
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
