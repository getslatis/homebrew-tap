# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.13.050239"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.13.050239/slatis-darwin-arm64.tar.gz"
    sha256 "6f2af1bb75146f799dfe0fdae0a0c05e049700112638cc99e051ba700f0f51bd"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.13.050239/slatis-linux-amd64.tar.gz"
      sha256 "4c0132bf8473d4ad7465862eb51e34c3c5e5bbbcd01d2a8f60392350617fcfde"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.13.050239/slatis-linux-arm64.tar.gz"
      sha256 "81a0920474fc075a9ecf7de12699b03f7d7e9686c2a52f83cae705f84c7db0d9"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
