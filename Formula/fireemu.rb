class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/fireemu/"
  version "0.80.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.3/fireemu-0.80.3-darwin-arm64.tar.gz"
      sha256 "cbaef35db29fac929f4fa4f8c7eff5f2c04691edb73e34ab842917eb9acde1f1"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.3/fireemu-0.80.3-darwin-x64.tar.gz"
      sha256 "2cef38b2c53b167a975676dfd423b5700aaa0354496b63c212df9de5747cf45a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.3/fireemu-0.80.3-linux-arm64.tar.gz"
      sha256 "e312b2754b55339a0b38b5f60f38368995e348ab91b833d362806158ba018dee"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.3/fireemu-0.80.3-linux-x64.tar.gz"
      sha256 "90e74085dd7acf9db9ca3f5d7043c0afb13e9e22c1840889526fe54b1850a0b5"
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
