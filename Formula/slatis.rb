# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.044636"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.044636/slatis-darwin-arm64.tar.gz"
    sha256 "da4ea8f9d6ff4a58ae608a2c922594993b3c776a57314fc1ab4b25bc41f7c6d5"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.044636/slatis-linux-amd64.tar.gz"
      sha256 "cdb84f83d4bad7e79a3afa56ce4c8806be51dce7f3cca75cbedeee2f5783e33a"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.044636/slatis-linux-arm64.tar.gz"
      sha256 "3e552c42bb8e9f5d5acc7d3ca0e45e5aa6fc05538cbc6f315da213aa802ab923"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
