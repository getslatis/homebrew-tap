# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.161053"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.161053/slatis-darwin-arm64.tar.gz"
    sha256 "b8d8af226cbb0b1e311946511cccc528eb416e7589c469c2b79d90e800d8238a"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.161053/slatis-linux-amd64.tar.gz"
      sha256 "3bbb29990ea0592bb152438240b9ec2c6dfb29669b4dcc12adaff2b56d4c2b32"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.161053/slatis-linux-arm64.tar.gz"
      sha256 "6fd654c481afcb54d97181d1832143f5be541e02db771dfebdfe7d5b632ad1db"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
