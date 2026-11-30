# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.11.30.224133"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.11.30.224133/slatis-darwin-arm64.tar.gz"
    sha256 "af1c762aa332c2738105ef5a64e0f0b610e2ea8a2f27c9c7cd8d2cac9e41baa6"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.11.30.224133/slatis-linux-amd64.tar.gz"
      sha256 "081470115a3ea6bc721efac2e4521930c61ad92b98fb2d2e246a177784ab3b71"
    end
    on_arm do
      url "https://slatis.com/download/2026.11.30.224133/slatis-linux-arm64.tar.gz"
      sha256 "e833e2ed05f2aed66c04fbbd5da12d4ed43e3d7b01e88d1483c42de9e57b1077"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
