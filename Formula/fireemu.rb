class Fireemu < Formula
  desc "Single-binary local Firebase emulator targeting production Firebase behavior"
  homepage "https://fireemu.github.io/"
  version "1.10.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.10.0/fireemu-1.10.0-darwin-arm64.tar.gz"
      sha256 "971fa98fdd80092dd03a00677fb110da41863e9af62df0556aa808e2e59a0eb0"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.10.0/fireemu-1.10.0-darwin-x64.tar.gz"
      sha256 "06914f36a521d56ea92e20dee3abdcac8784fd103d3b8a9361940bdd5468445b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fireemu/fireemu/releases/download/v1.10.0/fireemu-1.10.0-linux-arm64.tar.gz"
      sha256 "4f048f3f65581f470718e2e586cc95298dc04d97f47d78c99221a747115b2fff"
    end
    on_intel do
      url "https://github.com/fireemu/fireemu/releases/download/v1.10.0/fireemu-1.10.0-linux-x64.tar.gz"
      sha256 "6306513a15d93a0fa68e4f2b38557dba4f179f5c47661ebb1fce1a398ffed940"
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
