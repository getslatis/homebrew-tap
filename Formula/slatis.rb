# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.11.30.012904"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.11.30.012904/slatis-darwin-arm64.tar.gz"
    sha256 "8e1ce32a62e207397c3e396538eaa2276539a0f8c3c2a735b8ca004f004b9d1b"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.11.30.012904/slatis-linux-amd64.tar.gz"
      sha256 "3600d92190c28226e17c76985e31df3d30ace3ae19affa547d78c37f238821e8"
    end
    on_arm do
      url "https://slatis.com/download/2026.11.30.012904/slatis-linux-arm64.tar.gz"
      sha256 "e51db3810fca16aaa588051c5924735a15300c9fb8116706bd8ae1a5a986b624"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
