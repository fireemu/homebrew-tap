class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/fireemu/"
  version "0.80.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.4/fireemu-0.80.4-darwin-arm64.tar.gz"
      sha256 "3e764a4a0e49f6c18ae2cdcc721cc47aceee452639bdb0bcc0911d3281a3bdf2"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.4/fireemu-0.80.4-darwin-x64.tar.gz"
      sha256 "59dd3dc3c74a8c4407f5bded02d22191eec4f17d7a964b553d309fb9877474e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.4/fireemu-0.80.4-linux-arm64.tar.gz"
      sha256 "b3a9c2ff569cce0e9fe74c49ba7e55f88b925590ff39b5c995b5fa81e7a18d2c"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.4/fireemu-0.80.4-linux-x64.tar.gz"
      sha256 "08a3b7a9e704a3b49dfcbc44ae5c35a91d722ad6e6af3e9003954d12d706fd19"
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
