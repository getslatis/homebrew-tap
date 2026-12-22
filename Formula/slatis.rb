# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.201628"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.201628/slatis-darwin-arm64.tar.gz"
    sha256 "f7a65f2bb55be86260ce48df9acdad5b42f2d7d70f792ed6d4e51adee57e3b2e"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.201628/slatis-linux-amd64.tar.gz"
      sha256 "7db9ef829de8de113039e748167725bc94001af2844fb73bee475249d3e87668"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.201628/slatis-linux-arm64.tar.gz"
      sha256 "2082054fade1b1aa354d4cbea3fe34dc0fd2ceca20c7f328645def97e08d7166"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
