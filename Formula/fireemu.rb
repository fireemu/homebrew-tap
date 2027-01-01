class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.9.0/fireemu-1.9.0-darwin-arm64.tar.gz"
      sha256 "cfed8c602b50b86c2f1a2f4bbea25d3c48f8c3a4bac30a2f551950c653264a7f"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.9.0/fireemu-1.9.0-darwin-x64.tar.gz"
      sha256 "12a4263f2d091cbb7228a8c1c56e941bddf4e120a12ac7de2772ef0b5795b71d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.9.0/fireemu-1.9.0-linux-arm64.tar.gz"
      sha256 "2e328afc74cc96d9d205970090433afb37710730ca64cbdd474cd336b08a2542"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.9.0/fireemu-1.9.0-linux-x64.tar.gz"
      sha256 "dd8bdb666897c65cf9870ee4fa83a4edaeb02c83e1d1a8a7439a4162a474504f"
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
