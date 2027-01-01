# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.031110"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.031110/slatis-darwin-arm64.tar.gz"
    sha256 "ce534fcacfff19adb51325346f30fc3bad662f8644016b68a64ca4b5dabfda15"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.031110/slatis-linux-amd64.tar.gz"
      sha256 "4b4f98d44dea68ed492bf18afb66b5c9d06af1ad2f1072fa5409a719b5d74aec"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.031110/slatis-linux-arm64.tar.gz"
      sha256 "27fefb16c29a5f6f83eb1c2ae6481baa2b4a282c8d2e9dd6850915f999c41918"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
