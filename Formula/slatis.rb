# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.214021"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.214021/slatis-darwin-arm64.tar.gz"
    sha256 "6edb985e2833262bfd2bdbd5df39d69ee90bd1cbf3cd1c77211dc6f86b7ef0e2"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.214021/slatis-linux-amd64.tar.gz"
      sha256 "cfb95b687e07f4265abe41d84ef76ce39b6cc0fffd0e89bf8845b6abe3c56262"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.214021/slatis-linux-arm64.tar.gz"
      sha256 "6c1e0e39ee9288e71772ba2d92c3900c37daa475f014f2648e6c6b9516fe79f7"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
