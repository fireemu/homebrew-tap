class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/fireemu/"
  version "0.79.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.4/fireemu-0.79.4-darwin-arm64.tar.gz"
      sha256 "8fb8a0fcbb21f3d5ceb7cacdd5b48e1b57ad9b5045c546ab14adab695f288a1a"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.4/fireemu-0.79.4-darwin-x64.tar.gz"
      sha256 "dae86934e300a254b2613ced16c4220c5b8432d21791cbc51d897658c6a64aa9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.4/fireemu-0.79.4-linux-arm64.tar.gz"
      sha256 "9016a112b920a5bbc8cca8174751ed3424e43589b7bb25178ef200947f4fcdcb"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.79.4/fireemu-0.79.4-linux-x64.tar.gz"
      sha256 "a0e0f97f178c99a902ee5d69ad96104d156601b397b9306b5ee03ff178ed24a4"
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
