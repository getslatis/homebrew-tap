# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.205815"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.205815/slatis-darwin-arm64.tar.gz"
    sha256 "abded22642360029fe378100db0bcd0cf15bb95e7b1e2c51d1221394508a50fd"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.205815/slatis-linux-amd64.tar.gz"
      sha256 "4ce07d95fe6d0564322a77fae8eb6fad6f7197575271a5fcc85a5bf6d7ac7070"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.205815/slatis-linux-arm64.tar.gz"
      sha256 "52b3d7a8122082009a45deafcab5d8fe3c73334bc9ffa115136c02d7fe425217"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
