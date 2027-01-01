# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.055802"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.055802/slatis-darwin-arm64.tar.gz"
    sha256 "0724c6c94a8f52e53ec1d3ce03b73a893d63d581f973d23f6c3447651230f585"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.055802/slatis-linux-amd64.tar.gz"
      sha256 "5941ef797d94e90849c909a0b0c52c7e9a3b3ee05938b68c9cfd6c9c48750ebc"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.055802/slatis-linux-arm64.tar.gz"
      sha256 "c7ebb58212fd6e86f46f6bbe775706ff785bed58aa44ed44a37e8e74882ca48c"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
