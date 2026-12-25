# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.25.012825"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.25.012825/slatis-darwin-arm64.tar.gz"
    sha256 "19dbca9570fd7d93b401c96df0942c80f969ab183d52275f17aae7e9d25a4248"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.25.012825/slatis-linux-amd64.tar.gz"
      sha256 "b8a0eea557a2c167a2756240c7d48e7c41e8b8e633b030d69102c10ba7771028"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.25.012825/slatis-linux-arm64.tar.gz"
      sha256 "d7ce7fa2f7920562a54e80e1533d3200b0181a272791863b330a855376ac7e6f"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
