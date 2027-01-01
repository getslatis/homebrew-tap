# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.205557"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.205557/slatis-darwin-arm64.tar.gz"
    sha256 "a3c84382a47d73dd08cdeb4388e71ade1fb16195cf4fb48016fb2b6eaacd1c49"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.205557/slatis-linux-amd64.tar.gz"
      sha256 "e3490567024e0c63f66cbf86270052fb0664966e438b8d0b943717b9c4ee2656"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.205557/slatis-linux-arm64.tar.gz"
      sha256 "842bfdd0197b7b8fbccefc213d345f5f233c51b1c206078198c3fe2fbe756cef"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
