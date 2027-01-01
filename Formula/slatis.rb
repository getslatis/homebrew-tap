# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.213825"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.213825/slatis-darwin-arm64.tar.gz"
    sha256 "f9f5e341f5314fb3204524cbfa5008763b0b779c7c32cc4fa242121a6776e0e8"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.213825/slatis-linux-amd64.tar.gz"
      sha256 "4b5364b4a8e1c92eb2b0c8fade7469f350a796e4008b2b34e5dcc68dd10b33d8"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.213825/slatis-linux-arm64.tar.gz"
      sha256 "9f67a1e951b217f5754c16ec8a92a54861f4013c36f6fb405303f8a32b6c23ce"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
