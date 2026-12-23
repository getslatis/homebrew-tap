# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.020418"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.020418/slatis-darwin-arm64.tar.gz"
    sha256 "fe29832ca90759105b8cf698dea0d68aec281b2b4f0bdb29b3ff8787e9ac9748"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.020418/slatis-linux-amd64.tar.gz"
      sha256 "04322a8722de9589cf707b617c1c23a0488e7b89ddcbd71c4ac05b004ce08b08"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.020418/slatis-linux-arm64.tar.gz"
      sha256 "59336bdb656e993f2f86ba9ed1f60f194950779da1959fdea1c2f08ca63371ad"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
