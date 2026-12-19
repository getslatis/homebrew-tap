# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.143442"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.143442/slatis-darwin-arm64.tar.gz"
    sha256 "31237bd7bc34cf156ce1a5d8b410a204e72274b2055ad3d28dff4a4222dfd1bd"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.143442/slatis-linux-amd64.tar.gz"
      sha256 "03db054347d92e414ad78b9e4133b8a2d75d6870d5d325eb8152ffe99707b46e"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.143442/slatis-linux-arm64.tar.gz"
      sha256 "4e7516efb5ddbbe4507e6a9489b0b998000ed1be2fa6f8f80c9e9c9ce9b9ce15"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
