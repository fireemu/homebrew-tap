class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/fireemu/"
  version "0.74.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.74.0/fireemu-0.74.0-darwin-arm64.tar.gz"
      sha256 "206de0cde07389b11f64b94d036d1624c7338d7cf33d78063e32b14a9c4a3be6"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.74.0/fireemu-0.74.0-darwin-x64.tar.gz"
      sha256 "3768b7c56eff017597eb2abe189014f83018a131cb7376b9b31d718b96d289c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.74.0/fireemu-0.74.0-linux-arm64.tar.gz"
      sha256 "bb9d5c5399e9c84620a9562af86c33c6d4f606f64e2129c517698fe49ad4c627"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.74.0/fireemu-0.74.0-linux-x64.tar.gz"
      sha256 "78df682419579e8eb2a2ed3326090d7c6661b683050db55f1667dc32b20ae55a"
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
