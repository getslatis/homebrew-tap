# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.8.015255"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.8.015255/slatis-darwin-arm64.tar.gz"
    sha256 "cd881117a748492987163060db4a250d6d977527487bb00dec8aa48004282a16"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.8.015255/slatis-linux-amd64.tar.gz"
      sha256 "3540ac31c584e6ef2acf741cd85661c15f70bb6cf48e5d2a4ca0e7b643de5407"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.8.015255/slatis-linux-arm64.tar.gz"
      sha256 "b4804fabbfbc8ec6a81055cf85020c552d9663565a5d22600e018893759822f5"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
