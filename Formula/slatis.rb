# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.7.215649"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.7.215649/slatis-darwin-arm64.tar.gz"
    sha256 "7b0e457b8a8ce24cf79af8a2a9cc37a17375a1f597442116753434251e82385a"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.7.215649/slatis-linux-amd64.tar.gz"
      sha256 "2119a8e59adf05956605dc0626e78739fce050fe166f544d0e51e5944bf335ad"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.7.215649/slatis-linux-arm64.tar.gz"
      sha256 "193af8abc06de60ea142d400d817615fb69da4a187bb38f0af46f7ec5ebcd97e"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
