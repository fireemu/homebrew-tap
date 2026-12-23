class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.0.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.4/fireemu-1.0.4-darwin-arm64.tar.gz"
      sha256 "0980597322f1a172b874ef56eedf3137df17216fd4a6c6cf05f8f97cfd6f8fe3"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.4/fireemu-1.0.4-darwin-x64.tar.gz"
      sha256 "8c703d3ec6d42437e9eaeb3625f73e89f8cad2930fecffb8962e15758d2fe44d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.4/fireemu-1.0.4-linux-arm64.tar.gz"
      sha256 "96fd387efe5b0099da05f5120e778e7e3f240dcee19c95e01811da9ec5d504bb"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.0.4/fireemu-1.0.4-linux-x64.tar.gz"
      sha256 "83e7f1b6ec4d83d001f1ce9b5557cf2082564c638b86bfe4220ccc2a2c17ef22"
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
