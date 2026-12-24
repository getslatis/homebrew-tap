# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.24.113848"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.24.113848/slatis-darwin-arm64.tar.gz"
    sha256 "0711d00c34b8db9933988c90e5f3259ffb45c2e37495df09e31a0a4edff5d57e"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.24.113848/slatis-linux-amd64.tar.gz"
      sha256 "73459e50ff59389c15f6e8bb8416037b938a8220802e0a13b0163afebe6ea10e"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.24.113848/slatis-linux-arm64.tar.gz"
      sha256 "053cbf8f16818fbe4c4831690df224e10b735e4139e27ef58e61fd31a088fe67"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
