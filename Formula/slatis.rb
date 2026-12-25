# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.24.235642"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.24.235642/slatis-darwin-arm64.tar.gz"
    sha256 "a75d3c2ef2b67b51687ef9b8edb5d99656cfe340cf60993bc2859b469bde4104"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.24.235642/slatis-linux-amd64.tar.gz"
      sha256 "11bb44bf44fa2185e1cf8873fb42db07308330b2d0803c1b5b93e7726df883a1"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.24.235642/slatis-linux-arm64.tar.gz"
      sha256 "8232cc5a2fb9cb90d77f0e9ac0f6c861ea235167a2d4caaaf0b8d76d04da652c"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
