# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.11.30.211616"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.11.30.211616/slatis-darwin-arm64.tar.gz"
    sha256 "660d3d514df99dad2b899a46f7ba1bc3b5c13cf2d74b2e1d9affeb01830ac8bd"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.11.30.211616/slatis-linux-amd64.tar.gz"
      sha256 "5da576e123787baafd497c1858f71a9f41717897dd971c703c5738b58c0fd474"
    end
    on_arm do
      url "https://slatis.com/download/2026.11.30.211616/slatis-linux-arm64.tar.gz"
      sha256 "75a3aea0e1d96ad90880d3c39f1a765f8f68d71ac197d6bdb27ea1df1f8613e9"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
