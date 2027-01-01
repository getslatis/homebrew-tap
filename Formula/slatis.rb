# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.191552"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.191552/slatis-darwin-arm64.tar.gz"
    sha256 "f84d047243f974b739ad4fefcf91009920a4c21b8d95d36a88c60c06a0b7b89d"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.191552/slatis-linux-amd64.tar.gz"
      sha256 "3fe80bd9ad2c875da23d749ec5a28694a8520f8f7eaeae8a01e95ee56ae3bea7"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.191552/slatis-linux-arm64.tar.gz"
      sha256 "12a8c08aad219052387208332f4ee50ecad8cf874502e8a64c3445b8f86e632a"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
