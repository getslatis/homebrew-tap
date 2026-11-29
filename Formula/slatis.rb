# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.11.29.215535"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.11.29.215535/slatis-darwin-arm64.tar.gz"
    sha256 "9a64ae770e5837801985702c0c112374cb3412817ad48ce3ebceb06af405a73c"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.11.29.215535/slatis-linux-amd64.tar.gz"
      sha256 "64f23955a4eb4e4c6826ce6ab94aa19db7e412d118d5d4adeb4645e62259f3b1"
    end
    on_arm do
      url "https://slatis.com/download/2026.11.29.215535/slatis-linux-arm64.tar.gz"
      sha256 "af9d78f2381c8f2a33bf0a183bcd22a088f9e61d6fad046eb51c28e1af0cb735"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
