# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.215411"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.215411/slatis-darwin-arm64.tar.gz"
    sha256 "2130121358c5ef7b20a372e9d8d365dec2cbb2018e4ef8399bbc848366cb3eeb"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.215411/slatis-linux-amd64.tar.gz"
      sha256 "05fd82d547717324a86d48973529960a5dcc173e0bd7d2c85c8436a1eedaddf4"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.215411/slatis-linux-arm64.tar.gz"
      sha256 "60b06afe554d6d5d1e5f57f2441c513d930b45c73d0d8b5e199cbea70d19a7c9"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
