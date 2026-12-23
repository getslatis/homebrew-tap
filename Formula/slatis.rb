# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.061642"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.061642/slatis-darwin-arm64.tar.gz"
    sha256 "f05efbe23909b84c7052b778dfca6d07509386ba80f58b53cf3efd1122defb3c"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.061642/slatis-linux-amd64.tar.gz"
      sha256 "11513cc113504374fd35ef2f3de4f42e179918d3ea39df80cbb3f19bf8ea116b"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.061642/slatis-linux-arm64.tar.gz"
      sha256 "8bd8ccaa737ae6f650770ebb62da37a17d95b836b14b539db277946d7f3e08ae"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
