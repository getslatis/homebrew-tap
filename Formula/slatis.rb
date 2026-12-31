# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.31.170527"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.31.170527/slatis-darwin-arm64.tar.gz"
    sha256 "efdc359ec7861bdb5956a4f5dd74490996bd0f5d4911fbd760a15c62ae3e2c02"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.31.170527/slatis-linux-amd64.tar.gz"
      sha256 "5749436f067a721b20f78a7ad2a3b1735c56b76b8b608d775cdb0a83fbea5f7c"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.31.170527/slatis-linux-arm64.tar.gz"
      sha256 "2f2e274db2b78fb42b3a9629ddfe7e4553b8d1e43bd6b6a8c236a97eacb26179"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
