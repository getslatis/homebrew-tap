# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.31.190923"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.31.190923/slatis-darwin-arm64.tar.gz"
    sha256 "4528c36fb5e7c6e0b12bfc517909231feedfef3345354c2d9f2ca0270d45351a"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.31.190923/slatis-linux-amd64.tar.gz"
      sha256 "c6878abeeb5986109378d5b2578451935391564c2747bb6b657a40d91278d00e"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.31.190923/slatis-linux-arm64.tar.gz"
      sha256 "f755b886b9e7296a3de2aac55db97d847285d32d5ffcc0151df5f8459fdf7aa8"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
