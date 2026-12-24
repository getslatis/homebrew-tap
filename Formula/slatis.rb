# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.24.225705"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.24.225705/slatis-darwin-arm64.tar.gz"
    sha256 "f2c5201a8c4bc9256070eb697ab74cd1d9eeb4b46a87c1f2315eafab80cf76f8"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.24.225705/slatis-linux-amd64.tar.gz"
      sha256 "f46858ce91128cd456f44191801908b84480ab6d7a4b11b8f0a3025d9f0acb2a"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.24.225705/slatis-linux-arm64.tar.gz"
      sha256 "703a9f6a9f4b6e6d2bc8c9f0853e2fe5f31b4cc5d78d942ae5fde7f63f8fbcbb"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
