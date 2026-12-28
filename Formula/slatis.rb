# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.28.043808"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.28.043808/slatis-darwin-arm64.tar.gz"
    sha256 "f163dfae50fb66566e226ec33f9ce913c6215bc6173faf13e5e5f188f3e7a1a7"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.28.043808/slatis-linux-amd64.tar.gz"
      sha256 "aa0385572be716bd80bf42f2d39f53f5364f31f116f94dfce847974671b937a5"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.28.043808/slatis-linux-arm64.tar.gz"
      sha256 "6c65685958720199a0f85288a917ea3f81c97bdcec208d05bca9e53b88c4214a"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
