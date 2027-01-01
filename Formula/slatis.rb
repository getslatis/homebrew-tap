# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.172733"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.172733/slatis-darwin-arm64.tar.gz"
    sha256 "a25f90d787f4baeab1f98705916e442f3b263298fea0fd44a537c1e0accbb002"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.172733/slatis-linux-amd64.tar.gz"
      sha256 "e76991d20473505f893ad4c0239bc3af1b3bf1ff27b1e046a6b9a193423417be"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.172733/slatis-linux-arm64.tar.gz"
      sha256 "cbb92cce95dc4575635d2f7e68281f46f93e6f4bbfcb5ebbe40af97a334ba506"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
