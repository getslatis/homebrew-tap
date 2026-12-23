# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.053000"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.053000/slatis-darwin-arm64.tar.gz"
    sha256 "c1044951e27ff15e3471e01713f5012da8007a4c29dea36ff8bb95c0afe6064c"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.053000/slatis-linux-amd64.tar.gz"
      sha256 "3b0207bf3beed54421ada6c8b8cdd603ef567607b72d6cd5e5732f1ebf50a7fd"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.053000/slatis-linux-arm64.tar.gz"
      sha256 "a533bc1631e19a1989a2c81f6033255815108b8c64447a9a3f1bd77d59173f40"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
