class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.6.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.6.1/fireemu-1.6.1-darwin-arm64.tar.gz"
      sha256 "e03bb9b619cd4a3dc820c1bbecbfc6d947135c10bf429527c72ce280bc85643b"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.6.1/fireemu-1.6.1-darwin-x64.tar.gz"
      sha256 "dbdeaf43f7e5328779e76e4212c6e4710da182d99ba6c891a39b953d615c6df7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.6.1/fireemu-1.6.1-linux-arm64.tar.gz"
      sha256 "3e64b3b19cca419612cf14ad8e0c9f7095353e792799a258d80586f67ddb9329"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.6.1/fireemu-1.6.1-linux-x64.tar.gz"
      sha256 "3e7e3661b7eaf0d091188143321546dfcffac6c22b5029c95cde63009e027cf6"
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
