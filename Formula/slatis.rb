# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.045955"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.045955/slatis-darwin-arm64.tar.gz"
    sha256 "f480ee5ce6f15cb25de36d7c6be2c146a956eb3b90c63b7fc179d218978f545b"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.045955/slatis-linux-amd64.tar.gz"
      sha256 "2be5c492beedd4be16440ff25bc0ccaf45bec917d1b56b6cc27f860237ede074"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.045955/slatis-linux-arm64.tar.gz"
      sha256 "6085c51de0c313f2f00783e443d3b36cdb1f4ca68d03c55c37f424af67df6777"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
