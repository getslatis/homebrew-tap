# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.005859"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.005859/slatis-darwin-arm64.tar.gz"
    sha256 "39071d5b61fccba7becb82ea7120439ce5de49a535998fb189572e92ca40ced3"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.005859/slatis-linux-amd64.tar.gz"
      sha256 "104e018d9583b1d76a2b87c026cec32584acc7663a853ad4d53c924ee27c0d7a"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.005859/slatis-linux-arm64.tar.gz"
      sha256 "3b25fdd8c9e204078198bd68a94e4f13fee0cf6015322ba2c34c1c90ec71c070"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
