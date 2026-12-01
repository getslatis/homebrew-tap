# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.1.221856"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.1.221856/slatis-darwin-arm64.tar.gz"
    sha256 "410516243f3cbc841eafbf348f3b9c514daa0dae2d148b33adb3c76881a01f37"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.1.221856/slatis-linux-amd64.tar.gz"
      sha256 "eb64a16eed864148cc8cc41cce941bc90cd8ee021b7ef077a7c75fb8f780ea9d"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.1.221856/slatis-linux-arm64.tar.gz"
      sha256 "1afd0991dd47dd6cd613114d23eb02617b17b79a636211482d274f0ab342ed84"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
