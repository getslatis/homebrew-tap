# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.28.181736"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.28.181736/slatis-darwin-arm64.tar.gz"
    sha256 "525e7269afecb74d9bb6b1eeb456f899046ab5c517a31d6663996503a6e2d342"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.28.181736/slatis-linux-amd64.tar.gz"
      sha256 "8d81f79f6b4c91988e825fcadf38b5179a18b1edfb062007204e3f4df788bd8b"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.28.181736/slatis-linux-arm64.tar.gz"
      sha256 "5d52e43edc88dc1c1da184014e4058ab9a7ad63dd189d1a0dd415df9b2bbe572"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
