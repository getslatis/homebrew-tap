# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.100816"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.100816/slatis-darwin-arm64.tar.gz"
    sha256 "5d6452dd860825da573be0f70600d6963b8aedc65bf1ae20e165e43be946d310"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.100816/slatis-linux-amd64.tar.gz"
      sha256 "7d5f3aac8d765cd10a433b713feed28f03bbd808604d943bc745d7498be18e4d"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.100816/slatis-linux-arm64.tar.gz"
      sha256 "541c769e9c240fd3ffa64ca543eb2bead17fc01ffab346d15a3c88e908bbe0ae"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
