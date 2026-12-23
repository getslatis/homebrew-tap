# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.025649"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.025649/slatis-darwin-arm64.tar.gz"
    sha256 "07cbdc4b74870b18b87275c54772f5b00219dd0d4773e7ac4306e7b135b1a268"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.025649/slatis-linux-amd64.tar.gz"
      sha256 "2a98f0df0efd22d15b0c6eb3b57b2e249104635fa173bfc1c70a07194daafff3"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.025649/slatis-linux-arm64.tar.gz"
      sha256 "3dfabf4926c0f716b09a62a746398b2c8d1a5adcbb58c61a77cfd08c33e98c46"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
