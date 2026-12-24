# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.24.130126"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.24.130126/slatis-darwin-arm64.tar.gz"
    sha256 "bfb48f55b2c69355f8fe76db11a779359097ab30c4d5666a0c54613ffa5ecb35"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.24.130126/slatis-linux-amd64.tar.gz"
      sha256 "1bcf349575cb106228f7dfaea8aba614428c6558bbead11a1da4ead86049d30b"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.24.130126/slatis-linux-arm64.tar.gz"
      sha256 "fc3239110635afd51b736660c372505d448af0d83e013101e69c04eb4470d154"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
