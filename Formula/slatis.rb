# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.2.015009"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.2.015009/slatis-darwin-arm64.tar.gz"
    sha256 "39e48a3de1883004d5439508f86ac03de555298205be532b21a05e42dabe3d56"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.2.015009/slatis-linux-amd64.tar.gz"
      sha256 "5e7647dd7c17c8395526611cb7abd7e7d11c6fb847fd8bab6684ba0795f4a21c"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.2.015009/slatis-linux-arm64.tar.gz"
      sha256 "6bfe99def823f12961785eb8c2430b8e7958724a563bcddcd0373c0df3aebc3a"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
