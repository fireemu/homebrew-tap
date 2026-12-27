class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.3.0/fireemu-1.3.0-darwin-arm64.tar.gz"
      sha256 "d3bcdb8a2451325cbd31d5f1e77c3d57e35ebda2ae9c37de6ad444c1271cb443"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.3.0/fireemu-1.3.0-darwin-x64.tar.gz"
      sha256 "c83bffd293231222d220f5974eacd93ac4c04d5199ac080e416b0ae7f199b0b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.3.0/fireemu-1.3.0-linux-arm64.tar.gz"
      sha256 "898e14d134c46d3cf3e7f246ecd509a3281c3dc4f88c19173556496616c3aa90"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.3.0/fireemu-1.3.0-linux-x64.tar.gz"
      sha256 "444e327d85b035b290805f790629cf69c67013aae087156345b9aeb08f769ba8"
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
