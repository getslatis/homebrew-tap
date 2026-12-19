# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.194203"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.194203/slatis-darwin-arm64.tar.gz"
    sha256 "7fee2d974062a8b44f15c64e43ae8e39607b0bfbdfb4063c29ca755ed1f6b422"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.194203/slatis-linux-amd64.tar.gz"
      sha256 "ea855e3969665473c6f1a3a81dfff9c17e4011ed33aaed6a850559abcefee548"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.194203/slatis-linux-arm64.tar.gz"
      sha256 "d8b29b0068971776cc27867da9e3806b26d17270a95ff6dc7b6dc9d2893b7c7c"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
