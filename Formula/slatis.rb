# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.2.065930"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.2.065930/slatis-darwin-arm64.tar.gz"
    sha256 "2aff074716ddfeaee39e377e78100ac82971da0d1f2945be5eed99a598ed9c7d"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.2.065930/slatis-linux-amd64.tar.gz"
      sha256 "82a03e80d12b9d7889bd200c65081982cfe5ed82898afcf17da500f14fb4255e"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.2.065930/slatis-linux-arm64.tar.gz"
      sha256 "57e97ace582a09177960405d0cd32dae5eee6da578e9fabe4d8e9650865de66c"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
