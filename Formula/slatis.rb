# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.5.201545"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.5.201545/slatis-darwin-arm64.tar.gz"
    sha256 "a740619dd4c002570d2255c724eb0411e80c089cdc88e5eca459487064d89722"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.5.201545/slatis-linux-amd64.tar.gz"
      sha256 "e25486a02cd395c9908e475b29c9dba06e44ea6269c2aaf4369620ec6f6f7a09"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.5.201545/slatis-linux-arm64.tar.gz"
      sha256 "0ac033b35e4b6ed5f2fb4f586d40de44e85aa7da1a2e1d98b5f4dc9ff22447a1"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
