# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.224456"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.224456/slatis-darwin-arm64.tar.gz"
    sha256 "b17c4ad7bf12c8cb5774d79152d4da81e6f64e698e575e4e585fe93165d02e18"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.224456/slatis-linux-amd64.tar.gz"
      sha256 "54421bd28f86b4489ca350b3c464e42cf0eebdae7faf69a8f187d06e061c771b"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.224456/slatis-linux-arm64.tar.gz"
      sha256 "29cf25491592c067a0e7b1a7f14ce738838b7821de99c52868abc7362abcc085"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
