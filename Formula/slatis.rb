# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.28.201029"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.28.201029/slatis-darwin-arm64.tar.gz"
    sha256 "a6f49e7f1c3d642f224a367dad925b2a7c5c622a67dbd5b09235c8c2d88243ab"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.28.201029/slatis-linux-amd64.tar.gz"
      sha256 "3788c5755f92794a69bce0f5d4ee46dec4f13da771e629be2b968fd1a4ce087e"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.28.201029/slatis-linux-arm64.tar.gz"
      sha256 "f34decebbaf5b96f2f9db2946521183239bed3bd98a758119ff8fe5cd5bdffe8"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
