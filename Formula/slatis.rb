# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.13.210756"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.13.210756/slatis-darwin-arm64.tar.gz"
    sha256 "192029389ee3e3b531102a65fa49521e0928e8ebd66bce520e0985bad92e990d"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.13.210756/slatis-linux-amd64.tar.gz"
      sha256 "439168ae458ba6158cd452dddc4552bfe574cb58a161689961023ff0a6f95c32"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.13.210756/slatis-linux-arm64.tar.gz"
      sha256 "a2d33d12540c07696e5e99ae3155aa8a6ebfef9070966180dfc8eef9f4733c0b"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
