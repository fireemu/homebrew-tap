class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.1.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.8/fireemu-1.1.8-darwin-arm64.tar.gz"
      sha256 "105fdda7b2ca23a8b3ddccdadf20a465ba1c3c2248f3c0e901c4c62e59a8e345"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.8/fireemu-1.1.8-darwin-x64.tar.gz"
      sha256 "91202ce3cea26a54657b156969c1b7047a9186f5e18ea8adafb492c73f2209bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.8/fireemu-1.1.8-linux-arm64.tar.gz"
      sha256 "fb6c954e1d406cf897e80bcafe2da841af63ae98b05fa9e103f727e7adc6f1e0"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.1.8/fireemu-1.1.8-linux-x64.tar.gz"
      sha256 "cb00f5e74192c02295dd5fbefc09650e33141af435fcd1b8cf5f7b31b7157616"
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
