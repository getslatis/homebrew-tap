# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.21.041143"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.21.041143/slatis-darwin-arm64.tar.gz"
    sha256 "b35ad73c17c11ed803cb29c4ae87ffd65eff265350f51ed7c928ad0f5cd0f462"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.21.041143/slatis-linux-amd64.tar.gz"
      sha256 "7a1cb817e279d0c50fdda114bd7001d58a9bff2d7f37ed88e97ee882a2d8d6b6"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.21.041143/slatis-linux-arm64.tar.gz"
      sha256 "134037ca146ad8a6922e179298303d34a6062b080c71ee207c36b84fff90eb8e"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
