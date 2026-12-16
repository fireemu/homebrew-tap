class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/fireemu/"
  version "0.80.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.2/fireemu-0.80.2-darwin-arm64.tar.gz"
      sha256 "a03ff6c7c7d5be8d32ae766cce418a4a946ef3f2bb4fcf3f9ff39d7a29f3df91"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.2/fireemu-0.80.2-darwin-x64.tar.gz"
      sha256 "7ff829621a01e4eb8ac32e8f0d7b2de329cc7ecad5761790005f01523c60e4df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.2/fireemu-0.80.2-linux-arm64.tar.gz"
      sha256 "571ae006e2cbbfde1b7a48d32f5848998b4afaed56b30a010be3775bb2ce7efc"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v0.80.2/fireemu-0.80.2-linux-x64.tar.gz"
      sha256 "42fe2bff25991e7a2226d2658ae0d40928a519cf2d76e00cf49dd1c2e095bb37"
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
