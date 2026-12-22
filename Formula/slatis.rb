# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.195637"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.195637/slatis-darwin-arm64.tar.gz"
    sha256 "d1f7e81858328e32f305e591cc12186c676d1e7bad61017cbd76a041f66797a5"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.195637/slatis-linux-amd64.tar.gz"
      sha256 "d8df1b48aecc25aef7cd9c96eedcfaa87a31eb25148a9f17874c0297b2e39ad0"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.195637/slatis-linux-arm64.tar.gz"
      sha256 "9c0a780271ba629fd949677019c34859ea473f4b38f958598bdb67f07af939bc"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
