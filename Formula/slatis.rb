# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.27.235233"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.27.235233/slatis-darwin-arm64.tar.gz"
    sha256 "f807f445d0b4afa5fa3a427c7eda1fd472f5c608bb3758c42a6afc826f862915"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.27.235233/slatis-linux-amd64.tar.gz"
      sha256 "58d78c6683ed6a7fd619c77afe02c99c04f3fc1c50ac154003654ff277752e25"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.27.235233/slatis-linux-arm64.tar.gz"
      sha256 "f036ac821c593f653925ce74dc160a9020e57b7d23222d0f6c44bb579a077d0b"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
