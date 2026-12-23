# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.050653"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.050653/slatis-darwin-arm64.tar.gz"
    sha256 "91fb2af5f900850b957bcca29bf052883a7536926ab3ad7ae2eb6cc143d5678b"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.050653/slatis-linux-amd64.tar.gz"
      sha256 "6ab766d1c45cdf2c1a639636f01f158bcc72eb061a540f59d2a242f12969638b"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.050653/slatis-linux-arm64.tar.gz"
      sha256 "0883d60e0a49092f82ce3d7b167fb31389e0c9ca328015fe37da04b385f36f6d"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
