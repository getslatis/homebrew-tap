# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.2.012604"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.2.012604/slatis-darwin-arm64.tar.gz"
    sha256 "ad25755ad48f97b3c8c55f6558b37a8eea5ba765cc51b575a133c63a43e06c79"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.2.012604/slatis-linux-amd64.tar.gz"
      sha256 "767acb2756f06ba0f685f022f9b26c7efd52a93a82a8b52e8ee24072d36e793c"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.2.012604/slatis-linux-arm64.tar.gz"
      sha256 "21acba1598afffcfa11fe404cf6c79a89a3ebd81ee99b243eaea101b8f0458f1"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
