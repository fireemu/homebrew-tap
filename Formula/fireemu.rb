class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/fireemu/"
  version "0.76.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.76.0/fireemu-0.76.0-darwin-arm64.tar.gz"
      sha256 "9d3cd2f386f346abcc4c4d72bbf980e601dc0b99393510b61880f0dae2b07a17"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.76.0/fireemu-0.76.0-darwin-x64.tar.gz"
      sha256 "f00a78dd1ae50be40cc3823e0661a9194eb26355eb9282dda9d7a2b3141fbff8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.76.0/fireemu-0.76.0-linux-arm64.tar.gz"
      sha256 "09a5ac44b83eb10a214f4f27db72c86c9e90d57af71e1261a5cc4455e3feb11a"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.76.0/fireemu-0.76.0-linux-x64.tar.gz"
      sha256 "d3c0db42cc55f1df6d9d5b888a1e9dc63f2b4df9c15e0b7212dc11fe0ad83962"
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
