# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.21.075738"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.21.075738/slatis-darwin-arm64.tar.gz"
    sha256 "d68ab2396ab9a9b5cc5ae814d95a5255ca31d66196222edc7f902269400771ae"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.21.075738/slatis-linux-amd64.tar.gz"
      sha256 "1dab6c2869d79d70f9cb5707be74868ed7c37d460ca82e9728b6ccd8d87a7877"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.21.075738/slatis-linux-arm64.tar.gz"
      sha256 "4d01732a7abc6b8b73d95bdd468fa82ffa8028c71b57be22a5e0bb01e5ad1c09"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
