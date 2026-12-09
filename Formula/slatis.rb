# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.9.200816"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.9.200816/slatis-darwin-arm64.tar.gz"
    sha256 "7c1b46fc12abf105f9d4923ae5d6e84f7881e36a3ef165df6b69855fc4b793f0"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.9.200816/slatis-linux-amd64.tar.gz"
      sha256 "f7732e520ebbe3e9c0f51c1ad46d70b87267cded26ee366079a90b04513e6dad"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.9.200816/slatis-linux-arm64.tar.gz"
      sha256 "4d10820b0f2894087b6048b35b54906157c54fd468916de3eb9603d819147f7d"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
