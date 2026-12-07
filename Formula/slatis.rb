# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.7.212347"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.7.212347/slatis-darwin-arm64.tar.gz"
    sha256 "e506010e679f1411caa8b4f3241daa5dd248fd44732db8334a4dbb2112d3f873"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.7.212347/slatis-linux-amd64.tar.gz"
      sha256 "9ef758c66f4138d0e536d7d01234d53f5bf2a7c0d252a2ab0f96f0508772ca75"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.7.212347/slatis-linux-arm64.tar.gz"
      sha256 "1e38719880ac920ddcd327542b0ef87ec0e30ce439f0429dfe95d6e08c3ba832"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
