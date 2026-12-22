# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.024909"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.024909/slatis-darwin-arm64.tar.gz"
    sha256 "55a5c7093a6e83d211dd8fce0f351320c8228ad22746c4fa7d9edd88de3a8806"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.024909/slatis-linux-amd64.tar.gz"
      sha256 "4d941384928e49a3a242cb5a6049d45f0c2c9d5c85ce89a3555190e738f5fa21"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.024909/slatis-linux-arm64.tar.gz"
      sha256 "74d0d819796dd3cc893f1f32a6043fdf1454908b54781c0b80bb51b72023663a"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
