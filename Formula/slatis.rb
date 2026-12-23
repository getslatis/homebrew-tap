# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.055439"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.055439/slatis-darwin-arm64.tar.gz"
    sha256 "59277aa99a84cc8e604d7963b3c5ccfdcb1b692a134235175f12c19c4eddaa3c"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.055439/slatis-linux-amd64.tar.gz"
      sha256 "140cdb15ae10d5a61eabb2561457479efa41d8352224796f362cd2afae3d2d8b"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.055439/slatis-linux-arm64.tar.gz"
      sha256 "37343d50c0b2ccad4d83ae451738cbda27f8ef4e2f95ba5fc2dd179e59f30e37"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
