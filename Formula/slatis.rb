# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.033021"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.033021/slatis-darwin-arm64.tar.gz"
    sha256 "dd2da12f5d7b39151d615bcb283b4f99332c59d387ddb0a51f8a6f875af5a4b5"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.033021/slatis-linux-amd64.tar.gz"
      sha256 "819c0ee19105dd11ad774f4ef56a745945d75428701920e0cb168c8a8e0d7e04"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.033021/slatis-linux-arm64.tar.gz"
      sha256 "3fb351f198368eecc164b8c2406f9f90436fe4cd92cdb9a439acf5bf7314602c"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
