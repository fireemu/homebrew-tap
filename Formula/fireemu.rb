class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.3.1/fireemu-1.3.1-darwin-arm64.tar.gz"
      sha256 "86bc8dca9871725fe73a65030d6fd09353524a710b2e1a247a42c1232de73fa1"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.3.1/fireemu-1.3.1-darwin-x64.tar.gz"
      sha256 "5fad64fa1990c72881b9ee59e630cee331eae7e2f4c2a7c8d19076a28aa75c93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.3.1/fireemu-1.3.1-linux-arm64.tar.gz"
      sha256 "d442e176495c7511c73545ea9b119cd4e3781302f17c9981744aec549642bad9"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.3.1/fireemu-1.3.1-linux-x64.tar.gz"
      sha256 "151d9e0764abfba6e9f005b1b8bd99177f1296094d7f666021242e303a462153"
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
