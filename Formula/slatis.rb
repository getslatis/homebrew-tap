# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.2.020126"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.2.020126/slatis-darwin-arm64.tar.gz"
    sha256 "49ab58c6a73b8ca8b824afacb7d194532b00c13fbb482e95ae62fe0f04875071"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.2.020126/slatis-linux-amd64.tar.gz"
      sha256 "79db614203ef492b67e1c29f223e53f4b79c21f23524e960bc3bb5a089eead8a"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.2.020126/slatis-linux-arm64.tar.gz"
      sha256 "480228bf4ebbcdd8fa460e6598d6a0ea8d3d7fe34790b1d7d70598e6083bb2a6"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
