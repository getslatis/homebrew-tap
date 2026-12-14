# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.14.004945"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.14.004945/slatis-darwin-arm64.tar.gz"
    sha256 "4b056cf036506990d9a98dc57c47b50ea92ee0a4dec0aba8864a422700824d27"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.14.004945/slatis-linux-amd64.tar.gz"
      sha256 "4f54b760ff4ed81de504e990e78093a0c24faf16fb2c385d3114a5d313f1b654"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.14.004945/slatis-linux-arm64.tar.gz"
      sha256 "6e9a033e53d406d626560b94d04a859e0096f431e326fbd8402348d5c29f9e75"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
