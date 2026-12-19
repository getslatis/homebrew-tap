# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.231836"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.231836/slatis-darwin-arm64.tar.gz"
    sha256 "1a2b8a139d0f179fec9cbdcbde69c2d41fd800af72ed159498a221087725bfa7"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.231836/slatis-linux-amd64.tar.gz"
      sha256 "8bfc1bac8f44a7d2b5b23070797bf28ff792e1dd4188e79bca2f3015bbbc7293"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.231836/slatis-linux-arm64.tar.gz"
      sha256 "d0e4689b849a3aa0b1328f1f73941e55cdc794940e1c59283ec08f0ce9f5a4f5"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
