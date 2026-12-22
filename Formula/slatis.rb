# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.131849"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.131849/slatis-darwin-arm64.tar.gz"
    sha256 "a8b53e0715d494f863252e8cd814e6afd5e19cbcc3eb1e5fb391b8c8b9f02a2d"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.131849/slatis-linux-amd64.tar.gz"
      sha256 "82c36bd30430920dcd70d7d0f3b9dec1b88c73e6afe4fd216fbceadad4081cd1"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.131849/slatis-linux-arm64.tar.gz"
      sha256 "b5c068cc18c4f3c19f2a8fdf4cf8bb8e34a9597b7ca21273d0a53a05a603b188"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
