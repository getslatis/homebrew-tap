# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.230554"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.230554/slatis-darwin-arm64.tar.gz"
    sha256 "7ee643d82a10690edf7f2dd7411dc49be7d4faa2d46a0126c6afa10795969f23"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.230554/slatis-linux-amd64.tar.gz"
      sha256 "b034bc3618285f8a6b7251fdc2066d589cc430205a22be340c61943bfbc4e112"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.230554/slatis-linux-arm64.tar.gz"
      sha256 "3ab2bd8ab3975f9afd3e8499e136cd4f523ee2d8909dad2c43bc0ff84cfb4797"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
