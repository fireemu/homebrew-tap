class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/fireemu/"
  version "0.80.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.1/fireemu-0.80.1-darwin-arm64.tar.gz"
      sha256 "9f081d84fdcd4a0a96a17e6c469eb4594039e89a6580339f755f1044b4f63c17"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.1/fireemu-0.80.1-darwin-x64.tar.gz"
      sha256 "7be492f07fd89dc289aa862a4c8ea64ea9c5a4f85e4b3c49f65ea152b5e089db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.1/fireemu-0.80.1-linux-arm64.tar.gz"
      sha256 "b6401a1a77cc89bdab587c435f2c3ebf8d7dd14f7a16e9d795882a439bde43da"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.1/fireemu-0.80.1-linux-x64.tar.gz"
      sha256 "6bf7baa41665c98b18e794bd83341667c1562678175da8ddc10f7cae095b7c70"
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
