# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.2.030135"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.2.030135/slatis-darwin-arm64.tar.gz"
    sha256 "613566da3dab30e045ae6258777920e47469e38d5f604348b73922e7f7714096"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.2.030135/slatis-linux-amd64.tar.gz"
      sha256 "c605d0de19c391d79436116961bb9aa4f41e59ca0206d867e1f530ed3f124ee6"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.2.030135/slatis-linux-arm64.tar.gz"
      sha256 "59f9246ee6ebe94679951b3a36ca7f0191df28c092cdf3fcfb39067788290dbb"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
